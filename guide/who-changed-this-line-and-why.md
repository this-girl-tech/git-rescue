# Who changed this line, and why?

The order limit used to be 10. Before you change it back, find out if there was a reason.

![Terminal: Who changed this line, and why?](images/who-changed-this-line-and-why-before.png)

## Look first

```bash
git blame cart.js
```

## Fix it

### 1. Open that commit

The message tells you why. The diff shows what else changed with it.

```bash
git show 23552a5d
```

### 2. See every change to that line

`3,3` means from line 3 to line 3.

```bash
git log --oneline -s -L 3,3:cart.js
```

Here is the whole fix in a terminal:

![Terminal: fixing "Who changed this line, and why?"](images/who-changed-this-line-and-why-fix.png)

## Why it works

Blame shows the last commit that touched each line. That isn't always the person who wrote it. Someone may only have changed the spacing.

## Be careful

**Skip the spacing changes with `git blame -w`.** And write the reason in your own commit messages. One day the person searching will be you.

---

[Previous: Which commit caused this bug?](which-commit-caused-this-bug.md) · [All 40 problems](../README.md#what-happened)
