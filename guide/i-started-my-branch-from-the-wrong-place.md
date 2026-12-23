# I started my branch from the wrong place

You made `help-page` while on `feature/login`. Now your pull request has login code in it.

![Terminal: I started my branch from the wrong place](images/i-started-my-branch-from-the-wrong-place-before.png)

## Look first

```bash
git log --oneline --decorate
```

## Fix it

### 1. Move only your commits onto main

Read it as: put on `main`, what came after `feature/login`, from `help-page`.

```bash
git rebase --onto main feature/login help-page
```

### 2. Check it

Your two commits sit right on top of `main`.

```bash
git log --oneline --decorate
```

Here is the whole fix in a terminal:

![Terminal: fixing "I started my branch from the wrong place"](images/i-started-my-branch-from-the-wrong-place-fix.png)

## Why it works

Rebase copies your commits one at a time to a new starting point. The middle name tells Git where your own work begins, so everything before it is left behind.

## Be careful

**The commits get new IDs.** If you already pushed this branch, you need `git push --force-with-lease`. Check first that nobody else is working on it.

---

[Previous: My branch has the wrong name](my-branch-has-the-wrong-name.md) · [All 40 problems](../README.md#what-happened) · [Next: My branch is far behind main](my-branch-is-far-behind-main.md)
