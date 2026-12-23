# I have a merge conflict

Two branches changed the same line. Git can't know which one you want, so it stops and asks you.

![Terminal: I have a merge conflict](images/i-have-a-merge-conflict-before.png)

## Fix it

### 1. Write the line you want

Open the file and delete all three marker lines. Here we keep both ideas: free over 50, and 4 otherwise.

### 2. Tell Git it is solved, then finish the merge

`git add` marks the file as done. The commit completes the merge.

```bash
git add cart.js
git commit --no-edit
```

### 3. Look at the result

Two lines of work, joined at the top.

```bash
git log --oneline --graph
```

Here is the whole fix in a terminal:

![Terminal: fixing "I have a merge conflict"](images/i-have-a-merge-conflict-fix.png)

## Why it works

Git merges everything it can on its own. It only stops where both branches changed the same lines, because choosing is your job.

## Be careful

**Before you commit, run your app.** Git does not check your work. It will commit broken code, or a marker you forgot to delete. Not ready? Run `git merge --abort`.

---

[Previous: Old branches won't go away](old-branches-wont-go-away.md) · [All 40 problems](../README.md#what-happened) · [Next: I want to cancel a merge](i-want-to-cancel-a-merge.md)
