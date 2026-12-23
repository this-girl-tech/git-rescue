# My commit has the wrong name or email

You used a new laptop, and Git signed the commit with an email that isn't yours.

![Terminal: My commit has the wrong name or email](images/my-commit-has-the-wrong-name-or-email-before.png)

## Look first

```bash
git log -1 --format="%an <%ae>"
```

## Fix it

### 1. Tell Git who you are

This sets it for one project. Add `--global` to set it for every project.

```bash
git config user.name "Sarah"
git config user.email "sarah@example.com"
```

### 2. Sign the last commit again

`--reset-author` uses the name and email you just set.

```bash
git commit --amend --reset-author --no-edit
git log -1 --format="%an <%ae>"
```

Here is the whole fix in a terminal:

![Terminal: fixing "My commit has the wrong name or email"](images/my-commit-has-the-wrong-name-or-email-fix.png)

## Why it works

Every commit stores a name and an email as plain text. GitHub uses that email to link the commit to your profile, so a wrong email also means a missing square on your graph.

## Be careful

**More than one commit?** For the last three, run `git rebase HEAD~3 --exec "git commit --amend --reset-author --no-edit"`. Only do this before you push.

---

[Previous: I left a file out of my commit](i-left-a-file-out-of-my-commit.md) · [All 40 problems](../README.md#what-happened) · [Next: I committed too early](i-committed-too-early.md)
