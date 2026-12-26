# Git says I am in detached HEAD state

You checked out an old commit, then made a new commit there. No branch is holding it.

[See every step with terminal pictures](../../guide/im-stuck-in-detached-head.md)

## Look first

```bash
git status
```

## Fix it

```bash
git switch -c my-experiment
```

## Why it works

Detached HEAD means you are standing on a commit and not on a branch. Creating a branch right there gives your new commit a name, so it cannot get lost.

## Be careful

If you only looked around and changed nothing, just run `git switch main`.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 13
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
