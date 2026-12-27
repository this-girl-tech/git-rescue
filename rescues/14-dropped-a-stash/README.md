# I dropped a stash I still needed

You ran `git stash drop` too quickly.

[See every step with terminal pictures](../../guide/i-dropped-a-stash.md)

## Look first

```bash
git fsck --no-reflogs --unreachable
```

## Fix it

```bash
git show <commit-id>
git stash apply <commit-id>
```

## Why it works

A stash is stored as a commit. Dropping it removes the name, but the commit stays for a while. `git fsck` lists commits that nothing points to.

## Be careful

You may see several IDs. Use `git show` on each `unreachable commit` until you find yours. Its message usually starts with "WIP on" or "On". Do this soon, before Git cleans up.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 14
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
