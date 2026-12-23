# I was on the wrong branch

## I committed on main instead of a new branch
Names the current state, moves main back, then goes to the new branch. Change `1` to the number of commits to move. ⚠️ Commit everything first.
--- setup
save feature.txt x "New feature"
--- run
git branch my-feature
git reset --hard HEAD~1
git switch my-feature
--- check
[ "$(subject)" = "New feature" ]; [ "$(subject main)" = "Third commit" ]

## I committed on the wrong existing branch
Copies the commit to the right branch, then removes it from the wrong one. Only if you have not pushed it.
--- setup
git branch right; git switch -qc wrong; save feature.txt x "New feature"
--- run
git switch right
git cherry-pick wrong
git switch wrong
git reset --hard HEAD~1
--- check
[ "$(subject right)" = "New feature" ]; [ "$(subject wrong)" = "Third commit" ]

## I started working on the wrong branch, nothing committed
A new branch takes your changes with it.
--- setup
echo work > app.py
--- run
git switch -c my-feature
--- check
[ "$(cat app.py)" = work ]; [ "$(git branch --show-current)" = my-feature ]

## Git won't let me switch branches because of my changes
Put them aside, switch, take them back.
--- setup
git switch -qc other; save app.py "$(printf 'three\n\n\n\n\nend')"; git switch -q main; echo "work" > new.txt; git add new.txt; git switch -q other; git rm -qf new.txt; echo base > new.txt; git add .; git commit -qm x; git rm -q new.txt; git commit -qm y; git switch -q main; printf 'top\nthree\n' > app.py
--- run
git stash
git switch other
git stash pop
--- check
grep top app.py; grep end app.py

## I want to rename my branch
Also on the server: push the new name, delete the old one.
--- setup
git switch -qc old-name; git push -qu origin old-name 2> /dev/null
--- run
git branch -m new-name
git push -u origin new-name
git push origin --delete old-name
--- check
git ls-remote --heads origin | grep new-name; git ls-remote --heads origin | absent old-name
