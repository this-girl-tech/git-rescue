# I deleted a branch I still needed

You ran `-D` and it is gone. But look at the end of that line.

![Terminal: I deleted a branch I still needed](images/i-deleted-a-branch-i-still-needed-before.png)

## Fix it

### 1. Make the branch again at that commit

```bash
git branch feature/search 8192db1
```

### 2. Check it

All the commits are back.

```bash
git log --oneline -2 feature/search
```

### 3. No ID on your screen?

Find the last commit you made on that branch in the reflog.

```bash
git reflog
```

Here is the whole fix in a terminal:

![Terminal: fixing "I deleted a branch I still needed"](images/i-deleted-a-branch-i-still-needed-fix.png)

## Why it works

A branch is only a name that points at a commit. Deleting it removes the name. The commits stay, so a new name brings everything back.

## Be careful

**Don't wait too long.** Git clears out commits that no branch points to. By default you have about 30 days.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 10
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: My file is too big to push](my-file-is-too-big-to-push.md) · [All 40 problems](../README.md#what-happened) · [Next: I'm stuck in detached HEAD](im-stuck-in-detached-head.md)
