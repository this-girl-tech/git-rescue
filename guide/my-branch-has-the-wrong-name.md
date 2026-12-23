# My branch has the wrong name

A typo in the branch name, and it is already on GitHub.

![Terminal: My branch has the wrong name](images/my-branch-has-the-wrong-name-before.png)

## Look first

```bash
git branch
```

## Fix it

### 1. Rename it on your computer

This renames the branch you are on.

```bash
git branch -m feature/login
git branch
```

### 2. Already pushed? Send the new name, delete the old one

```bash
git push -u origin feature/login
git push origin --delete feature/lgoin
```

Here is the whole fix in a terminal:

![Terminal: fixing "My branch has the wrong name"](images/my-branch-has-the-wrong-name-fix.png)

## Why it works

Renaming only changes the name on your computer. GitHub has its own copy with the old name. It can't be renamed from here, so you push a new one and delete the old one.

## Be careful

**Is there an open pull request?** Deleting the old branch closes it, and so does renaming the branch on the GitHub website. Keep the typo until it is merged, or open a new pull request.

---

[Previous: I'm stuck in detached HEAD](im-stuck-in-detached-head.md) · [All 40 problems](../README.md#what-happened) · [Next: I started my branch from the wrong place](i-started-my-branch-from-the-wrong-place.md)
