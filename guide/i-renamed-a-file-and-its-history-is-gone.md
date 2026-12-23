# I renamed a file and its history is gone

You renamed `cart.js` to `basket.js`. Now the log starts at the rename.

![Terminal: I renamed a file and its history is gone](images/i-renamed-a-file-and-its-history-is-gone-before.png)

## Look first

```bash
git log --oneline -- basket.js
```

## Fix it

### Ask Git to follow the rename

It carries on under the old name.

```bash
git log --oneline --follow -- basket.js
```

Here is the whole fix in a terminal:

![Terminal: fixing "I renamed a file and its history is gone"](images/i-renamed-a-file-and-its-history-is-gone-fix.png)

## Why it works

Git doesn't record renames. It sees one file disappear and a very similar one appear, and works out that they are the same file. `--follow` tells the log to do that check.

## Be careful

**Rename and edit in separate commits.** If you rename a file and rewrite most of it at the same time, the two versions look too different and Git can't connect them.

---

[Previous: I deleted a file many commits ago](i-deleted-a-file-many-commits-ago.md) · [All 40 problems](../README.md#what-happened) · [Next: My file is too big to push](my-file-is-too-big-to-push.md)
