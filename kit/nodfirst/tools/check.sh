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
  for f in AGENTS.md CLAUDE.md nodfirst/VERSION nodfirst/playbooks/start.md nodfirst/playbooks/delicate.md \
           nodfirst/playbooks/safe.md nodfirst/playbooks/document.md nodfirst/playbooks/status.md nodfirst/playbooks/duties.md \
           project/profile.md project/behaviour.md project/decisions.md; do
    [ -s "$f" ] || no "missing or empty: $f"
  done
  if [ -f AGENTS.md ]; then
    [ "$(grep -c 'BEGIN:nodfirst' AGENTS.md)" = 1 ] && [ "$(grep -c 'END:nodfirst' AGENTS.md)" = 1 ] ||
      no "AGENTS.md must hold exactly one NodFirst block"
  fi
  fresh=
  if [ -f project/profile.md ]; then
    if grep -Eq '^- \*\*Product:\*\* <|^- \*\*Working profile:\*\* Guided \| Solo \| Team' project/profile.md; then fresh=1
    else
      n=$(sed 's/<!--.*-->//g' project/profile.md | grep -Ec '^- \*\*[^*]+\*\* <[^>]*>')
      [ "$n" -gt 0 ] && no "project/profile.md: $n lines still hold the template's text between < and >"
    fi
  fi
  for f in project/behaviour.md project/decisions.md; do   # one file written over another
    [ -f "$f" ] && grep -Eq '^- \*\*Product:\*\*|^## 4\. Technical profile' "$f" && no "$f holds a copy of the profile"
  done
  if [ "$BAD" = 0 ]; then
    echo "NodFirst $(cat nodfirst/VERSION): every part is in place."
    if [ -n "$fresh" ]; then echo "The project is not set up yet: next step, /nf-start."
    elif git rev-parse --git-dir >/dev/null 2>&1; then
      grep -Fqs "$KIT/tools/check.sh" "$(git rev-parse --git-path hooks)/commit-msg" ||
        echo "The commit checks are off here. To turn them on: sh nodfirst/tools/check.sh install . \"<test command>\""
    fi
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
  ours=$(grep -s '^# Added by NodFirst' "$hook")   # written by this script: write it again, the folder may have moved
  if [ -z "$ours" ] && [ -f "$hook" ] && grep -Fq "$KIT/tools/check.sh" "$hook"; then
    echo "NodFirst: checks already on in $dir, among its own"; return 0
  fi
  if [ -z "$ours" ] && { [ -f "$hook" ] || [ -n "$custom" ]; }; then
    echo "NodFirst: $dir already has its own commit checks: they were not touched."
    echo "Add this line at the end of $hook (create it if missing; it replaces an older one that names check.sh):"
    echo "  $line"
    return 1
  fi
  mkdir -p "$(dirname "$hook")" && printf '#!/bin/sh\n# Added by NodFirst; delete this file to turn the checks off.\n%s\n' "$line" > "$hook" && chmod +x "$hook" || return 1
  cmd=$(cd "$dir" && git config nodfirst.check)
  echo "NodFirst: checks on in $dir; tests at every commit: ${cmd:-none yet}"
}

commit() {
  msg=$1
  top=$(git rev-parse --show-toplevel) || exit 1
  cd "$top" || exit 1
  said=$(tr -d '\r' < "$msg" | grep -v '^#')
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

  # Joining, repeating or undoing work already checked: only the secrets are looked at.
  for f in MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-merge rebase-apply; do
    [ -e "$(git rev-parse --git-path "$f")" ] && return "$BAD"
  done

  # What a change can touch: code, tests, or neither (texts, styles, pictures, documents, hidden and lock files).
  lock='(^|/)(package-lock\.json|pnpm-lock\.yaml|go\.sum|[^/]*\.lock)$'
  all=$(git -c core.quotePath=false diff --cached --name-only --diff-filter=ACMRD | grep -Eiv "$lock" |
        grep -Eiv '\.(md|mdx|txt|rst|adoc|pdf|svg|png|jpe?g|gif|webp|ico|woff2?|ttf|css|scss|less)$|(^|/)\.|(^|/)docs?/')
  # Are the documents in this repository (also from a second working copy of it), and in which folder?
  here=$(cd "$(git rev-parse --git-common-dir)" && pwd -P)
  docs=$(unset $(git rev-parse --local-env-vars); cd "$ROOT" && cd "$(git rev-parse --git-common-dir 2>/dev/null || echo /)" && pwd -P)
  sub=$(unset $(git rev-parse --local-env-vars); cd "$ROOT" && git rev-parse --show-prefix 2>/dev/null)
  [ "$here" = "$docs" ] && all=$(printf '%s\n' "$all" | awk -v p="$sub" '{r=$0; if(index(r,p)==1)r=substr(r,length(p)+1); if(r !~ /^(nodfirst|project|specs)\//)print}')
  istest='(^|/)(tests?|specs?|__tests__|e2e|fixtures)/|[._-](test|spec)s?\.[^/]*$|(^|/)(test|conftest)[_.][^/]*$|[A-Za-z0-9](Test|Tests|Spec)\.[^/]*$'
  code=$(printf '%s\n' "$all" | grep -Ev "$istest" | grep .)
  tests=$(printf '%s\n' "$all" | grep -E "$istest")
  kept=$(printf '%s\n' "$tests" | grep -Fx "$files")   # a deleted test proves nothing
  locks=$(git -c core.quotePath=false diff --cached --name-only | grep -Ei "$lock")

  # 2. The description of the product changes with it, or the message says that it need not.
  if [ -n "$code" ] && ! printf '%s\n' "$said" | grep -Eiq '^Behaviou?r: *unchanged'; then
    if [ "$here" = "$docs" ]; then
      ! git diff --cached --quiet -w --ignore-blank-lines -- "${sub}project/behaviour.md" ||   # spaces and empty lines say nothing
        no "the code changes but project/behaviour.md does not. Update the lines on what people will notice; if nothing changes for them, end the message with the line: Behaviour: unchanged"
    else   # code in a repository of its own: the description is in another one
      printf '%s\n' "$said" | grep -Eiq '^Behaviou?r: *updated' ||
        no "the code changes: update $ROOT/project/behaviour.md and end the message with the line: Behaviour: updated (or: Behaviour: unchanged)"
    fi
  fi

  # 3. A file that looks sensitive comes with a test, or with a reason. LoginForm.tsx is read as login-form.tsx
  if [ -z "$kept" ] && ! printf '%s\n' "$said" | grep -Eiq '^Safety: *[^ ]'; then
    hot=$(printf '%s\n' "$code" | sed 's/\([a-z0-9]\)\([A-Z]\)/\1-\2/g' |
          grep -Ei '(^|[^a-z])(o?auth[0-9]?|auth(n|z|entication|enticate|orization|orize)|log-?in|sign-?(in|up)|sessions?|passwords?|permissions?|roles?|guards?|polic(y|ies)|payments?|checkout|billing|invoices?|stripe|webhooks?|migrations?|middleware|users?|accounts?|uploads?|secrets?|tokens?|admin)([^a-z]|$)|\.rules$|(^|/)schema\.sql$')
    [ -n "$hot" ] && no "these files look sensitive and come without a test: $(echo "$hot" | tr '\n' ' ')- add a test that tries what must not be possible, or end the message with the line: Safety: <why it is not needed>"
  fi

  # 4. The tests, when code, tests or the versions of the dependencies change. They run on the files of the folder:
  # a file saved only in part would be saved in a form that nobody tried.
  cmd=$(git config nodfirst.check)
  if [ -n "$cmd" ] && [ -n "$code$tests$locks" ] && [ "$BAD" = 0 ] && ! printf '%s\n' "$said" | grep -Eiq '^Partial: *[^ ]'; then
    part=$(git -c core.quotePath=false diff --name-only | grep -Fx "$(printf '%s\n' "$code" "$tests" "$locks")")
    [ -n "$part" ] && no "these files are different in the folder and in what is being saved, so the tests would try something else: $(echo "$part" | tr '\n' ' ')- add them again (git add), or end the message with the line: Partial: <why>"
  fi
  if [ -n "$cmd" ] && [ -n "$code$tests$locks" ] && [ "$BAD" = 0 ]; then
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
