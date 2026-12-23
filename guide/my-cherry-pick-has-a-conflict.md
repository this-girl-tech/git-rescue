# My cherry-pick has a conflict

You only wanted one commit, but it touches a line you changed too.

![Terminal: My cherry-pick has a conflict](images/my-cherry-pick-has-a-conflict-before.png)

## Fix it

### 1. Open the file and choose

The top part is yours. The bottom part is the commit you are picking. Leave only the line you want.

### 2. Mark it as solved and carry on

```bash
git add cart.js
git cherry-pick --continue
```

Here is the whole fix in a terminal:

![Terminal: fixing "My cherry-pick has a conflict"](images/my-cherry-pick-has-a-conflict-fix.png)

## Why it works

A cherry-pick applies one commit's change to your branch. If the lines around it are different here, Git can't place the change on its own, so it asks you.

## Be careful

**Use `--continue`, and don't start again.** Git remembers which commit you were picking and keeps its message. To give up, run `git cherry-pick --abort`.

---

[Previous: My rebase went wrong](my-rebase-went-wrong.md) · [All 40 problems](../README.md#what-happened) · [Next: My stash won't apply](my-stash-wont-apply.md)
