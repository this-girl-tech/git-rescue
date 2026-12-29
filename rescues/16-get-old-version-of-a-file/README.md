# I need the old version of just one file

Everything else is fine. One file was better two commits ago.

[See every step with terminal pictures](../../guide/i-need-an-old-version-of-one-file.md)

## Look first

```bash
git log --oneline -- app.js
```

## Fix it

```bash
git restore --source=HEAD~2 app.js
git commit -am "Bring back old app.js"
```

## Why it works

`--source` tells Git which commit to copy the file from. Every other file stays as it is.

## Be careful

This replaces the current contents of the file, so commit any edits you want to keep first.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 16
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
