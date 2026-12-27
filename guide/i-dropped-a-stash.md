# I dropped a stash

You deleted the wrong one. If the terminal is still open, the ID is right there.

![Terminal: I dropped a stash](images/i-dropped-a-stash-before.png)

## Fix it

### 1. Apply it with the ID

The first seven characters are enough.

```bash
git stash apply 6fb3e5b
```

### 2. Closed the terminal? Search for it

Git lists every commit nothing points to. Yours may show several.

```bash
git fsck --no-reflogs
```

### 3. Look inside before you apply it

Stashes start with "WIP on".

```bash
git show --stat --oneline 6fb3e5b
```

Here is the whole fix in a terminal:

![Terminal: fixing "I dropped a stash"](images/i-dropped-a-stash-fix.png)

## Why it works

A stash is a commit that isn't on any branch. Dropping it removes it from the list, but the commit stays until Git cleans up.

## Be careful

**You have about two weeks** before Git may delete it. Next time, name your stashes with `git stash push -m "new cart"`, so the list is easier to read.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 14
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I ran git reset --hard and lost a commit](i-ran-git-reset-hard-and-lost-a-commit.md) · [All 40 problems](../README.md#what-happened) · [Next: I staged a file, then lost it](i-staged-a-file-then-lost-it.md)
