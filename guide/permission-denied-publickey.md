# Permission denied (publickey)

GitHub doesn't recognise your computer. Your code is fine.

![Terminal: Permission denied (publickey)](images/permission-denied-publickey-before.png)

## Look first

```bash
ssh -T git@github.com
```

## Fix it

### 1. Do you already have a key?

Look for a file that ends in `.pub`. If there is one, skip to step 3.

```bash
ls ~/.ssh
```

### 2. Make one

If it asks to overwrite an existing key, say no.

```bash
ssh-keygen -t ed25519 -C "you@example.com"
ssh-add ~/.ssh/id_ed25519
```

### 3. Give GitHub the public half

Copy what this prints. On GitHub, open Settings, then SSH and GPG keys, then New SSH key.

```bash
cat ~/.ssh/id_ed25519.pub
```

### 4. Test it

Run the first command again. GitHub should greet you by your username.

```bash
ssh -T git@github.com
```

Here is the whole fix in a terminal:

![Terminal: fixing "Permission denied (publickey)"](images/permission-denied-publickey-fix.png)

## Why it works

A key has two halves. GitHub keeps the public one, and yours stays on your computer. When they match, GitHub knows it is you.

## Be careful

**Only ever share the `.pub` file.** The one without `.pub` is private, and works like a password.

---

[Previous: Git says there is no upstream branch](git-says-there-is-no-upstream-branch.md) · [All 40 problems](../README.md#what-happened) · [Next: I ran git reset --hard and lost a commit](i-ran-git-reset-hard-and-lost-a-commit.md)
