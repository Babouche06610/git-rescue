# I committed something I should not have

## I committed a secret and have not pushed yet
Removes `.env` from the commit, keeps it on your computer, and ignores it from now on.
--- setup
echo SECRET=1 > .env; echo x > ok.txt; git add .; git commit -qm "Add stuff"
--- run
echo ".env" >> .gitignore
git rm --cached .env
git add .gitignore
git commit --amend --no-edit
--- check
[ -e .env ]; git ls-files | absent -x .env; git ls-files | grep ok.txt

## I pushed a secret
**Cancel the key first, at the service that gave it to you.** Bots read public pushes within minutes, and deleting the file does not remove it from the history. Once the key is dead, stop following the file:
--- setup
echo SECRET=1 > .env; git add .; git commit -qm "Add stuff"; git push -q 2> /dev/null
--- run
echo ".env" >> .gitignore
git rm --cached .env
git add .gitignore
git commit -m "Stop tracking .env"
git push
--- check
[ -e .env ]; git ls-files | absent -x .env

## My .gitignore does nothing
It only works on files Git does not follow yet. This makes Git forget everything and add it again, with the rules applied. ⚠️ Commit your work first.
--- setup
echo x > debug.log; git add .; git commit -qm x; echo "*.log" > .gitignore; git add .; git commit -qm y
--- run
git rm -r --cached --quiet .
git add .
git commit -m "Apply .gitignore"
--- check
[ -e debug.log ]; git ls-files | absent debug.log; git ls-files | grep app.py

## A file is too big and blocks my push
Works even if the file is a few commits back: your unpushed commits become a single one, without the file.
--- setup
save big.zip big; save after.txt x
--- run
git reset --soft origin/main
git rm --cached big.zip
git commit -m "Everything except the big file"
git push
--- check
[ -e big.zip ]; git log --name-only --format= | absent big.zip; git ls-files | grep after.txt
