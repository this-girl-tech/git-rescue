# I made too many small commits

Four commits for one feature. You want one clean commit before anyone reviews it.

![Terminal: I made too many small commits](images/i-made-too-many-small-commits-before.png)

## Look first

```bash
git log --oneline
```

## Fix it

### 1. Go back four commits, then commit once

Count the commits you want to join, and use that number.

```bash
git reset --soft HEAD~4
git commit -m "Add search"
```

### 2. Check it

One feature, one commit.

```bash
git log --oneline
```

Here is the whole fix in a terminal:

![Terminal: fixing "I made too many small commits"](images/i-made-too-many-small-commits-fix.png)

## Why it works

The soft reset moves your branch back but leaves the final version of every file staged. Your new commit saves that final version in one go.

## Be careful

**Only join commits you haven't pushed.** Many teams also let GitHub do this for you. The button is called "Squash and merge".

## Practise it

From the main `git-rescue` folder:

```bash
./practice 17
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I committed to the wrong branch](i-committed-to-the-wrong-branch.md) · [All 40 problems](../README.md#what-happened) · [Next: I put two changes in one commit](i-put-two-changes-in-one-commit.md)
