# I pushed a bad commit

Shipping now costs 500, and everyone can see it.

![Terminal: I pushed a bad commit](images/i-pushed-a-bad-commit-before.png)

## Look first

```bash
git log --oneline --decorate
```

## Fix it

### 1. Make a commit that does the opposite

For an older commit, use its ID instead of `HEAD`.

```bash
git revert --no-edit HEAD
```

### 2. Send it

```bash
git push
```

### 3. Check it

The price is back to 5.

```bash
git log --oneline
```

Here is the whole fix in a terminal:

![Terminal: fixing "I pushed a bad commit"](images/i-pushed-a-bad-commit-fix.png)

## Why it works

Revert reads what the commit changed and does the reverse in a new commit. Nothing is removed from history, so nobody else has to fix their copy.

## Be careful

**Don't reset a shared branch.** Your next push would be rejected, and forcing it breaks the history for everyone who already pulled.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 8
```

This breaks a throwaway repo in a similar way. Fix it, then run `./practice check`.

---

[Previous: My push was rejected](my-push-was-rejected.md) · [All 40 problems](../README.md#what-happened) · [Next: I pushed a password or key](i-pushed-a-password-or-key.md)
