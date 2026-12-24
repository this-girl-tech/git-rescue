# I added a file to .gitignore but Git still tracks it

The file was committed before you ignored it.

[See every step with terminal pictures](../../guide/my-gitignore-does-nothing.md)

## Look first

```bash
git ls-files .env
```

## Fix it

```bash
git rm --cached .env
git commit -m "Stop tracking .env"
```

## Why it works

`.gitignore` only affects files Git is not tracking yet. `git rm --cached` stops tracking the file and leaves it on your computer.

## Be careful

Old commits still contain the file. If it held a real key and you pushed it, cancel that key and create a new one.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 11
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
