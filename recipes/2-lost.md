# Find something I lost

## I lost commits after git reset --hard
Git keeps a diary of where you have been. Find the line just before the accident, and go back to it. ⚠️ Commit or stash current changes first.
--- setup
commit=$(git rev-parse HEAD); git reset -q --hard HEAD~2
--- run
git reflog
git reset --hard <commit>
--- check
[ "$(subject)" = "Third commit" ]

## I deleted a branch that was not merged
The diary has its last commit too. Look for the branch's name or your last message.
--- setup
git switch -qc feature; save feature.txt x; commit=$(git rev-parse HEAD); git switch -q main; git branch -qD feature
--- run
git reflog
git branch feature <commit>
--- check
git show feature:feature.txt

## I deleted a file and already committed
The first command finds the commit that deleted it. `~1` means "just before".
--- setup
save old.txt precious; git rm -q old.txt; git commit -qm "Clean up"; commit=$(git rev-parse HEAD); save other.txt x
--- run
git log --oneline --diff-filter=D -- old.txt
git restore --source=<commit>~1 old.txt
--- check
[ "$(cat old.txt)" = precious ]

## I want an old version of one file
The rest of the project does not move. To only look at it, use `git show HEAD~2:app.py`.
--- run
git restore --source=HEAD~2 app.py
--- check
[ "$(cat app.py)" = one ]; [ "$(subject)" = "Third commit" ]

## I dropped a stash
It is still there, without a name. This lists the lost ones: look inside with `git show`, then apply the right one.
--- setup
echo precious > app.py; git stash -q; commit=$(git rev-parse 'stash@{0}'); git stash drop -q
--- run
git fsck --no-reflogs --unreachable | grep commit
git stash apply <commit>
--- check
[ "$(cat app.py)" = precious ]

## I lost a file I had added but never committed
`git add` already saved a copy. This writes the lost copies in `.git/lost-found/other`, without their names.
--- setup
echo precious > new.txt; git add new.txt; git reset -q --hard
--- run
git fsck --lost-found
--- check
grep -rq precious .git/lost-found/other

## I made commits on a detached HEAD
Give them a branch before going anywhere else.
--- setup
git switch -q --detach HEAD~1; save new.txt x "Floating work"
--- run
git switch -c my-work
--- check
[ "$(git branch --show-current)" = my-work ]; [ "$(subject)" = "Floating work" ]

## I want to know when a line disappeared
Lists every commit that added or removed this exact text.
--- setup
save config.txt "timeout = 30"; save config.txt "nothing" "Remove timeout"
--- run
git log --oneline -S "timeout = 30"
--- check
git log --format=%s -S "timeout = 30" | grep "Remove timeout"
