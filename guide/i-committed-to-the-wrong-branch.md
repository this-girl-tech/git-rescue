# I committed to the wrong branch

The header fix belongs on `fix-header`, but you made it on `feature/login`.

![Terminal: I committed to the wrong branch](images/i-committed-to-the-wrong-branch-before.png)

## Look first

```bash
git log --oneline --decorate -3
```

## Fix it

### 1. Copy the commit to the right branch

Use the ID of your own commit.

```bash
git switch fix-header
git cherry-pick 5141802
```

### 2. Remove it from the wrong one

Go back and move that branch one commit back.

```bash
git switch feature/login
git reset --keep HEAD~1
```

### 3. Check both

Each branch ends with its own work.

```bash
git log --oneline -1 fix-header
git log --oneline -1 feature/login
```

Here is the whole fix in a terminal:

![Terminal: fixing "I committed to the wrong branch"](images/i-committed-to-the-wrong-branch-fix.png)

## Why it works

`cherry-pick` makes the same change again on the branch you are on. After that you have two copies, so it is safe to remove the first.

## Be careful

**Copy first, remove second.** If the cherry-pick stops with a conflict, sort that out before you do step 2.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 12
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I committed to main by mistake](i-committed-to-main-by-mistake.md) · [All 40 problems](../README.md#what-happened) · [Next: I made too many small commits](i-made-too-many-small-commits.md)
