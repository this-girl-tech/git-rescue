# I deleted a file by accident

The file is gone from your folder, but it was in your last commit.

[See every step with terminal pictures](../../guide/i-deleted-a-file-by-accident.md)

## Look first

```bash
git status
```

## Fix it

```bash
git restore notes.txt
```

## Why it works

Git still has the last committed copy. `git restore` writes it back into your folder.

## Be careful

You get back the last committed version. Edits you never staged or committed cannot be recovered this way.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 6
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
