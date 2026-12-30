# I made too many messy little commits

Your history says "fix", "fix again", "pls work". You want one clean commit.

[See every step with terminal pictures](../../guide/i-made-too-many-small-commits.md)

## Look first

```bash
git log --oneline
```

## Fix it

```bash
git reset --soft HEAD~3
git commit -m "Add checkout"
```

## Why it works

`reset --soft` removes the last three commits but keeps all their changes staged. Then you commit everything once.

## Be careful

Count your commits first and change the `3` to match. Only do this before you push to a shared branch.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 17
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
