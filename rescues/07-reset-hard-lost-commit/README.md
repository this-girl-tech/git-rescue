# I ran git reset --hard and lost a commit

The commit vanished from `git log`. It is almost certainly still there.

[See every step with terminal pictures](../../guide/i-ran-git-reset-hard-and-lost-a-commit.md)

## Look first

```bash
git reflog
```

## Fix it

```bash
git reset --hard HEAD@{1}
```

## Why it works

The reflog is a private diary of everywhere your branch has been. `HEAD@{1}` means "where I was one move ago". Going there brings the commit back.

## Be careful

Read the reflog first and check that `HEAD@{1}` is the right line. The number grows each time you move. This rescues committed work only. Also, `--hard` wipes uncommitted changes, so commit or stash those first.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 7
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
