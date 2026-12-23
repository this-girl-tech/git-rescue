# I ran git reset --hard and lost a commit

You went back one commit, and the checkout page you just finished is gone. Even `git log` can't see it.

![Terminal: I ran git reset --hard and lost a commit](images/i-ran-git-reset-hard-and-lost-a-commit-before.png)

## Fix it

### 1. Open the reflog

Git writes down every place you have been.

```bash
git reflog
```

### 2. Check it is the right one

Look inside first.

```bash
git show --stat 1a32634
```

### 3. Go back to it

Use the ID from step 1. Yours will be different.

```bash
git reset --hard 1a32634
git log --oneline
```

Here is the whole fix in a terminal:

![Terminal: fixing "I ran git reset --hard and lost a commit"](images/i-ran-git-reset-hard-and-lost-a-commit-fix.png)

## Why it works

The reset moved the `main` label back. Your commit was still stored. It just had no label pointing at it, so `git log` skipped it.

## Be careful

**Before step 3,** commit or stash new edits. `--hard` overwrites them.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 7
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: Permission denied (publickey)](permission-denied-publickey.md) · [All 40 problems](../README.md#what-happened) · [Next: I dropped a stash](i-dropped-a-stash.md)
