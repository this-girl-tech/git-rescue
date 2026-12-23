# I need to undo a finished merge

The merge went through, and now the new theme has broken the site.

![Terminal: I need to undo a finished merge](images/i-need-to-undo-a-finished-merge-before.png)

## Look first

```bash
git log --oneline --graph
```

## Fix it

### 1. Not pushed yet? Step back

`HEAD~1` is your branch just before the merge.

```bash
git reset --keep HEAD~1
git log --oneline
```

### 2. Already pushed? Undo it with a new commit

```bash
git revert -m 1 --no-edit HEAD
```

Here is the whole fix in a terminal:

![Terminal: fixing "I need to undo a finished merge"](images/i-need-to-undo-a-finished-merge-fix.png)

## Why it works

A merge commit has two parents: your branch and theirs. `-m 1` tells revert to keep the first one, which is your branch, and undo what the other one brought in.

## Be careful

**Merging the same branch again won't bring the work back.** Git thinks it is already merged. When the theme is fixed, revert the revert first, then merge the new commits.

---

[Previous: I want to cancel a merge](i-want-to-cancel-a-merge.md) · [All 40 problems](../README.md#what-happened) · [Next: My rebase went wrong](my-rebase-went-wrong.md)
