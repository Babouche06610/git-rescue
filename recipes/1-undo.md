# Undo something

## I wrote the wrong commit message
Only if you have not pushed it yet.
--- run
git commit --amend -m "The right message"
--- check
[ "$(subject)" = "The right message" ]; [ "$(git rev-list --count HEAD)" = 3 ]

## I forgot a file in my last commit
Adds it to the commit you just made, with the same message. Only if you have not pushed it yet.
--- setup
echo x > forgotten.txt
--- run
git add forgotten.txt
git commit --amend --no-edit
--- check
git show --name-only | grep forgotten.txt; [ "$(git rev-list --count HEAD)" = 3 ]

## I want to undo my last commit but keep my work
The commit disappears, your files don't move.
--- run
git reset --soft HEAD~1
--- check
[ "$(subject)" = "Second commit" ]; [ "$(cat app.py)" = three ]

## I want my last commit gone, work included
⚠️ This also deletes changes you have not committed. The commit itself can still be [found again](#i-lost-commits-after-git-reset---hard) for a few weeks.
--- run
git reset --hard HEAD~1
--- check
[ "$(cat app.py)" = two ]

## I want to undo a commit I already pushed
Makes a new commit that does the opposite. Nobody else's history breaks. Find the commit with `git log --oneline`.
--- setup
save bad.txt bad "Bad idea"; commit=$(git rev-parse HEAD); save good.txt good
--- run
git revert --no-edit <commit>
--- check
[ ! -e bad.txt ]; [ -e good.txt ]

## I want to undo a merge I already pushed
`-m 1` means "keep the side I merged into". To merge that branch again later, first revert this revert.
--- setup
git switch -qc feature; save feature.txt x; git switch -q main; save main.txt x; git merge -q --no-edit feature; commit=$(git rev-parse HEAD)
--- run
git revert --no-edit -m 1 <commit>
--- check
[ ! -e feature.txt ]; [ -e main.txt ]

## I want to undo the merge or pull I just did
Git remembers where you were just before. ⚠️ Commit or stash your changes first.
--- setup
git switch -qc feature; save feature.txt x; git switch -q main; save main.txt x "Mine"; git merge -q --no-edit feature
--- run
git reset --hard ORIG_HEAD
--- check
[ "$(subject)" = Mine ]; [ ! -e feature.txt ]

## I broke a file and want it back as it was
⚠️ Your uncommitted changes to this file are lost for good.
--- setup
echo broken > app.py
--- run
git restore app.py
--- check
[ "$(cat app.py)" = three ]

## I added a file I did not want to commit
Takes it out of the next commit. The file itself stays as it is.
--- setup
echo x > notes.txt; git add notes.txt
--- run
git restore --staged notes.txt
--- check
[ -e notes.txt ]; git status --short | grep '?? notes.txt'

## I want to start clean, without regretting it
Puts everything aside, new files included. Changed your mind? `git stash pop`.
--- setup
echo broken > app.py; echo x > new.txt
--- run
git stash --include-untracked
--- check
[ -z "$(git status --short)" ]; git stash pop; [ "$(cat app.py)" = broken ]; [ -e new.txt ]

## I want to delete all the files Git does not follow
The first command only shows what would go. ⚠️ The second one really deletes, and Git has no copy.
--- setup
mkdir junk; echo x > junk/a; echo x > b
--- run
git clean -nd
git clean -fd
--- check
[ ! -e junk ]; [ ! -e b ]; [ -e app.py ]
