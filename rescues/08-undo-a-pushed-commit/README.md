# I pushed a bad commit

The bug is already on the shared branch, and other people may have pulled it.

[See every step with terminal pictures](../../guide/i-pushed-a-bad-commit.md)

## Look first

```bash
git log --oneline
```

## Fix it

```bash
git revert --no-edit HEAD
git push
```

## Why it works

`git revert` adds a new commit that does the opposite of the bad one. History stays intact, so nobody else's copy breaks.

## Be careful

Do not use reset and a force push on a shared branch. And if you pushed a password or key, reverting does not hide it. Cancel that key and create a new one.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 8
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
