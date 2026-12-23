# I forgot to add a file to my commit

You committed the page but left out its CSS file.

[See every step with terminal pictures](../../guide/i-left-a-file-out-of-my-commit.md)

## Look first

```bash
git status
```

## Fix it

```bash
git add style.css
git commit --amend --no-edit
```

## Why it works

You stage the missing file, then `--amend` rebuilds the last commit with it inside. `--no-edit` keeps the same message.

## Be careful

Same rule as any amend: only do it before you push to a shared branch. After that, make a normal new commit.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 2
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
