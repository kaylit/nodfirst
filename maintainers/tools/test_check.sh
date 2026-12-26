#!/bin/sh
# Tests of kit/nodfirst/tools/check.sh. Run from the repository root: sh maintainers/tools/test_check.sh
# Works only in a temporary folder.
SRC=$(pwd)/kit; T=$(mktemp -d "${TMPDIR:-/tmp}/nf test.XXXXXX"); P=0; F=0
[ -f "$SRC/nodfirst/tools/check.sh" ] || { echo "run it from the repository root"; exit 1; }
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.org GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.org
SH=${CHECK_SH:-sh}; U='Behaviour: unchanged'
ok() { P=$((P+1)); }
ko() { F=$((F+1)); echo "FAIL: $1"; sed 's/^/   /' "$T/out"; }
yes_() { n=$1; shift; if "$@" >"$T/out" 2>&1; then ok; else ko "should pass: $n"; fi; }
no_() { n=$1; w=$2; shift 2; if "$@" >"$T/out" 2>&1; then ko "should stop: $n"; elif grep -q "$w" "$T/out"; then ok; else ko "stopped for another reason: $n"; fi; }
says() { grep -q "$2" "$T/out" && ok || ko "$1"; }
new() { rm -rf "$T/p"; mkdir "$T/p"; cp -R "$SRC/." "$T/p/"; cd "$T/p" || exit 1; git init -q; git add -A; git commit -qm start; $SH nodfirst/tools/check.sh install . "$1" >/dev/null; }
c() { git add -A; git commit -qm "$1"; }
m() { printf '%s\n\n%s' "$1" "$2"; }
undo() { git reset -q --hard HEAD; git clean -fdq; }
f() { mkdir -p "$(dirname "$1")"; printf '%s\n' "$2" > "$1"; }
line() { echo "- $1 (test: a)" >> project/behaviour.md; }

new "test ! -f broken"
yes_ "fresh kit" $SH nodfirst/tools/check.sh setup; says "not set up" "not set up yet"
echo hi > a.txt; yes_ "a note of the human" c "a note"
# secrets
f .env X=1; no_ ".env" "usually hold secrets" c "x"; undo
f .env.example X=1; yes_ ".env.example" c "x"
f k.ts "const k='sk_live_""abcdefgh12345678'"; no_ "payment key" "k.ts:1 (live payment" c "$(m x "$U")"
grep -q abcdefgh "$T/out" && ko "secret printed"; undo
f k.pem x; no_ "pem" "usually hold secrets" c "x"; undo
f k.txt "-----BEGIN RSA PRIVATE ""KEY-----"; no_ "private key" "private key" c "x"; undo
f k.ts "u='postgres://admin:hunter22@db.example.com/x'"; no_ "database address" "database address" c "$(m x "$U")"; undo
f k.ts "u='postgres://dev:dev@localhost:5432/x'"; yes_ "local database" c "$(m x "$U")"
f k.ts "u=\`postgres://\${U}:\${P}@\${H}/x\`"; yes_ "address from variables" c "$(m x "$U")"
f k.ts "k='ghp_""abcdefghijklmnopqrstuvwxyz0123456789' // nodfirst:allow"; yes_ "allowed" c "$(m x "$U")"
f "with space/k.ts" "k='AKIA""ABCDEFGHIJKLMNOP'"; no_ "cloud key, path with a space" "with space/k.ts:1" c "x"; undo
f .env.test X=1; no_ ".env.test" "write nodfirst:allow in it" c "x"; f .env.test "# nodfirst:allow"; yes_ ".env.test allowed" c "x"
# the description of the product
f src/a.js 1; no_ "code without its description" "behaviour.md does not" c "x"
line "People can do A"; yes_ "code with its description" c "x"
f src/a.js 2; yes_ "nothing changes for people" c "$(m x "$U")"
f src/a.js 3; yes_ "with a reason, American spelling, lower case" c "$(m x 'behavior: unchanged, only a name')"
f src/a.js 4; yes_ "Windows line endings in the message" c "$(printf 'x\r\n\r\nBehaviour: unchanged\r')"
f src/a.js 5; no_ "the words inside a sentence do not count" "behaviour.md does not" c "x, Behaviour: unchanged"; undo
f src/a.js 6; no_ "'updated' does not replace the update" "behaviour.md does not" c "$(m x 'Behaviour: updated')"; undo
git rm -q src/a.js; no_ "code deleted" "behaviour.md does not" git commit -qm x; undo
f src/a.js 7; echo >> project/behaviour.md; no_ "an empty line is not a description" "behaviour.md does not" c "x"; undo
f src/a.js 7; sed 's/^- /-  /' project/behaviour.md > b && cat b > project/behaviour.md; rm b; no_ "spaces are not a description" "behaviour.md does not" c "x"; undo
for n in README.md docs/a.js src/a.css logo.svg .github/ci.yml tests/a.js src/a.test.js test_a.py src/ATest.java package-lock.json specs/001-a.md project/decisions.md; do f "$n" "$n"; yes_ "no description needed: $n" c "x"; done
f project/tool.py 1; yes_ "NodFirst's own folder is not code" c "x"
f app/project/settings.py 1; no_ "a folder of the code called project" "behaviour.md does not" c "x"; undo
f "src/però città.js" 1; no_ "accents and spaces in a name" "behaviour.md does not" c "x"; undo
# sensitive files
for n in src/auth/label.js LoginForm.tsx src/authService.ts src/UserRoles.tsx db/migrations/1.sql src/AuthController.cs; do f "$n" "$n"; no_ "sensitive, no test: $n" "look sensitive" c "$(m x "$U")"; undo; done
f src/auth/label.js 1; yes_ "sensitive, with a reason" c "$(printf 'x\n\nBehaviour: unchanged\nSafety: only a label')"
f src/auth/label.js 2; no_ "an empty reason" "look sensitive" c "$(printf 'x\n\nBehaviour: unchanged\nSafety: ')"; undo
f src/auth/label.js 3; f tests/label.js 1; yes_ "sensitive, with a test" c "$(m x "$U")"
for n in firestore.rules supabase/schema.sql src/admin.ts src/AdminPage.tsx; do f "$n" "$n"; no_ "access rules, no test: $n" "look sensitive" c "$(m x "$U")"; undo; done
f src/auth/label.js 4; git rm -q tests/label.js; no_ "sensitive, and its test deleted" "look sensitive" c "$(m x "$U")"; undo
f src/auth/label.js 5; git mv tests/label.js tests/label2.js; yes_ "sensitive, with a test moved" c "$(m x "$U")"
for n in src/administration.js src/schema.js src/customers.ts src/author.js src/Authors.tsx src/Tokenizer.ts src/BlogCard.tsx docs/login.md; do f "$n" "$n"; yes_ "harmless: $n" c "$(m x "$U")"; done
# both reasons at once are named in one message
f src/login.js 1; no_ "two reasons" "behaviour.md does not" c x; says "both named" "look sensitive"; undo
# git operations
f sub/dir/a.js 1; git add -A; yes_ "from a subfolder" sh -c 'cd sub/dir && git commit -qm "x

Behaviour: unchanged"'
f k.ts "k='sk_live_""abcdefgh12345678'"; git add -A; no_ "secret, commit made by hand with an editor" "live payment" env GIT_EDITOR='sh -c "echo mine > \"\$1\"" --' git commit -q; undo
B=$(git symbolic-ref --short HEAD); git switch -qc side; f s1.js 1; c "$(m x "$U")" >/dev/null; git switch -q "$B"; f s2.js 1; c "$(m m "$U")" >/dev/null; yes_ "merge" git merge -q --no-ff --no-edit side
git switch -qc pick; f s3.js 1; c "$(m x "$U")" >/dev/null; h=$(git rev-parse HEAD); git switch -q "$B"; f s4.js 1; c "$(m y "$U")" >/dev/null; yes_ "cherry-pick" git cherry-pick "$h"
yes_ "revert" git revert --no-edit HEAD
git switch -q side; yes_ "rebase" git rebase -q "$B"; git switch -q "$B"
yes_ "amend" git commit -q --amend --no-edit
printf '\0\1sk' > b.bin; yes_ "a binary file" c "$(m x "$U")"
yes_ "a commit with no files" git commit -q --allow-empty -m x
# messages of earlier versions
f o.js 1; yes_ "work begun with an older kit" c "$(printf 'x\n\nBehaviour: unchanged\nNodFirst: T1, feature 001')"
# tests
f t.js 1; touch broken; no_ "tests fail" "tests do not pass" c "$(m x "$U")"
git rm -q --cached broken t.js 2>/dev/null; f note.md 1; git add note.md; yes_ "tests fail, only a document" git commit -qm "note"; rm -f broken t.js
f tests/b.js 1; touch broken; no_ "only a test, and it fails" "tests do not pass" c "$(m x "$U")"; undo
f package-lock.json 9; touch broken; git add package-lock.json; no_ "only the versions of the dependencies, and tests fail" "tests do not pass" git commit -qm x; rm broken
yes_ "only the versions of the dependencies" git commit -qm x
# what is saved is what was tried
f half.js bad; git add half.js; f half.js good; no_ "a file saved in part" "different in the folder.*half.js" git commit -qm "$(m x "$U")"
no_ "in part, an empty reason" "different in the folder" git commit -qm "$(printf 'x\n\nBehaviour: unchanged\nPartial: ')"
yes_ "in part, with a reason" git commit -qm "$(printf 'x\n\nBehaviour: unchanged\nPartial: the rest is another change')"; undo
f gone.js 1; git add gone.js; rm gone.js; no_ "saved, but no longer in the folder" "different in the folder" git commit -qm "$(m x "$U")"; undo
f half.js 2; git add half.js; echo mine >> README.md; echo mine >> o.js; yes_ "other files still being changed" git commit -qm "$(m x "$U")"; undo
f half.js 3; echo mine >> o.js; yes_ "one file named in the commit" git commit -qm "$(m x "$U")" half.js; undo
f half.js 4; yes_ "all changes at once" git commit -qam "$(m x "$U")"
# a second working copy, the kit in a subfolder, a project reached through a link
git worktree add -q ../w -b w; cd ../w; f w.js 1; no_ "second working copy" "behaviour.md does not" c "x"
line "People can do W"; yes_ "second working copy, described" c "x"; cd ../p; git worktree remove --force ../w
rm -rf "$T/q"; mkdir -p "$T/q/my app"; cp -R "$SRC/." "$T/q/my app/"; cd "$T/q" && git init -q && git add -A && git commit -qm s; $SH "my app/nodfirst/tools/check.sh" install . "" >/dev/null
f "my app/a.js" 1; no_ "kit in a subfolder" "behaviour.md does not" c "x"; echo "- a" >> "my app/project/behaviour.md"; yes_ "kit in a subfolder, described" c "x"
rm -rf "$T/q"; ln -s "$T/p" "$T/l"; cd "$T/l" && rm .git/hooks/commit-msg && $SH nodfirst/tools/check.sh install . >/dev/null
f l.js 1; line "People can do L"; yes_ "through a link" c "x"; cd "$T/p" && rm "$T/l" .git/hooks/commit-msg && $SH nodfirst/tools/check.sh install . >/dev/null
# several repositories, a folder with a space, existing hooks
mkdir app; (cd app && git init -q); $SH nodfirst/tools/check.sh install app "true" >/dev/null
cd app; f z.js 1; no_ "app repository, nothing said" "Behaviour: updated" c "x"
yes_ "app repository, updated" c "$(m x 'Behaviour: updated')"; f z.js 2; yes_ "app repository, unchanged" c "$(m x "$U")"
f project/main.py 1; no_ "app repository, its own project folder is code" "Behaviour: updated" c "x"; cd ..
mkdir app2; (cd app2 && git init -q && printf '#!/bin/sh\nexit 0\n' > .git/hooks/commit-msg)
no_ "existing hook untouched" "not touched" $SH nodfirst/tools/check.sh install app2
mkdir app3; (cd app3 && git init -q && git config core.hooksPath .husky)
no_ "other hook tool untouched" "not touched" $SH nodfirst/tools/check.sh install app3
yes_ "installing twice" $SH nodfirst/tools/check.sh install . "true"
[ "$(grep -c check.sh .git/hooks/commit-msg)" = 1 ] && [ "$(git config nodfirst.check)" = true ] && ok || ko "installed twice, or command not changed"
sed 's#/nodfirst/tools#/elsewhere/tools#g' .git/hooks/commit-msg > h && cat h > .git/hooks/commit-msg && rm h
$SH nodfirst/tools/check.sh setup >/dev/null 2>&1; yes_ "the project was moved: install again" $SH nodfirst/tools/check.sh install .; echo 1 > mv.js; git add mv.js; no_ "checks work again" "behaviour.md does not" git commit -qm x; git reset -q; rm mv.js
mv nodfirst gone; yes_ "kit not found" git commit --allow-empty -m "wip"; says "no notice" "not found"; mv gone nodfirst
# set-up
new ""; rm -f project/behaviour.md; no_ "missing part" "missing or empty: project/behaviour.md" $SH nodfirst/tools/check.sh setup
new ""; cat AGENTS.md AGENTS.md > b && mv b AGENTS.md; no_ "two blocks" "exactly one" $SH nodfirst/tools/check.sh setup
new ""; sed 's/^- \*\*Product:\*\* .*/- **Product:** a list/' project/profile.md > b && mv b project/profile.md
no_ "half filled" "template's text" $SH nodfirst/tools/check.sh setup
sed 's/^\(- \*\*[^*]*\*\*\) <.*/\1 done/' project/profile.md > b && mv b project/profile.md
yes_ "filled" $SH nodfirst/tools/check.sh setup; grep -q "not set up\|are off" "$T/out" && ko "wrong notice" || ok
cp project/profile.md project/behaviour.md; no_ "copied file" "holds a copy" $SH nodfirst/tools/check.sh setup
git checkout -q project/behaviour.md; rm .git/hooks/commit-msg; yes_ "checks off" $SH nodfirst/tools/check.sh setup; says "says they are off" "are off here"; $SH nodfirst/tools/check.sh install . >/dev/null; sed "s#/nodfirst/tools#/elsewhere/tools#g" .git/hooks/commit-msg > h; cat h > .git/hooks/commit-msg; rm h; yes_ "checks of another folder" $SH nodfirst/tools/check.sh setup; says "says they are off after a move" "are off here"
rm -rf .git; yes_ "without Git" $SH nodfirst/tools/check.sh setup
cd "$SRC" && rm -rf "$T/p"; echo "$P passed, $F failed"; [ "$F" = 0 ]; r=$?; rm -rf "$T"; exit $r
