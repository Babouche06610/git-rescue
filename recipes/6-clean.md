# Make the history nicer

## I want to turn my last 3 commits into one
Only if you have not pushed them.
--- setup
save a.txt 1; save b.txt 1; save c.txt 1
--- run
git reset --soft HEAD~3
git commit -m "One clean commit"
--- check
[ "$(git rev-list --count HEAD)" = 4 ]; [ -e a.txt ]; [ -e c.txt ]

## I want to fix a commit that is not the last one
Only if you have not pushed it. Make the correction, then let Git slide it into the right commit.
--- setup
save login.txt typo "Add login"; commit=$(git rev-parse HEAD); save other.txt x "Other work"; echo fixed > login.txt
--- run
git add login.txt
git commit --fixup <commit>
git rebase -i --autosquash <commit>~1
--- check
[ "$(git rev-list --count HEAD)" = 5 ]; [ "$(git show HEAD~1:login.txt)" = fixed ]; [ "$(subject HEAD~1)" = "Add login" ]

## I committed with the wrong name or email
Set the right one, then sign the last commit again. Only if you have not pushed it.
--- setup
git commit -q --amend --no-edit --author "Wrong <wrong@example.com>"
--- run
git config user.name "Ada"
git config user.email "ada@example.com"
git commit --amend --no-edit --reset-author
--- check
[ "$(git log -1 --format='%an %ae')" = "Ada ada@example.com" ]

## I want to find which commit broke everything
Git tries the middle, then the middle of what is left. With a command that fails when it is broken, it finds the culprit alone: 1,000 commits take about 10 tries.
--- setup
for i in 1 2 3 4 5 6; do save "$i.txt" ok; done; save test.sh "exit 1" "The culprit"; for i in 7 8 9; do save "$i.txt" ok; done; echo '[ ! -e test.sh ] || sh test.sh' > ../check.sh; good=$(git rev-parse HEAD~10)
--- run
git bisect start
git bisect bad
git bisect good <good>
git bisect run sh ../check.sh
git bisect reset
--- check
[ "$(git branch --show-current)" = main ]; git bisect start HEAD "$good" > /dev/null; git bisect run sh ../check.sh > ../found.txt; grep "The culprit" ../found.txt

## My project points to the wrong server
--- setup
git init -q --bare ../new.git; url=../new.git
--- run
git remote set-url origin <url>
git remote -v
--- check
git push -q origin main 2> /dev/null; git -C ../new.git log -1 main
