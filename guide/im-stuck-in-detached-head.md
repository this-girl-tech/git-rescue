# I'm stuck in detached HEAD

You opened an old commit to look around, and then you committed something there.

![Terminal: I'm stuck in detached HEAD](images/im-stuck-in-detached-head-before.png)

## Look first

```bash
git status
```

## Fix it

### 1. Want to keep what you made? Give it a branch

```bash
git switch -c fix-shipping
```

### 2. Check it

Your commit now has a name.

```bash
git log --oneline --decorate -3
```

### 3. Only looking? Just go back

```bash
git switch main
```

Here is the whole fix in a terminal:

![Terminal: fixing "I'm stuck in detached HEAD"](images/im-stuck-in-detached-head-fix.png)

## Why it works

HEAD means "where I am now". It normally points to a branch. When you open a commit directly, it points to that commit, so new commits belong to no branch.

## Be careful

**Made commits, then left without a branch?** They aren't lost yet. Find the ID in `git reflog` and run `git branch my-work` with that ID after it.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 13
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I deleted a branch I still needed](i-deleted-a-branch-i-still-needed.md) · [All 40 problems](../README.md#what-happened) · [Next: My branch has the wrong name](my-branch-has-the-wrong-name.md)
