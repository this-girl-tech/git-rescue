# I want to cancel a merge

There are conflicts everywhere and this isn't the right time.

![Terminal: I want to cancel a merge](images/i-want-to-cancel-a-merge-before.png)

## Look first

```bash
git status
```

## Fix it

### 1. Stop the merge

```bash
git merge --abort
```

### 2. Check it

You are back where you were before you started.

```bash
git status
```

Here is the whole fix in a terminal:

![Terminal: fixing "I want to cancel a merge"](images/i-want-to-cancel-a-merge-fix.png)

## Why it works

Until you commit, a merge isn't finished. Git remembers where your branch was and puts your files back to that point.

## Be careful

**Commit your own work before you merge.** If you had uncommitted edits when the merge began, Git may not be able to bring them back. The same way out works for `git rebase --abort` and `git cherry-pick --abort`.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 9
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I have a merge conflict](i-have-a-merge-conflict.md) · [All 40 problems](../README.md#what-happened) · [Next: I need to undo a finished merge](i-need-to-undo-a-finished-merge.md)
