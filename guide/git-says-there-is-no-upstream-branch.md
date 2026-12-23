# Git says there is no upstream branch

You made a new branch, and your first push fails.

![Terminal: Git says there is no upstream branch](images/git-says-there-is-no-upstream-branch-before.png)

## Fix it

### 1. Push once with `-u`

It is short for `--set-upstream`.

```bash
git push -u origin feature/search
```

### 2. After that, a plain push works

```bash
git push
```

### 3. Never see this again

This needs Git 2.37 or newer.

```bash
git config --global push.autoSetupRemote true
```

Here is the whole fix in a terminal:

![Terminal: fixing "Git says there is no upstream branch"](images/git-says-there-is-no-upstream-branch-fix.png)

## Why it works

Your branch only exists on your computer. Git won't guess where it should go on GitHub. `-u` creates it there and remembers the link between the two.

## Be careful

**Check the branch name before the first push.** It is much easier to fix a typo now than after your team has seen it.

---

[Previous: My remote address is wrong](my-remote-address-is-wrong.md) · [All 40 problems](../README.md#what-happened) · [Next: Permission denied (publickey)](permission-denied-publickey.md)
