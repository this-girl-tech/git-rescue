# My file is too big to push

GitHub blocks files over 100 MiB (about 105 MB). The push fails even after you delete the file, because the commit still has it.

![Terminal: My file is too big to push](images/my-file-is-too-big-to-push-before.png)

## Look first

```bash
du -h demo.mp4
git show --stat --oneline HEAD
```

## Fix it

### 1. Take it out of Git, keep it on your computer

```bash
git rm --cached demo.mp4
echo "demo.mp4" >> .gitignore
git add .gitignore
```

### 2. Build the commit again without it

This works when the file is in your last commit. Check it, then push.

```bash
git commit --amend --no-edit
git show --stat --oneline HEAD
```

Here is the whole fix in a terminal:

![Terminal: fixing "My file is too big to push"](images/my-file-is-too-big-to-push-fix.png)

## Why it works

A push sends every new commit, with everything inside. Deleting the file in a new commit doesn't help. The commit that added it has to change.

## Be careful

**Is it a few commits back?** If none of them are pushed, run `git reset --soft origin/main`, unstage the big file and commit again. If the file has to be in the repo, use Git LFS.

---

[Previous: I renamed a file and its history is gone](i-renamed-a-file-and-its-history-is-gone.md) · [All 40 problems](../README.md#what-happened) · [Next: I deleted a branch I still needed](i-deleted-a-branch-i-still-needed.md)
