# I committed to the wrong branch

The fix belongs on `bugfix`, but you were on `main`.

[See every step with terminal pictures](../../guide/i-committed-to-the-wrong-branch.md)

## Look first

```bash
git log --oneline --all --graph
```

## Fix it

```bash
git switch bugfix
git cherry-pick main
git switch main
git reset --keep HEAD~1
```

## Why it works

`cherry-pick` copies a commit onto the branch you are on. Once the copy is safe, you remove the original from `main`.

## Be careful

This moves the newest commit on `main`. Only remove it from `main` if you have not pushed it. If you have, use `git revert` there instead.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 12
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
