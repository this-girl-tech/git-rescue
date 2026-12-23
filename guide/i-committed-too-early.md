# I committed too early

The work isn't finished. You want the commit gone and every change kept.

![Terminal: I committed too early](images/i-committed-too-early-before.png)

## Look first

```bash
git log --oneline
```

## Fix it

### 1. Take the commit away, keep the work

`HEAD~1` means one commit back.

```bash
git reset --soft HEAD~1
```

### 2. Check that everything is still there

Your files are staged, ready for when you are done.

```bash
git status
```

Here is the whole fix in a terminal:

![Terminal: fixing "I committed too early"](images/i-committed-too-early-fix.png)

## Why it works

`--soft` only moves your branch back one commit. It doesn't touch your folder or what is staged, so nothing you wrote can be lost.

## Be careful

**Know the three resets.** `--soft` keeps your work staged. Plain `reset` keeps it, but not staged. `--hard` throws away uncommitted work.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 4
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: My commit has the wrong name or email](my-commit-has-the-wrong-name-or-email.md) · [All 40 problems](../README.md#what-happened) · [Next: I committed to main by mistake](i-committed-to-main-by-mistake.md)
