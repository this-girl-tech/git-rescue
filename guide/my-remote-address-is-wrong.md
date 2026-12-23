# My remote address is wrong

The repo was renamed, or there is a typo. Git says it can't find the repository.

![Terminal: My remote address is wrong](images/my-remote-address-is-wrong-before.png)

## Look first

```bash
git remote -v
```

## Fix it

### 1. Set the right address

Copy it from the green Code button on GitHub.

```bash
git remote set-url origin https://github.com/sarah/shop.git
```

### 2. Check it

```bash
git remote -v
```

### 3. Test it without changing anything

If it lists a branch, the connection works.

```bash
git ls-remote --heads origin
```

Here is the whole fix in a terminal:

![Terminal: fixing "My remote address is wrong"](images/my-remote-address-is-wrong-fix.png)

## Why it works

`origin` is a nickname for a web address, saved in your project's settings. Changing it doesn't touch your commits or branches.

## Be careful

**The address is right, but it still isn't found?** GitHub says "not found" for private repos you can't open. Check that you are signed in to the right account.

---

[Previous: Someone force pushed](someone-force-pushed.md) · [All 40 problems](../README.md#what-happened) · [Next: Git says there is no upstream branch](git-says-there-is-no-upstream-branch.md)
