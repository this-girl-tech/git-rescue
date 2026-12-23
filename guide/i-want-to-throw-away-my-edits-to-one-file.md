# I want to throw away my edits to one file

An experiment went badly. You want this file back the way it was, and nothing else touched.

![Terminal: I want to throw away my edits to one file](images/i-want-to-throw-away-my-edits-to-one-file-before.png)

## Look first

```bash
git diff cart.js
```

## Fix it

### 1. Look at the edits, then drop them

Read the diff above first. This is the last time you will see them.

```bash
git restore cart.js
```

### 2. Check it

```bash
git status
```

Here is the whole fix in a terminal:

![Terminal: fixing "I want to throw away my edits to one file"](images/i-want-to-throw-away-my-edits-to-one-file-fix.png)

## Why it works

Git copies the staged version of the file over the one in your folder. If you haven't staged anything, that is the version from your last commit.

## Be careful

**This can't be undone,** because those edits were never saved in Git. Not sure? Put them away instead with `git stash push -m "maybe later" cart.js`. You can bring them back with `git stash pop`.

---

[Previous: I ran git add and staged my .env file](i-ran-git-add-and-staged-my-env-file.md) · [All 40 problems](../README.md#what-happened) · [Next: I need an old version of one file](i-need-an-old-version-of-one-file.md)
