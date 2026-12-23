# I pushed a password or key

Treat it as stolen. Bots scan public repos all the time, and they are fast.

## Fix it

### 1. Cancel the key first

Go to the service it belongs to, revoke the key and make a new one. This is the step that protects you. Everything after it is tidying up.

### 2. Take the file out of the project

```bash
git rm --cached .env
echo ".env" >> .gitignore
git add .gitignore
git commit -m "Stop tracking .env"
git push
```

### 3. Know that it is still in the history

Anyone can open the old commit.

```bash
git log --oneline -- .env
git show 8b3f498:.env
```

Here is the whole fix in a terminal:

![Terminal: fixing "I pushed a password or key"](images/i-pushed-a-password-or-key-fix.png)

## Why it works

A new commit doesn't change the old ones. To erase the file from every commit you need a separate tool, `git filter-repo`, and then a force push that your whole team knows about.

## Be careful

**Is the key cancelled? Then rewriting history is optional.** A dead key in an old commit can't hurt you. Someone may already have a copy, so erasing it never replaces step 1.

---

[Previous: I pushed a bad commit](i-pushed-a-bad-commit.md) · [All 40 problems](../README.md#what-happened) · [Next: Someone force pushed](someone-force-pushed.md)
