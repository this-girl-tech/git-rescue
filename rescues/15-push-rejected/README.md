# Git rejected my push

You see `! [rejected] main -> main (fetch first)`. Someone pushed before you did.

[See every step with terminal pictures](../../guide/my-push-was-rejected.md)

## Look first

```bash
git fetch
git log --oneline --all --graph
```

## Fix it

```bash
git pull --rebase
git push
```

## Why it works

`git pull --rebase` downloads their commits and puts yours on top. Then your push fits.

## Be careful

Do not reach for `git push --force`. It can delete the other person's work. If the rebase hits a conflict and you want out, run `git rebase --abort`.

## Practise it

From the main `git-rescue` folder:

```bash
./practice 15
```

This makes the mess in a throwaway folder. Fix it, then run `./practice check`.

[Back to all rescues](../../README.md)
