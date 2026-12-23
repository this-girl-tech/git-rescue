# I committed to main by mistake

You meant to make a branch first. Now the login page sits on `main`, and you haven't pushed yet.

![Terminal: I committed to main by mistake](images/i-committed-to-main-by-mistake-before.png)

## Look first

```bash
git status
git log --oneline
```

## Fix it

### 1. Put a new label on your work

A branch is a label on a commit. Now the commit is safe, whatever happens to `main`.

```bash
git branch feature/login
```

### 2. Move main back one commit

`HEAD~1` means one commit back. If you made three commits, use `HEAD~3`.

```bash
git reset --keep HEAD~1
```

### 3. Switch to your new branch and check

The login page is on your branch. `main` is one commit behind it.

```bash
git switch feature/login
git log --oneline --decorate
```

Here is the whole fix in a terminal:

![Terminal: fixing "I committed to main by mistake"](images/i-committed-to-main-by-mistake-fix.png)

## Why it works

You don't move any code. You only move labels. The commit itself never changes.

## Be careful

**Why `--keep` and not `--hard`?** If you have uncommitted edits that would be overwritten, `--keep` stops and tells you. `--hard` just deletes them.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 3
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I committed too early](i-committed-too-early.md) · [All 40 problems](../README.md#what-happened) · [Next: I committed to the wrong branch](i-committed-to-the-wrong-branch.md)
