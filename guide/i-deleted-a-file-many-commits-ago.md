# I deleted a file many commits ago

Someone needs the coupon code that was "cleaned up" weeks ago. It isn't in the project any more.

![Terminal: I deleted a file many commits ago](images/i-deleted-a-file-many-commits-ago-before.png)

## Look first

```bash
git log --oneline --diff-filter=D -- coupon.js
```

## Fix it

### 1. Take the file from just before that

`567cb59` is the commit that deleted it. `~1` means the one before.

```bash
git restore --source 567cb59~1 coupon.js
```

### 2. Check it

It is back in your folder as a new file. Add and commit it to keep it.

```bash
git status --short
```

Here is the whole fix in a terminal:

![Terminal: fixing "I deleted a file many commits ago"](images/i-deleted-a-file-many-commits-ago-fix.png)

## Why it works

Deleting a file only removes it from later commits. The older ones still have it. `--diff-filter=D` lists only the commits that deleted something.

## Be careful

**Forgot the file's name?** Run `git log --diff-filter=D --summary`. It lists every file that was ever deleted.

---

[Previous: My .gitignore does nothing](my-gitignore-does-nothing.md) · [All 40 problems](../README.md#what-happened) · [Next: I renamed a file and its history is gone](i-renamed-a-file-and-its-history-is-gone.md)
