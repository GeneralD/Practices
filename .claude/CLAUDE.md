# Project Context: Practices

> **Migrated from Bitbucket.** The full commit history was preserved as a single
> snapshot (one `initial commit`). Treat this as an archived collection, not an
> actively developed project.

## What this is

A small personal practice/learning repo of competitive-programming solutions and
language experiments. It is **not** a library or an application — just a scratch
collection of self-contained scripts written to solve judge problems and to play
with language features. Present it honestly as such.

Primary language is **Ruby**, with two ports of the Tower of Hanoi solver to
**JavaScript** (`hanoi.js`) and **Common Lisp** (`hanoi.lisp`).

## Contents

- `aoj/` — solutions for [Aizu Online Judge](https://onlinejudge.u-aizu.ac.jp/):
  - `ITP1_1_B.rb` — cube of an integer.
  - `vol2000.rb` — grid point-movement simulation.
- `paiza/` — [paiza](https://paiza.jp/) problems and experiments:
  - `D005.rb` — `Integer#repeat` via `Enumerator` (lazy arithmetic sequence).
  - `D009.rb` — difference of two integers.
  - `Hanoi.rb` / `Hanoi2.rb` — recursive Tower of Hanoi (depend on `starter.rb`).
  - `hanoi.js` / `hanoi.lisp` — Hanoi ported to other languages.
  - `integer.rb` — `Integer#!` factorial monkey-patch.
  - `Mod7.rb` — count of integer triples whose sum is divisible by 7.
  - `my_script.rb` — a script that re-invokes itself with `system`.
  - `POH6plus.rb` — palindrome-from-reversible-pairs string puzzle.
  - `recursion.rb` — recursive factorial printing each step.
  - `starter.rb` — shared helpers (`Range#each` descending, `String#to_ia`, `gets_ia`).

## How to run

Each script reads stdin and writes stdout, matching its source judge.

```sh
echo 3 | ruby aoj/ITP1_1_B.rb
echo 3 | ruby paiza/Hanoi.rb     # Hanoi.rb / Hanoi2.rb require starter.rb (relative path)
node paiza/hanoi.js              # original assumed a Rhino-style print(); adapt if needed
sbcl --script paiza/hanoi.lisp 3
```

## Working notes

- There is no test suite, build system, or dependency manifest — nothing to install.
- `Practices.iml` and the `.idea/` directory are leftover RubyMine/IntelliJ project
  files; they are not part of the practice content.
- Style here is intentionally terse, golf-y judge code (heavy monkey-patching,
  one-liners). Don't refactor it toward production conventions — its value is as a
  historical snapshot of practice work.
