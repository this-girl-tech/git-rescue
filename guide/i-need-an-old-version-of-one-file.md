# I need an old version of one file

The cart worked before the rewrite. You want that one file back, not the whole project.

![Terminal: I need an old version of one file](images/i-need-an-old-version-of-one-file-before.png)

## Look first

```bash
git log --oneline -- cart.js
```

## Fix it

### 1. Look at the old version first

Write the commit ID, a colon, then the file path.

```bash
git show 20c613f:cart.js
```

### 2. Bring it into your folder

It shows up as a normal edit. Commit it if you want to keep it.

```bash
git restore --source 20c613f cart.js
git status --short
```

Here is the whole fix in a terminal:

![Terminal: fixing "I need an old version of one file"](images/i-need-an-old-version-of-one-file-fix.png)

## Why it works

Every commit has a full copy of your project. `--source` tells Git which commit to take the file from.

## Be careful

**This replaces the file in your folder.** If it has edits you want to keep, commit them first.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 16
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I want to throw away my edits to one file](i-want-to-throw-away-my-edits-to-one-file.md) · [All 40 problems](../README.md#what-happened) · [Next: My .gitignore does nothing](my-gitignore-does-nothing.md)
