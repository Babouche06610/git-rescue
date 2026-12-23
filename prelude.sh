# Every recipe starts here: a small project with three commits and a server.
export HOME="$PWD" GIT_CONFIG_NOSYSTEM=1 GIT_EDITOR=true GIT_SEQUENCE_EDITOR=true LC_ALL=C
git config --global init.defaultBranch main
git config --global user.name You
git config --global user.email you@example.com
git config --global advice.detachedHead false
save() { echo "$2" > "$1"; git add "$1"; git commit -qm "${3:-Change $1}"; }
subject() { git log -1 --format=%s "$@"; }
git init -q --bare server.git
git init -q project
cd project
git remote add origin ../server.git
save app.py one "First commit"
save app.py two "Second commit"
save app.py three "Third commit"
git push -qu origin main 2> /dev/null
absent() { if grep -q "$@"; then echo "should be gone: $*" >&2; return 1; fi; } # `! grep` does not stop a script
