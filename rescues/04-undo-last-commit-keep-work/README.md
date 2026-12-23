# I want to undo my last commit but keep my work

You committed too early. The code is fine, but it is not ready to be a commit.

[See every step with terminal pictures](../../guide/i-committed-too-early.md)

## Look first

```bash
git log --oneline
```

## Fix it

```bash
git reset --soft HEAD~1
```

## Why it works

`--soft` removes the commit but leaves every change staged, as if you had not pressed enter on `git commit`.

## Be careful

Check the word carefully. `--soft` keeps your work. `--hard` deletes it from your files.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 4
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
