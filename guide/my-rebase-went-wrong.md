# My rebase went wrong

The rebase finished, but one of your commits is missing.

![Terminal: My rebase went wrong](images/my-rebase-went-wrong-before.png)

## Look first

```bash
git log --oneline
```

## Fix it

### 1. Find your branch from before

Every branch has its own reflog. Look for the line just before the rebase.

```bash
git reflog feature/login
```

### 2. Go back to it

```bash
git reset --hard 41a769f
git log --oneline
```

Here is the whole fix in a terminal:

![Terminal: fixing "My rebase went wrong"](images/my-rebase-went-wrong-fix.png)

## Why it works

Rebase doesn't move your commits. It makes copies and points your branch at them. The originals are still stored, so you can point the branch back.

## Be careful

**Still in the middle of it?** Run `git rebase --abort`. And commit or stash new edits before step 2, because `--hard` overwrites them.

---

[Previous: I need to undo a finished merge](i-need-to-undo-a-finished-merge.md) · [All 40 problems](../README.md#what-happened) · [Next: My cherry-pick has a conflict](my-cherry-pick-has-a-conflict.md)
