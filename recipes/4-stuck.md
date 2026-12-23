# I am stuck in the middle of something

## I have conflicts and want to go back
Everything is as it was before the merge. For a rebase, it is `git rebase --abort`.
--- setup
git switch -qc feature; save app.py theirs; git switch -q main; save app.py mine; git merge feature > /dev/null || true
--- run
git merge --abort
--- check
[ "$(cat app.py)" = mine ]; [ -z "$(git status --short)" ]

## I have a conflict and want their version of the file
`--ours` keeps yours instead. During a rebase the two are swapped.
--- setup
git switch -qc feature; save app.py theirs; git switch -q main; save app.py mine; git merge feature > /dev/null || true
--- run
git checkout --theirs app.py
git add app.py
git commit --no-edit
--- check
[ "$(cat app.py)" = theirs ]; [ -z "$(git status --short)" ]

## My push is rejected because the server has new commits
Puts your commits on top of theirs, then sends them.
--- setup
git clone -q ../server.git ../friend; (cd ../friend; save friend.txt x; git push -q 2> /dev/null); save mine.txt x "Mine"
--- run
git pull --rebase
git push
--- check
[ -e friend.txt ]; [ "$(subject origin/main)" = Mine ]

## My rebase went wrong and I already finished it
`git reflog` shows where the branch was before the rebase started. Go back there.
--- setup
git switch -qc feature HEAD~1; save feature.txt x "Before"; commit=$(git rev-parse HEAD); git rebase -q main
--- run
git reflog
git reset --hard <commit>
--- check
[ "$(git rev-parse HEAD)" = "$commit" ]

## I just want exactly what is on the server
⚠️ Your local commits leave the branch, and uncommitted changes are lost for good.
--- setup
save mine.txt x; echo broken > app.py
--- run
git fetch origin
git reset --hard origin/main
--- check
[ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ]; [ "$(cat app.py)" = three ]

## I have to force push without erasing a teammate's work
Refuses if someone pushed since your last fetch. Plain `--force` would erase their commits.
--- setup
git commit -q --amend -m "Better message"
--- run
git push --force-with-lease
--- check
[ "$(subject origin/main)" = "Better message" ]
