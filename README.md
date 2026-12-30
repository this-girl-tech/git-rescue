![Git Rescue: you broke Git, here is the undo](assets/cover.png)

# Git Rescue

Forty things that go wrong in Git, and how to fix each one. Every page shows what you see in the terminal, the commands to run, and why they work.

**[Download the free handbook (PDF, 52 pages)](assets/git-rescue-handbook.pdf)**

[![Three pages from the handbook](assets/preview.png)](assets/git-rescue-handbook.pdf)

## What happened?

Find your problem. Most fixes have more than one step, so open the page before you run anything.

### Commits

| Problem | Start with |
|---|---|
| [I typed the wrong commit message](guide/i-typed-the-wrong-commit-message.md) | `git commit --amend -m "Add login page"` |
| [I left a file out of my commit](guide/i-left-a-file-out-of-my-commit.md) | `git add style.css` |
| [My commit has the wrong name or email](guide/my-commit-has-the-wrong-name-or-email.md) | `git config user.name "Sarah"` |
| [I committed too early](guide/i-committed-too-early.md) | `git reset --soft HEAD~1` |
| [I committed to main by mistake](guide/i-committed-to-main-by-mistake.md) | `git branch feature/login` |
| [I committed to the wrong branch](guide/i-committed-to-the-wrong-branch.md) | `git switch fix-header` |
| [I made too many small commits](guide/i-made-too-many-small-commits.md) | `git reset --soft HEAD~4` |
| [I put two changes in one commit](guide/i-put-two-changes-in-one-commit.md) | `git reset HEAD~1` |

### Files

| Problem | Start with |
|---|---|
| [I deleted a file by accident](guide/i-deleted-a-file-by-accident.md) | `git restore notes.txt` |
| [I ran git add and staged my .env file](guide/i-ran-git-add-and-staged-my-env-file.md) | `git restore --staged .env` |
| [I want to throw away my edits to one file](guide/i-want-to-throw-away-my-edits-to-one-file.md) | `git restore cart.js` |
| [I need an old version of one file](guide/i-need-an-old-version-of-one-file.md) | `git show <commit-id>:cart.js` |
| [My .gitignore does nothing](guide/my-gitignore-does-nothing.md) | `git ls-files debug.log` |
| [I deleted a file many commits ago](guide/i-deleted-a-file-many-commits-ago.md) | `git restore --source <commit-id>~1 coupon.js` |
| [I renamed a file and its history is gone](guide/i-renamed-a-file-and-its-history-is-gone.md) | `git log --oneline --follow -- basket.js` |
| [My file is too big to push](guide/my-file-is-too-big-to-push.md) | `git rm --cached demo.mp4` |

### Branches

| Problem | Start with |
|---|---|
| [I deleted a branch I still needed](guide/i-deleted-a-branch-i-still-needed.md) | `git branch feature/search <commit-id>` |
| [I'm stuck in detached HEAD](guide/im-stuck-in-detached-head.md) | `git switch -c fix-shipping` |
| [My branch has the wrong name](guide/my-branch-has-the-wrong-name.md) | `git branch -m feature/login` |
| [I started my branch from the wrong place](guide/i-started-my-branch-from-the-wrong-place.md) | `git rebase --onto main feature/login help-page` |
| [My branch is far behind main](guide/my-branch-is-far-behind-main.md) | `git fetch` |
| [Old branches won't go away](guide/old-branches-wont-go-away.md) | `git fetch --prune` |

### Merging

| Problem | Start with |
|---|---|
| [I have a merge conflict](guide/i-have-a-merge-conflict.md) | `git status` |
| [I want to cancel a merge](guide/i-want-to-cancel-a-merge.md) | `git merge --abort` |
| [I need to undo a finished merge](guide/i-need-to-undo-a-finished-merge.md) | `git reset --keep HEAD~1` |
| [My rebase went wrong](guide/my-rebase-went-wrong.md) | `git reflog feature/login` |
| [My cherry-pick has a conflict](guide/my-cherry-pick-has-a-conflict.md) | `git status` |
| [My stash won't apply](guide/my-stash-wont-apply.md) | `git status` |

### Pushing and pulling

| Problem | Start with |
|---|---|
| [My push was rejected](guide/my-push-was-rejected.md) | `git pull --rebase` |
| [I pushed a bad commit](guide/i-pushed-a-bad-commit.md) | `git revert --no-edit HEAD` |
| [I pushed a password or key](guide/i-pushed-a-password-or-key.md) | Cancel the key first |
| [Someone force pushed](guide/someone-force-pushed.md) | `git branch backup` |
| [My remote address is wrong](guide/my-remote-address-is-wrong.md) | `git remote -v` |
| [Git says there is no upstream branch](guide/git-says-there-is-no-upstream-branch.md) | `git push -u origin feature/search` |
| [Permission denied (publickey)](guide/permission-denied-publickey.md) | `ls ~/.ssh` |

### Lost work

| Problem | Start with |
|---|---|
| [I ran git reset --hard and lost a commit](guide/i-ran-git-reset-hard-and-lost-a-commit.md) | `git reflog` |
| [I dropped a stash](guide/i-dropped-a-stash.md) | `git fsck --no-reflogs` |
| [I staged a file, then lost it](guide/i-staged-a-file-then-lost-it.md) | `git fsck --lost-found` |
| [Which commit caused this bug?](guide/which-commit-caused-this-bug.md) | `git bisect start` |
| [Who changed this line, and why?](guide/who-changed-this-line-and-why.md) | `git blame cart.js` |

## Practise on a repo you can't ruin

One command breaks a throwaway repo on purpose. You fix it.

```bash
git clone https://github.com/this-girl-tech/git-rescue.git
cd git-rescue
./practice 1
```

It tells you the goal. When you think it's fixed, check yourself:

```bash
./practice check
```

Stuck? Run `./practice answer`.

| # | Exercise |
|---|---|
| 1 | [I typed the wrong commit message](rescues/01-wrong-commit-message/README.md) |
| 2 | [I forgot to add a file to my commit](rescues/02-forgot-a-file/README.md) |
| 3 | [I committed to main instead of a new branch](rescues/03-committed-to-main/README.md) |
| 4 | [I want to undo my last commit but keep my work](rescues/04-undo-last-commit-keep-work/README.md) |
| 5 | [I ran git add . and staged my .env file](rescues/05-staged-the-wrong-file/README.md) |
| 6 | [I deleted a file by accident](rescues/06-deleted-a-file/README.md) |
| 7 | [I ran git reset --hard and lost a commit](rescues/07-reset-hard-lost-commit/README.md) |
| 8 | [I pushed a bad commit](rescues/08-undo-a-pushed-commit/README.md) |
| 9 | [I started a merge and now there are conflicts everywhere](rescues/09-merge-conflict-panic/README.md) |
| 10 | [I deleted a branch I still needed](rescues/10-deleted-a-branch/README.md) |
| 11 | [I added a file to .gitignore but Git still tracks it](rescues/11-gitignore-not-working/README.md) |
| 12 | [I committed to the wrong branch](rescues/12-commit-on-wrong-branch/README.md) |
| 13 | [Git says I am in detached HEAD state](rescues/13-detached-head/README.md) |
| 14 | [I dropped a stash I still needed](rescues/14-dropped-a-stash/README.md) |
| 15 | [Git rejected my push](rescues/15-push-rejected/README.md) |
| 16 | [I need the old version of just one file](rescues/16-get-old-version-of-a-file/README.md) |
| 17 | [I made too many messy little commits](rescues/17-too-many-small-commits/README.md) |

Everything happens inside a `playground` folder, so your own projects are never touched. It is written for macOS, Linux and Git Bash on Windows. You need Git 2.32 or newer.

## Three rules that prevent most disasters

1. Run `git status` before you fix anything.
2. If you already pushed to a shared branch, use `git revert`, not `git reset`.
3. Commit often. Git can nearly always bring back a commit. It usually can't bring back work you never committed.

## Did Git do something else to you?

[Open an issue](https://github.com/this-girl-tech/git-rescue/issues) and describe it.

Star the repo so you can find it the next time Git goes wrong.

Made by [@this.girl.tech](https://www.instagram.com/this.girl.tech/)
