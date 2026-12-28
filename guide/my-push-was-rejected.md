# My push was rejected

Someone pushed before you did. Git won't let you write over their work.

![Terminal: My push was rejected](images/my-push-was-rejected-before.png)

## Fix it

### 1. Get their work and put yours on top

```bash
git pull --rebase
```

### 2. Push again

```bash
git push
```

### 3. Check it

Both commits are there.

```bash
git log --oneline
```

Here is the whole fix in a terminal:

![Terminal: fixing "My push was rejected"](images/my-push-was-rejected-fix.png)

## Why it works

GitHub only accepts a push that adds to what it already has. `--rebase` takes your commits off, brings in theirs, then puts yours back on top.

## Be careful

**Don't reach for `--force`.** It would get your push through by deleting their commit.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 15
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: My stash won't apply](my-stash-wont-apply.md) · [All 40 problems](../README.md#what-happened) · [Next: I pushed a bad commit](i-pushed-a-bad-commit.md)
