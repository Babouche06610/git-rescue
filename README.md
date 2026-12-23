<div align="center">

<img src="assets/banner.svg" alt="git-rescue, by BOX² Studio" width="100%" />

**You broke something with Git. Find your sentence below, copy the commands.**

</div>

39 situations, in plain words. Take a breath first: if you committed it, it is almost certainly still there.

**The commands are tested.** For each one, a script creates the problem in a real project, runs what you see here, and checks that it is fixed. This happens again on every change.

Replace the parts between `<` and `>`. ⚠️ marks commands that can lose work. Not sure? Copy the whole folder first, `.git` included: that is a complete backup.


**Undo something**

- [I wrote the wrong commit message](#i-wrote-the-wrong-commit-message)
- [I forgot a file in my last commit](#i-forgot-a-file-in-my-last-commit)
- [I want to undo my last commit but keep my work](#i-want-to-undo-my-last-commit-but-keep-my-work)
- [I want my last commit gone, work included](#i-want-my-last-commit-gone-work-included)
- [I want to undo a commit I already pushed](#i-want-to-undo-a-commit-i-already-pushed)
- [I want to undo a merge I already pushed](#i-want-to-undo-a-merge-i-already-pushed)
- [I want to undo the merge or pull I just did](#i-want-to-undo-the-merge-or-pull-i-just-did)
- [I broke a file and want it back as it was](#i-broke-a-file-and-want-it-back-as-it-was)
- [I added a file I did not want to commit](#i-added-a-file-i-did-not-want-to-commit)
- [I want to start clean, without regretting it](#i-want-to-start-clean-without-regretting-it)
- [I want to delete all the files Git does not follow](#i-want-to-delete-all-the-files-git-does-not-follow)

**Find something I lost**

- [I lost commits after git reset --hard](#i-lost-commits-after-git-reset---hard)
- [I deleted a branch that was not merged](#i-deleted-a-branch-that-was-not-merged)
- [I deleted a file and already committed](#i-deleted-a-file-and-already-committed)
- [I want an old version of one file](#i-want-an-old-version-of-one-file)
- [I dropped a stash](#i-dropped-a-stash)
- [I lost a file I had added but never committed](#i-lost-a-file-i-had-added-but-never-committed)
- [I made commits on a detached HEAD](#i-made-commits-on-a-detached-head)
- [I want to know when a line disappeared](#i-want-to-know-when-a-line-disappeared)

**I was on the wrong branch**

- [I committed on main instead of a new branch](#i-committed-on-main-instead-of-a-new-branch)
- [I committed on the wrong existing branch](#i-committed-on-the-wrong-existing-branch)
- [I started working on the wrong branch, nothing committed](#i-started-working-on-the-wrong-branch-nothing-committed)
- [Git won't let me switch branches because of my changes](#git-wont-let-me-switch-branches-because-of-my-changes)
- [I want to rename my branch](#i-want-to-rename-my-branch)

**I am stuck in the middle of something**

- [I have conflicts and want to go back](#i-have-conflicts-and-want-to-go-back)
- [I have a conflict and want their version of the file](#i-have-a-conflict-and-want-their-version-of-the-file)
- [My push is rejected because the server has new commits](#my-push-is-rejected-because-the-server-has-new-commits)
- [My rebase went wrong and I already finished it](#my-rebase-went-wrong-and-i-already-finished-it)
- [I just want exactly what is on the server](#i-just-want-exactly-what-is-on-the-server)
- [I have to force push without erasing a teammate's work](#i-have-to-force-push-without-erasing-a-teammates-work)

**I committed something I should not have**

- [I committed a secret and have not pushed yet](#i-committed-a-secret-and-have-not-pushed-yet)
- [I pushed a secret](#i-pushed-a-secret)
- [My .gitignore does nothing](#my-gitignore-does-nothing)
- [A file is too big and blocks my push](#a-file-is-too-big-and-blocks-my-push)

**Make the history nicer**

- [I want to turn my last 3 commits into one](#i-want-to-turn-my-last-3-commits-into-one)
- [I want to fix a commit that is not the last one](#i-want-to-fix-a-commit-that-is-not-the-last-one)
- [I committed with the wrong name or email](#i-committed-with-the-wrong-name-or-email)
- [I want to find which commit broke everything](#i-want-to-find-which-commit-broke-everything)
- [My project points to the wrong server](#my-project-points-to-the-wrong-server)

## Undo something

### I wrote the wrong commit message

Only if you have not pushed it yet.

```sh
git commit --amend -m "The right message"
```

### I forgot a file in my last commit

Adds it to the commit you just made, with the same message. Only if you have not pushed it yet.

```sh
git add forgotten.txt
git commit --amend --no-edit
```

### I want to undo my last commit but keep my work

The commit disappears, your files don't move.

```sh
git reset --soft HEAD~1
```

### I want my last commit gone, work included

⚠️ This also deletes changes you have not committed. The commit itself can still be [found again](#i-lost-commits-after-git-reset---hard) for a few weeks.

```sh
git reset --hard HEAD~1
```

### I want to undo a commit I already pushed

Makes a new commit that does the opposite. Nobody else's history breaks. Find the commit with `git log --oneline`.

```sh
git revert --no-edit <commit>
```

### I want to undo a merge I already pushed

`-m 1` means "keep the side I merged into". To merge that branch again later, first revert this revert.

```sh
git revert --no-edit -m 1 <commit>
```

### I want to undo the merge or pull I just did

Git remembers where you were just before. ⚠️ Commit or stash your changes first.

```sh
git reset --hard ORIG_HEAD
```

### I broke a file and want it back as it was

⚠️ Your uncommitted changes to this file are lost for good.

```sh
git restore app.py
```

### I added a file I did not want to commit

Takes it out of the next commit. The file itself stays as it is.

```sh
git restore --staged notes.txt
```

### I want to start clean, without regretting it

Puts everything aside, new files included. Changed your mind? `git stash pop`.

```sh
git stash --include-untracked
```

### I want to delete all the files Git does not follow

The first command only shows what would go. ⚠️ The second one really deletes, and Git has no copy.

```sh
git clean -nd
git clean -fd
```

## Find something I lost

### I lost commits after git reset --hard

Git keeps a diary of where you have been. Find the line just before the accident, and go back to it. ⚠️ Commit or stash current changes first.

```sh
git reflog
git reset --hard <commit>
```

### I deleted a branch that was not merged

The diary has its last commit too. Look for the branch's name or your last message.

```sh
git reflog
git branch feature <commit>
```

### I deleted a file and already committed

The first command finds the commit that deleted it. `~1` means "just before".

```sh
git log --oneline --diff-filter=D -- old.txt
git restore --source=<commit>~1 old.txt
```

### I want an old version of one file

The rest of the project does not move. To only look at it, use `git show HEAD~2:app.py`.

```sh
git restore --source=HEAD~2 app.py
```

### I dropped a stash

It is still there, without a name. This lists the lost ones: look inside with `git show`, then apply the right one.

```sh
git fsck --no-reflogs --unreachable | grep commit
git stash apply <commit>
```

### I lost a file I had added but never committed

`git add` already saved a copy. This writes the lost copies in `.git/lost-found/other`, without their names.

```sh
git fsck --lost-found
```

### I made commits on a detached HEAD

Give them a branch before going anywhere else.

```sh
git switch -c my-work
```

### I want to know when a line disappeared

Lists every commit that added or removed this exact text.

```sh
git log --oneline -S "timeout = 30"
```

## I was on the wrong branch

### I committed on main instead of a new branch

Names the current state, moves main back, then goes to the new branch. Change `1` to the number of commits to move. ⚠️ Commit everything first.

```sh
git branch my-feature
git reset --hard HEAD~1
git switch my-feature
```

### I committed on the wrong existing branch

Copies the commit to the right branch, then removes it from the wrong one. Only if you have not pushed it.

```sh
git switch right
git cherry-pick wrong
git switch wrong
git reset --hard HEAD~1
```

### I started working on the wrong branch, nothing committed

A new branch takes your changes with it.

```sh
git switch -c my-feature
```

### Git won't let me switch branches because of my changes

Put them aside, switch, take them back.

```sh
git stash
git switch other
git stash pop
```

### I want to rename my branch

Also on the server: push the new name, delete the old one.

```sh
git branch -m new-name
git push -u origin new-name
git push origin --delete old-name
```

## I am stuck in the middle of something

### I have conflicts and want to go back

Everything is as it was before the merge. For a rebase, it is `git rebase --abort`.

```sh
git merge --abort
```

### I have a conflict and want their version of the file

`--ours` keeps yours instead. During a rebase the two are swapped.

```sh
git checkout --theirs app.py
git add app.py
git commit --no-edit
```

### My push is rejected because the server has new commits

Puts your commits on top of theirs, then sends them.

```sh
git pull --rebase
git push
```

### My rebase went wrong and I already finished it

`git reflog` shows where the branch was before the rebase started. Go back there.

```sh
git reflog
git reset --hard <commit>
```

### I just want exactly what is on the server

⚠️ Your local commits leave the branch, and uncommitted changes are lost for good.

```sh
git fetch origin
git reset --hard origin/main
```

### I have to force push without erasing a teammate's work

Refuses if someone pushed since your last fetch. Plain `--force` would erase their commits.

```sh
git push --force-with-lease
```

## I committed something I should not have

### I committed a secret and have not pushed yet

Removes `.env` from the commit, keeps it on your computer, and ignores it from now on.

```sh
echo ".env" >> .gitignore
git rm --cached .env
git add .gitignore
git commit --amend --no-edit
```

### I pushed a secret

**Cancel the key first, at the service that gave it to you.** Bots read public pushes within minutes, and deleting the file does not remove it from the history. Once the key is dead, stop following the file:

```sh
echo ".env" >> .gitignore
git rm --cached .env
git add .gitignore
git commit -m "Stop tracking .env"
git push
```

### My .gitignore does nothing

It only works on files Git does not follow yet. This makes Git forget everything and add it again, with the rules applied. ⚠️ Commit your work first.

```sh
git rm -r --cached --quiet .
git add .
git commit -m "Apply .gitignore"
```

### A file is too big and blocks my push

Works even if the file is a few commits back: your unpushed commits become a single one, without the file.

```sh
git reset --soft origin/main
git rm --cached big.zip
git commit -m "Everything except the big file"
git push
```

## Make the history nicer

### I want to turn my last 3 commits into one

Only if you have not pushed them.

```sh
git reset --soft HEAD~3
git commit -m "One clean commit"
```

### I want to fix a commit that is not the last one

Only if you have not pushed it. Make the correction, then let Git slide it into the right commit.

```sh
git add login.txt
git commit --fixup <commit>
git rebase -i --autosquash <commit>~1
```

### I committed with the wrong name or email

Set the right one, then sign the last commit again. Only if you have not pushed it.

```sh
git config user.name "Ada"
git config user.email "ada@example.com"
git commit --amend --no-edit --reset-author
```

### I want to find which commit broke everything

Git tries the middle, then the middle of what is left. With a command that fails when it is broken, it finds the culprit alone: 1,000 commits take about 10 tries.

```sh
git bisect start
git bisect bad
git bisect good <good>
git bisect run sh ../check.sh
git bisect reset
```

### My project points to the wrong server



```sh
git remote set-url origin <url>
git remote -v
```

## Add a situation

Yours is missing? [Tell us what happened](https://github.com/Babouche06610/git-rescue/issues/new), or add it to a file in `recipes/`: the problem, the commands, and a check. Then run `python3 build.py`, which tests everything and writes this page. It needs Git, Bash and Python 3.9 or newer.

If this saved your day, a star helps the next person find it.

---

**The BOX² Studio team:** Babouche (founder, lead developer) · killian.maro (co-lead developer) · slimecarlate (CMO) · SirMacFrog (designer) · lilayo (administrator)

Made by [BOX² Studio](https://github.com/Babouche06610). Also: [errors-explained](https://github.com/Babouche06610/errors-explained) · [Discord](https://discord.gg/krqDb83zG6) · [Support us](https://buymeacoffee.com/box2studio) · MIT license
