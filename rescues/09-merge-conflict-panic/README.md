# I started a merge and now there are conflicts everywhere

You are not ready to deal with this. You want to go back to before the merge.

[See every step with terminal pictures](../../guide/i-want-to-cancel-a-merge.md)

## Look first

```bash
git status
```

## Fix it

```bash
git merge --abort
```

## Why it works

While a merge is unfinished, Git remembers the state before it. `--abort` takes you back there.

## Be careful

Commit or stash your own changes before you merge. If you had uncommitted changes when you started, abort may not be able to restore them.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 9
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
