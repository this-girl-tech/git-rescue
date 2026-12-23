# I put two changes in one commit

A price change and a new footer went in together. If one has to be undone, both go.

![Terminal: I put two changes in one commit](images/i-put-two-changes-in-one-commit-before.png)

## Look first

```bash
git show --stat --oneline HEAD
```

## Fix it

### 1. Open the commit up again

Your edits stay in the folder. New files aren't listed here, but they stay too.

```bash
git reset HEAD~1
```

### 2. Commit the first change

```bash
git add cart.js
git commit -m "Lower shipping to 4"
```

### 3. Commit the second

```bash
git add footer.html
git commit -m "Add footer"
```

Here is the whole fix in a terminal:

![Terminal: fixing "I put two changes in one commit"](images/i-put-two-changes-in-one-commit-fix.png)

## Why it works

A plain reset removes the commit and empties the staging area. Your files don't change, so you can choose again what goes into each commit.

## Be careful

**Both changes in one file?** Use `git add -p`. Git shows you each edit and asks if you want it in this commit.

---

[Previous: I made too many small commits](i-made-too-many-small-commits.md) · [All 40 problems](../README.md#what-happened) · [Next: I deleted a file by accident](i-deleted-a-file-by-accident.md)
