# I ran git add and staged my .env file

Your passwords are one commit away from GitHub. Nothing has left your computer yet.

![Terminal: I ran git add and staged my .env file](images/i-ran-git-add-and-staged-my-env-file-before.png)

## Look first

```bash
git status --short
```

## Fix it

### 1. Take it out of the next commit

The file stays in your folder.

```bash
git restore --staged .env
```

### 2. Make sure it never happens again

Files listed in `.gitignore` are skipped by `git add`.

```bash
echo ".env" >> .gitignore
git add .gitignore
git status --short
```

Here is the whole fix in a terminal:

![Terminal: fixing "I ran git add and staged my .env file"](images/i-ran-git-add-and-staged-my-env-file-fix.png)

## Why it works

`restore --staged` undoes the `git add` and nothing else. The ignore rule then hides the file from Git, so `git add .` is safe again.

## Be careful

**Already pushed it?** Ignoring the file is not enough. Read [I pushed a password or key](i-pushed-a-password-or-key.md).

## Practise it

From the main `git-rescue` folder:

```bash
./practice 5
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I deleted a file by accident](i-deleted-a-file-by-accident.md) · [All 40 problems](../README.md#what-happened) · [Next: I want to throw away my edits to one file](i-want-to-throw-away-my-edits-to-one-file.md)
