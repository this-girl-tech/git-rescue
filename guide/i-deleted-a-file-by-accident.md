# I deleted a file by accident

The file is gone from your folder, but it was in your last commit.

![Terminal: I deleted a file by accident](images/i-deleted-a-file-by-accident-before.png)

## Look first

```bash
git status --short
```

## Fix it

### 1. Bring it back

Git copies it from the staging area to your folder.

```bash
git restore notes.txt
```

### 2. Did you delete it with `git rm`?

Then the deletion is staged too, and the D sits in the first column. Restore both places.

```bash
git status --short
git restore --staged --worktree notes.txt
```

Here is the whole fix in a terminal:

![Terminal: fixing "I deleted a file by accident"](images/i-deleted-a-file-by-accident-fix.png)

## Why it works

Deleting a file only changes your folder. Git still has the version you last staged or committed, and `restore` copies that version back.

## Be careful

**This brings back the saved version.** Edits you made after your last commit or `git add` were never given to Git, so they don't come back.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 6
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I put two changes in one commit](i-put-two-changes-in-one-commit.md) · [All 40 problems](../README.md#what-happened) · [Next: I ran git add and staged my .env file](i-ran-git-add-and-staged-my-env-file.md)
