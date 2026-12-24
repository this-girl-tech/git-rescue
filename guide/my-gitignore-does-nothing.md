# My .gitignore does nothing

The rule is there, but Git keeps showing the file.

![Terminal: My .gitignore does nothing](images/my-gitignore-does-nothing-before.png)

## Look first

```bash
git status --short
```

## Fix it

### 1. Check if Git already tracks it

If the name is printed, that is the problem.

```bash
git ls-files debug.log
```

### 2. Stop tracking it

`--cached` removes it from Git and leaves it in your folder.

```bash
git rm --cached debug.log
git commit -m "Stop tracking debug.log"
```

### 3. Check it

The file changed again, and Git doesn't mention it.

```bash
git status
```

Here is the whole fix in a terminal:

![Terminal: fixing "My .gitignore does nothing"](images/my-gitignore-does-nothing-fix.png)

## Why it works

Ignore rules only work on files Git doesn't know yet. This one was committed before the rule existed, so Git kept following it.

## Be careful

**Tell your team.** When they pull this commit, Git deletes the file from their folders. That is fine for a log, but not for a settings file they need.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 11
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I need an old version of one file](i-need-an-old-version-of-one-file.md) · [All 40 problems](../README.md#what-happened) · [Next: I deleted a file many commits ago](i-deleted-a-file-many-commits-ago.md)
