# I staged a file, then lost it

You ran `git add`, then a hard reset. You never committed, so the reflog can't help.

![Terminal: I staged a file, then lost it](images/i-staged-a-file-then-lost-it-before.png)

## Look first

```bash
git fsck --lost-found
```

## Fix it

### 1. Look inside it

You may see several. Check them one at a time.

```bash
git show 6a7ce96
```

### 2. Save it under its name again

```bash
git show 6a7ce96 > plan.txt
```

Here is the whole fix in a terminal:

![Terminal: fixing "I staged a file, then lost it"](images/i-staged-a-file-then-lost-it-fix.png)

## Why it works

`git add` already stores a copy of the file. The reset removed the name but not the contents, and `git fsck` finds stored contents that nothing uses.

## Be careful

**This only works because the file was staged.** If you never ran `git add`, Git never had a copy. Look at your editor's local history instead. VS Code calls it Timeline.

---

[Previous: I dropped a stash](i-dropped-a-stash.md) · [All 40 problems](../README.md#what-happened) · [Next: Which commit caused this bug?](which-commit-caused-this-bug.md)
