# Which commit caused this bug?

Shipping is negative. It worked seven commits ago, and you don't know which one broke it.

## Fix it

### 1. Give Git one good commit and one bad one

Git opens a commit in the middle. Test your app, then answer good or bad. Repeat.

```bash
git bisect start
git bisect bad
git bisect good 20aac43
git bisect good
git bisect bad
```

### 2. After the last answer, Git names it

```bash
git bisect good
```

### 3. Go back to normal

```bash
git bisect reset
```

Here is the whole fix in a terminal:

![Terminal: fixing "Which commit caused this bug?"](images/which-commit-caused-this-bug-fix.png)

## Why it works

Every answer rules out half of the commits. With seven, you test three times. With a thousand, you test about ten.

## Be careful

**Have a test for it? Let Git do the work.** After step 1, run `git bisect run npm test`. It tests each commit for you and stops at the bad one.

---

[Previous: I staged a file, then lost it](i-staged-a-file-then-lost-it.md) · [All 40 problems](../README.md#what-happened) · [Next: Who changed this line, and why?](who-changed-this-line-and-why.md)
