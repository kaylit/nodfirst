#!/bin/sh
# NodFirst checks. Plain sh and Git, nothing to install. Part of the kit: never edit it in a project.
#   sh nodfirst/tools/check.sh setup                       is everything in place and filled in?
#   sh nodfirst/tools/check.sh install <repo> [command]    run the checks at every commit of <repo>; [command] runs its tests
#   sh nodfirst/tools/check.sh commit <message file>       what the commit runs (called by Git)
# Exit code 0: nothing found. 1: something to fix. It never prints the value of a secret.

KIT=$(cd "$(dirname "$0")/.." && pwd) || exit 1
ROOT=$(dirname "$KIT")
BAD=0
no() { printf 'NodFirst: %s\n' "$1" >&2; BAD=1; }

setup() {
  cd "$ROOT" || exit 1
  for f in AGENTS.md CLAUDE.md nodfirst/VERSION nodfirst/constitution.md nodfirst/playbooks/small.md \
           nodfirst/templates/feature-template.md nodfirst/modules/README.md project/profile.md \
           project/approvals.md project/behaviour.md project/business.md project/lessons.md; do
    [ -s "$f" ] || no "missing or empty: $f"
  done
  for d in specs docs/decisions; do [ -d "$d" ] || no "missing folder: $d"; done
  if [ -f AGENTS.md ]; then
    [ "$(grep -c 'BEGIN:nodfirst' AGENTS.md)" = 1 ] && [ "$(grep -c 'END:nodfirst' AGENTS.md)" = 1 ] ||
      no "AGENTS.md must hold exactly one NodFirst block"
  fi
  # One file written over another.
  for f in project/roadmap.md project/lessons.md project/business.md project/behaviour.md; do
    [ -f "$f" ] && grep -q '^## 4\. Technical profile' "$f" && no "$f holds a copy of the profile"
  done
  # Approved, but not filled in.
  if [ -f project/approvals.md ] && grep -Eiq '^\|[^|]*[0-9][^|]*\|[^|]*(set-up|setup|adoption|profil)' project/approvals.md; then
    [ -f project/roadmap.md ] || no "approved set-up, but project/roadmap.md is missing"
    sed 's/<!--.*-->//' project/profile.md 2>/dev/null | grep -Eq 'Guided \| Solo \| Team' &&
      no "profile approved, but the working profile is not chosen (Section 0)"
    n=$(sed 's/<!--.*-->//g' project/profile.md 2>/dev/null | grep -Ec '^- \*\*[^*]+\*\* <[^>]*>')
    [ "$n" -gt 0 ] && no "profile approved, but $n lines still hold the template's text between < and >"
    if grep -Eq 'Research verified on: *[0-9]' project/business.md 2>/dev/null &&
       ! grep -Ev '^\| *Item *\|' project/business.md | grep -Eq '^\| *[^|* -][^|]*\| *[^| ][^|]*\|'; then
      no "business.md says the research was done, but its table of risks is empty"
    fi
  fi
  if [ "$BAD" = 0 ]; then
    echo "NodFirst $(cat nodfirst/VERSION): every part is in place."
    grep -Eiq '^\|[^|]*[0-9][^|]*\|[^|]*(set-up|setup|adoption|profil)' project/approvals.md ||
      echo "The project is not set up yet: next step, /nf-start (or /nf-adopt with existing code)."
  fi
  return "$BAD"
}

install_hook() {
  repo=$1; cmd=$2
  dir=$(cd "$repo" 2>/dev/null && git rev-parse --show-toplevel 2>/dev/null) || { no "$repo is not a Git repository"; return 1; }
  line="if [ -f \"$KIT/tools/check.sh\" ]; then sh \"$KIT/tools/check.sh\" commit \"\$1\" || exit 1; else echo 'NodFirst checks not found: turn them on again (nodfirst/tools/check.sh install)' >&2; fi"
  custom=$(cd "$dir" && git config core.hooksPath)
  hook=$(cd "$dir" && git rev-parse --git-path hooks)/commit-msg
  case $hook in /*) ;; *) hook=$dir/$hook ;; esac
  [ -n "$cmd" ] && (cd "$dir" && git config nodfirst.check "$cmd")
  if [ -f "$hook" ] && grep -q 'tools/check.sh' "$hook"; then
    echo "NodFirst: checks already on in $dir"; return 0
  fi
  if [ -f "$hook" ] || [ -n "$custom" ]; then
    echo "NodFirst: $dir already has its own commit checks: they were not touched."
    echo "Add this line at the end of $hook (create it if missing):"
    echo "  $line"
    return 1
  fi
  mkdir -p "$(dirname "$hook")" && printf '#!/bin/sh\n# Added by NodFirst; delete this file to turn the checks off.\n%s\n' "$line" > "$hook" && chmod +x "$hook" || return 1
  echo "NodFirst: checks on in $dir"
}

commit() {
  msg=$1
  top=$(git rev-parse --show-toplevel) || exit 1
  cd "$top" || exit 1
  tag=$(tr -d '\r' < "$msg" | grep -v '^#' | grep -E '^NodFirst: ' | tail -1 | sed 's/ *$//')
  files=$(git -c core.quotePath=false diff --cached --name-only --diff-filter=ACMR)

  # 1. Secrets, in every commit.
  bad=$(printf '%s\n' "$files" | grep -E '(^|/)(\.env(\.[^/]*)?|id_(rsa|dsa|ecdsa|ed25519)|[^/]*\.(pem|p12|pfx|key))$' |
        grep -Ev '\.(example|sample|template|dist)$' | while IFS= read -r f; do
          git show ":$f" 2>/dev/null | grep -q 'nodfirst:allow' || printf '%s\n' "$f"
        done)
  [ -n "$bad" ] && no "these files usually hold secrets and must stay out of Git: $(echo "$bad" | tr '\n' ' ')- one that holds none: write nodfirst:allow in it"
  found=$(git -c core.quotePath=false diff --cached -U0 --no-color --no-ext-diff --diff-filter=ACMR | awk '
    /^\+\+\+ /{f=substr($0,7);sub(/\t$/,"",f);next}
    /^@@/{split($3,a,",");n=substr(a[1],2)+0;next}
    /^\+/{t=substr($0,2);k=""
      if(t ~ /nodfirst:allow/){n++;next}
      if(t ~ /-----BEGIN [A-Z ]*PRIVATE KEY/)k="private key"
      else if(t ~ /(sk|rk)_live_[0-9A-Za-z][0-9A-Za-z][0-9A-Za-z][0-9A-Za-z][0-9A-Za-z][0-9A-Za-z][0-9A-Za-z][0-9A-Za-z]/)k="live payment key"
      else if(t ~ /whsec_[0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/][0-9A-Za-z+\/]/)k="webhook secret"
      else if(match(t,/(AKIA|ASIA)[0-9A-Z]+/)&&RLENGTH==20)k="cloud access key"
      else if(match(t,/(gh[pousr]_|github_pat_)[0-9A-Za-z_]+/)&&RLENGTH>=30)k="GitHub token"
      else if(match(t,/xox[baprs]-[0-9A-Za-z-]+/)&&RLENGTH>=20)k="Slack token"
      else if(match(t,/sk-(ant-|proj-)[0-9A-Za-z_-]+/)&&RLENGTH>=30)k="AI service key"
      else if(match(t,/AIza[0-9A-Za-z_-]+/)&&RLENGTH==39)k="Google key"
      else if(match(t,/(postgres|postgresql|mysql|mongodb|mongodb\+srv|redis|amqp):\/\/[^:\/@ ]+:[^@\/ ]+@[^ "\/]+/)){
        u=substr(t,RSTART,RLENGTH); if(u !~ /@(localhost|127\.0\.0\.1|db|postgres|mysql|redis|mongo|host)(:|$)/ && u !~ /[<${]/)k="database address with password"}
      if(k!="")print f ":" n " (" k ")"
      n++}')
  [ -n "$found" ] && no "possible secret, value not shown: $(echo "$found" | tr '\n' ' ')- remove it (and change it if it was real); a harmless one: write nodfirst:allow on its line"

  # 2. Only for work done with NodFirst (last line of the message).
  case $tag in
  *", feature "[0-9]*)
    id=$(printf '%s' "$tag" | sed 's/.*feature \([0-9][0-9]*\).*/\1/')
    dir=$(ls -d "$ROOT/specs/$id-"* 2>/dev/null | head -1)
    if [ -z "$dir" ]; then no "the message names feature $id, but specs/$id-… does not exist"
    else
      grep -Eq "^\|[^|]*[0-9][^|]*\|[^|]*(^|[^0-9])$id([^0-9]|\$)" "$ROOT/project/approvals.md" 2>/dev/null ||
        no "feature $id has no approval in project/approvals.md: ask the human before building"
      if [ -f "$dir/plan.md" ]; then
        grep -Eq "^\|[^|]*\|[^|]*($id[^|]*plan|plan[^|]*$id)" "$ROOT/project/approvals.md" 2>/dev/null ||
          grep -Eq 'Status:\*\* *Approved' "$dir/plan.md" || no "the plan of feature $id is not approved"
      fi
    fi ;;
  "NodFirst: quick")
    # LoginForm.tsx is read as login-form.tsx
    hot=$(printf '%s\n' "$files" | sed 's/\([a-z0-9]\)\([A-Z]\)/\1-\2/g' | grep -Eiv '(^|/)(docs?|specs|project|nodfirst)/|\.(md|css|scss|svg|png|jpe?g)$' |
          grep -Ei '(^|[^a-z])(o?auth[0-9]?|auth(n|z|entication|enticate|orization|orize)|log-?in|sign-?(in|up)|sessions?|passwords?|permissions?|roles?|guards?|polic(y|ies)|payments?|checkout|billing|invoices?|stripe|webhooks?|migrations?|middleware|users?|accounts?|uploads?|secrets?|tokens?)([^a-z]|$)')
    [ -n "$hot" ] && no "a quick change touches files that look sensitive: $(echo "$hot" | tr '\n' ' ')- write a page (/nf-idea), or say why it is not: 'NodFirst: quick, not sensitive: <reason>'" ;;
  esac

  # 3. Tests, only for NodFirst's commits that hold code.
  cmd=$(git config nodfirst.check)
  code=$(printf '%s\n' "$files" | grep -Ev '\.md$|^$')
  if [ -n "$tag" ] && [ -n "$cmd" ] && [ -n "$code" ] && [ "$BAD" = 0 ]; then
    out=$(mktemp "${TMPDIR:-/tmp}/nodfirst.XXXXXX") || exit 1
    if ( unset $(git rev-parse --local-env-vars); sh -c "$cmd" ) >"$out" 2>&1 </dev/null; then rm -f "$out"
    else no "the tests do not pass ($cmd). Last lines:"; tail -15 "$out" >&2; rm -f "$out"; fi
  fi
  [ "$BAD" = 0 ] || printf 'NodFirst: nothing was saved. Fix the cause; do not skip this check.\n' >&2
  return "$BAD"
}

case $1 in
  setup) setup ;;
  install) install_hook "${2:-.}" "$3" ;;
  commit) commit "$2" ;;
  *) sed -n '2,6p' "$0"; exit 1 ;;
esac
