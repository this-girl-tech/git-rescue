# Someone force pushed

You fetch, and Git says the branch was rewritten. The history on GitHub no longer matches yours.

![Terminal: Someone force pushed](images/someone-force-pushed-before.png)

## Look first

```bash
git fetch
```

## Fix it

### 1. Save what you have now

This branch still has the old history, so nothing can be lost.

```bash
git branch backup
```

### 2. Find your own commits

These are on your side but not on GitHub.

```bash
git log --oneline origin/main..main
```

### 3. Match GitHub, then put your commit back

```bash
git reset --hard origin/main
git cherry-pick 457ea80
```

Here is the whole fix in a terminal:

![Terminal: fixing "Someone force pushed"](images/someone-force-pushed-fix.png)

## Why it works

The reset makes your branch the same as the one on GitHub. Then you copy over only the commits that are really yours. Merging instead would bring back what they removed.

## Be careful

**Did they delete something by mistake?** It is in your `backup` branch. You may be the only person who still has it, so tell the team before anyone cleans up.

---

[Previous: I pushed a password or key](i-pushed-a-password-or-key.md) · [All 40 problems](../README.md#what-happened) · [Next: My remote address is wrong](my-remote-address-is-wrong.md)
