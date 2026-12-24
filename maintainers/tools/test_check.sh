#!/bin/sh
# Tests of kit/nodfirst/tools/check.sh. Run from the repository root: sh maintainers/tools/test_check.sh
# Works only in a temporary folder.
SRC=$(pwd)/kit; T=$(mktemp -d "${TMPDIR:-/tmp}/nf test.XXXXXX"); P=0; F=0
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.org GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.org
SH=${CHECK_SH:-sh}
ok() { P=$((P+1)); }
ko() { F=$((F+1)); echo "FAIL: $1"; sed 's/^/   /' "$T/out"; }
yes_() { n=$1; shift; if "$@" >"$T/out" 2>&1; then ok; else ko "should pass: $n"; fi; }
no_() { n=$1; w=$2; shift 2; if "$@" >"$T/out" 2>&1; then ko "should stop: $n"; elif grep -q "$w" "$T/out"; then ok; else ko "stopped for another reason: $n"; fi; }
new() { rm -rf "$T/p"; mkdir "$T/p"; cp -R "$SRC/." "$T/p/"; cd "$T/p" || exit 1; git init -q; git add -A; git commit -qm start; $SH nodfirst/tools/check.sh install . "$1" >/dev/null; }
c() { git add -A; git commit -qm "$1"; }
undo() { git reset -q --hard HEAD; git clean -fdq; }

new "test ! -f broken"
yes_ "fresh kit" $SH nodfirst/tools/check.sh setup
echo hi > a.txt; yes_ "a commit of the human" c "a note"
f() { mkdir -p "$(dirname "$1")"; printf '%s\n' "$2" > "$1"; }
# secrets
f .env X=1; no_ ".env" "usually hold secrets" c "x"; undo
f .env.example X=1; yes_ ".env.example" c "x"
f k.ts "const k='sk_live_""abcdefgh12345678'"; no_ "payment key" "k.ts:1 (live payment" c "x"
grep -q abcdefgh "$T/out" && ko "secret printed"; undo
f k.pem x; no_ "pem" "usually hold secrets" c "x"; undo
f k.txt "-----BEGIN RSA PRIVATE ""KEY-----"; no_ "private key" "private key" c "x"; undo
f k.ts "u='postgres://admin:hunter22@db.example.com/x'"; no_ "database address" "database address" c "x"; undo
f k.ts "u='postgres://dev:dev@localhost:5432/x'"; yes_ "local database" c "x"
f k.ts "u=\`postgres://\${U}:\${P}@\${H}/x\`"; yes_ "address from variables" c "x"
f k.ts "k='ghp_""abcdefghijklmnopqrstuvwxyz0123456789' // nodfirst:allow"; yes_ "allowed" c "x"
f "with space/k.ts" "k='AKIA""ABCDEFGHIJKLMNOP'"; no_ "cloud key, path with a space" "with space/k.ts:1" c "x"; undo
# approval
mkdir -p specs/001-a specs/002-b; echo p > specs/001-a/feature.md; echo p > specs/002-b/feature.md; c "pages" >/dev/null
f x.js 1; no_ "not approved" "no approval" c "$(printf 'x\n\nNodFirst: T1, feature 001')"
echo '| 24 Dec 2026 | 001 page | approved | Ada | |' >> project/approvals.md
yes_ "approved" c "$(printf 'x\n\nNodFirst: T1, feature 001')"
f x.js 2; no_ "another feature" "no approval" c "$(printf 'x\n\nNodFirst: T1, feature 002')"
no_ "missing feature" "does not exist" c "$(printf 'x\n\nNodFirst: T1, feature 009')"; undo
mkdir -p specs/003-c; echo '- **Status:** Draft' > specs/003-c/plan.md; echo '| 1 Jan 2027 | 003 spec | approved | Ada | |' >> project/approvals.md; f y.js 1
no_ "plan not approved" "plan of feature 003" c "$(printf 'x\n\nNodFirst: T1, feature 003')"
echo '| 1 Jan 2027 | 003 plan | approved | Ada | |' >> project/approvals.md
yes_ "plan approved" c "$(printf 'x\n\nNodFirst: T1, feature 003')"
# quick
f src/title.js 1; yes_ "quick" c "$(printf 'x\n\nNodFirst: quick')"
f src/auth/label.js 1; no_ "quick, sensitive" "look sensitive" c "$(printf 'x\n\nNodFirst: quick')"
yes_ "quick, with a reason" c "$(printf 'x\n\nNodFirst: quick, not sensitive: only a label')"
f src/author.js 1; yes_ "a word that only looks like it" c "$(printf 'x\n\nNodFirst: quick')"
for n in LoginForm.tsx src/authService.ts src/UserRoles.tsx db/migrations/1.sql; do f "$n" "$n"; no_ "quick, sensitive: $n" "look sensitive" c "$(printf 'x\n\nNodFirst: quick')"; undo; done
for n in src/Authors.tsx src/Tokenizer.ts src/BlogCard.tsx docs/login.md; do f "$n" "$n"; yes_ "quick, harmless: $n" c "$(printf 'x\n\nNodFirst: quick')"; done
f .env.test X=1; no_ ".env.test" "write nodfirst:allow in it" c "x"; f .env.test "# nodfirst:allow"; yes_ ".env.test allowed" c "x"
f w.js 1; yes_ "Windows line endings in the message" c "$(printf 'x\r\n\r\nNodFirst: quick\r')"
f sub/dir/a.js 1; git add -A; yes_ "from a subfolder" sh -c 'cd sub/dir && git commit -qm x'
f k.ts "k='sk_live_""abcdefgh12345678'"; git add -A; no_ "secret, commit made by hand with an editor" "live payment" env GIT_EDITOR='sh -c "echo mine > \"\$1\"" --' git commit -q; undo
git switch -qc side; f s1.js 1; c "$(printf 'x\n\nNodFirst: quick')" >/dev/null; git switch -q -; f s2.js 1; c m >/dev/null; yes_ "merge" git merge -q --no-ff --no-edit side
git rm -q s1.js; yes_ "deleting a file" git commit -qm "$(printf 'x\n\nNodFirst: quick')"
yes_ "amend" git commit -q --amend --no-edit
printf '\0\1sk' > b.bin; yes_ "a binary file" c "x"
# tests
touch broken; no_ "tests fail" "tests do not pass" c "$(printf 'x\n\nNodFirst: quick')"
yes_ "tests fail, the human's own commit" c "wip"; git rm -q broken; c "fix" >/dev/null
# several repositories, a folder with a space, existing hooks
mkdir app; (cd app && git init -q); $SH nodfirst/tools/check.sh install app "true" >/dev/null
cd app; f z.js 1; no_ "app repository, not approved" "no approval" c "$(printf 'x\n\nNodFirst: T1, feature 002')"
yes_ "app repository, approved" c "$(printf 'x\n\nNodFirst: T1, feature 001')"; cd ..
mkdir app2; (cd app2 && git init -q && printf '#!/bin/sh\nexit 0\n' > .git/hooks/commit-msg)
no_ "existing hook untouched" "not touched" $SH nodfirst/tools/check.sh install app2
mkdir app3; (cd app3 && git init -q && git config core.hooksPath .husky)
no_ "other hook tool untouched" "not touched" $SH nodfirst/tools/check.sh install app3
yes_ "installing twice" $SH nodfirst/tools/check.sh install .
[ "$(grep -c check.sh .git/hooks/commit-msg)" = 1 ] && ok || ko "installed twice"
# the kit moved or was removed: commits still work, with a notice
mv nodfirst gone; yes_ "kit not found" git commit --allow-empty -m "wip"; grep -q "not found" "$T/out" && ok || ko "no notice"; mv gone nodfirst
# set-up
new ""; rm -rf specs project/behaviour.md; no_ "missing parts" "missing folder: specs" $SH nodfirst/tools/check.sh setup
new ""; echo '| 24 Dec 2026 | Project profile (profile.md) | Approved | Ada | |' >> project/approvals.md
cp project/profile.md project/lessons.md; cp project/profile.md project/roadmap.md
sed 's/YYYY-MM-DD/2026-12-24/' project/business.md > b && mv b project/business.md
no_ "copied files" "lessons.md holds a copy" $SH nodfirst/tools/check.sh setup
for w in "working profile is not chosen" "template's text" "table of risks is empty" "roadmap.md holds a copy"; do grep -q "$w" "$T/out" && ok || ko "$w"; done
# a project filled in properly passes
new ""; python3 - <<'P' 2>/dev/null || echo "python3 missing: filled project not tried"
import re
s=re.sub(r'<!--.*?-->','',open('project/profile.md').read(),flags=re.S).replace('Guided | Solo | Team','Guided')
open('project/profile.md','w').write(re.sub(r'(?m)^(- \*\*[^*]+\*\*) <.*$',r'\1 N/A – test',s))
b=open('project/business.md').read().replace('YYYY-MM-DD','2026-12-24').replace('| **Law** | | | |\n| | | | |','| **Law** | | | |\n| Privacy notice | people must know | a page | source, 2026-12-24 |')
open('project/business.md','w').write(b); open('project/roadmap.md','w').write('# Roadmap\n')
open('project/approvals.md','a').write('| 24 Dec 2026 | set-up (profile, business page) | approved | Ada | |\n')
P
yes_ "a filled project" $SH nodfirst/tools/check.sh setup; grep -q "not set up yet" "$T/out" && ko "says not set up" || ok
cd "$SRC" && rm -rf "$T/p"; echo "$P passed, $F failed"; [ "$F" = 0 ]; r=$?; rm -rf "$T"; exit $r
