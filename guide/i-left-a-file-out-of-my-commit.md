# I left a file out of my commit

You committed the login page, but its styles are still sitting in your folder.

![Terminal: I left a file out of my commit](images/i-left-a-file-out-of-my-commit-before.png)

## Look first

```bash
git status --short
```

## Fix it

### 1. Add the file to the same commit

`--no-edit` keeps your message as it is.

```bash
git add style.css
git commit --amend --no-edit
```

### 2. Check what is in the commit now

Both files are there.

```bash
git show --stat --oneline HEAD
```

Here is the whole fix in a terminal:

![Terminal: fixing "I left a file out of my commit"](images/i-left-a-file-out-of-my-commit-fix.png)

## Why it works

Amend builds the last commit again from whatever is staged. You staged one more file, so the new version has it too. The same trick removes a file: unstage it, then amend.

## Be careful

**Run `git status` before you amend.** Everything that is staged goes in, including things you forgot were there.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 2
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: I typed the wrong commit message](i-typed-the-wrong-commit-message.md) · [All 40 problems](../README.md#what-happened) · [Next: My commit has the wrong name or email](my-commit-has-the-wrong-name-or-email.md)
