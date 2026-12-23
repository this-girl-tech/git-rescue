# I committed to main instead of a new branch

You meant to start a feature branch, but the commit landed on `main`.

[See every step with terminal pictures](../../guide/i-committed-to-main-by-mistake.md)

## Look first

```bash
git log --oneline --all --graph
```

## Fix it

```bash
git branch feature/login
git reset --keep HEAD~1
git switch feature/login
```

## Why it works

A branch is only a label on a commit. First you put a new label on your work, so it is safe. Then you move `main` back by one commit.

## Be careful

`HEAD~1` means one commit back. If you made three commits, use `HEAD~3`. This is for commits you have not pushed yet.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 3
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
