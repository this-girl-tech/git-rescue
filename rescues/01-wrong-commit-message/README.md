# I typed the wrong commit message

You committed, then noticed the typo.

[See every step with terminal pictures](../../guide/i-typed-the-wrong-commit-message.md)

## Look first

```bash
git log --oneline
```

## Fix it

```bash
git commit --amend -m "Add login page"
```

## Why it works

`--amend` replaces your last commit with a new one. Your files stay the same. Only the message changes.

## Be careful

Do this before you push. If the commit is already pushed and other people use the branch, leave the message alone, because amending rewrites history.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 1
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
