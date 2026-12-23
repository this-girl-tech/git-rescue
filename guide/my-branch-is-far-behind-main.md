# My branch is far behind main

You have been on this branch for a while, and your team kept merging.

![Terminal: My branch is far behind main](images/my-branch-is-far-behind-main-before.png)

## Look first

```bash
git fetch
git log --oneline HEAD..origin/main
```

## Fix it

### 1. Bring main into your branch

You don't have to switch branches for this.

```bash
git merge origin/main
```

### 2. Check it

Nothing printed means nothing is missing.

```bash
git log --oneline HEAD..origin/main
```

Here is the whole fix in a terminal:

![Terminal: fixing "My branch is far behind main"](images/my-branch-is-far-behind-main-fix.png)

## Why it works

`git fetch` downloads the new commits without changing your files. The two dots mean "on the right side, but not on the left". The merge then adds them to your branch.

## Be careful

**Do it often.** Small merges give small conflicts. Some teams use `git rebase origin/main` here instead, which gives a straight history but rewrites your commits. Ask which one your team uses.

---

[Previous: I started my branch from the wrong place](i-started-my-branch-from-the-wrong-place.md) · [All 40 problems](../README.md#what-happened) · [Next: Old branches won't go away](old-branches-wont-go-away.md)
