# My stash won't apply

You put work away, the file changed, and now it won't come back cleanly.

![Terminal: My stash won't apply](images/my-stash-wont-apply-before.png)

## Fix it

### 1. Open the file and choose

The top is what you have now. The bottom is from your stash.

### 2. Mark it as solved

The second command unstages it, so it is a normal edit again.

```bash
git add cart.js
git restore --staged cart.js
git status --short
```

### 3. Delete the stash yourself

```bash
git stash drop
```

Here is the whole fix in a terminal:

![Terminal: fixing "My stash won't apply"](images/my-stash-wont-apply-fix.png)

## Why it works

`pop` means apply, then delete. When there is a conflict, Git skips the deleting, so you always have a second chance.

## Be careful

**Don't drop it too soon.** Check that the file has everything you need before step 3.

---

[Previous: My cherry-pick has a conflict](my-cherry-pick-has-a-conflict.md) · [All 40 problems](../README.md#what-happened) · [Next: My push was rejected](my-push-was-rejected.md)
