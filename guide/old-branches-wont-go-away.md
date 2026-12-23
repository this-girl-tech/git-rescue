# Old branches won't go away

The pull request was merged and the branch was deleted on GitHub. Your computer still lists it.

![Terminal: Old branches won't go away](images/old-branches-wont-go-away-before.png)

## Look first

```bash
git branch -a
```

## Fix it

### 1. Clear out what no longer exists on GitHub

```bash
git fetch --prune
```

### 2. See which of your branches lost their partner

```bash
git branch -vv
```

### 3. Delete the local copy

```bash
git branch -d feature/login
git branch -a
```

Here is the whole fix in a terminal:

![Terminal: fixing "Old branches won't go away"](images/old-branches-wont-go-away-fix.png)

## Why it works

You have two things: your own branch, and a note about the one on GitHub. `--prune` clears the old notes. Your own branches are never deleted for you.

## Be careful

**Does Git refuse with "not fully merged"?** That is normal after "Squash and merge", because the commits have new IDs. Check that the work is in `main`, then use `-D`.

---

[Previous: My branch is far behind main](my-branch-is-far-behind-main.md) · [All 40 problems](../README.md#what-happened) · [Next: I have a merge conflict](i-have-a-merge-conflict.md)
