# I deleted a branch I still needed

You ran `git branch -D` and the branch had work that was never merged.

[See every step with terminal pictures](../../guide/i-deleted-a-branch-i-still-needed.md)

## Look first

```bash
git reflog
```

## Fix it

```bash
git branch feature/search <commit-id>
```

## Why it works

Deleting a branch removes the label, not the commits. Find the ID of its last commit in the reflog and put the label back.

## Be careful

Do it soon. Git cleans up commits that no branch points to, by default after about 30 days at the earliest. The reflog only exists on the computer where you did the work.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 10
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
