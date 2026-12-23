# I typed the wrong commit message

You committed, then saw the typo. You haven't pushed yet.

![Terminal: I typed the wrong commit message](images/i-typed-the-wrong-commit-message-before.png)

## Look first

```bash
git log --oneline
```

## Fix it

### 1. Write the message again

`--amend` replaces your last commit.

```bash
git commit --amend -m "Add login page"
```

### 2. Check it

The commit has a new message and a new ID.

```bash
git log --oneline
```

Here is the whole fix in a terminal:

![Terminal: fixing "I typed the wrong commit message"](images/i-typed-the-wrong-commit-message-fix.png)

## Why it works

Git never edits a commit. It makes a new one with the same files and the message you want, then moves your branch to it. That is why the ID changed.

## Be careful

**Already pushed?** If nobody else uses the branch, run `git push --force-with-lease`. If the branch is shared, live with the typo.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 1
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[All 40 problems](../README.md#what-happened) · [Next: I left a file out of my commit](i-left-a-file-out-of-my-commit.md)
