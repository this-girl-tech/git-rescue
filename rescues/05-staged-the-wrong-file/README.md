# I ran git add . and staged my .env file

Your secrets are staged, but not committed yet. You caught it in time.

[See every step with terminal pictures](../../guide/i-ran-git-add-and-staged-my-env-file.md)

## Look first

```bash
git status
```

## Fix it

```bash
git restore --staged .env
echo ".env" >> .gitignore
```

## Why it works

`git restore --staged` takes a file out of the next commit. The file on your computer does not change. Adding it to `.gitignore` stops it happening again.

## Be careful

Do not forget `--staged`. Without it, `git restore` throws away your unstaged edits to a file.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 5
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
