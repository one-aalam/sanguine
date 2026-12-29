# How quick it is, and how to check

Every key should feel instant. This page says what we time, what we found, and how to run the same test on your own Mac.

## Run it yourself

With the app installed, paste this into Terminal. It takes a few seconds.

```sh
/Applications/Sanguine.app/Contents/MacOS/sanguine speed
```

From the source, this builds it first and runs it three times:

```sh
sh dev/speed.sh
```

It uses made-up apps and extensions. It opens no window, reads none of your files and never goes online.

## What is timed

The time from a key reaching Sanguine to the rows for it being worked out: answers such as sums and dates, the search through everything that can be found, and the order of the results.

It types `s`, `st`, `stu`, `stud`, `studio`, `vis stu`, `note`, `12*3`, `xyzzy` and nothing at all, 200 times each, first with 300 apps and then with 200 extensions of five commands each as well. Then it opens the emoji grid and searches it. The first ten rounds aren't counted, because the very first keys also warm things up.

*Half within* is the usual key. *99 in 100 within* is the one to judge by, since the slow keys are the ones people notice. *Slowest* is the single worst. Times are rounded up. A 120 Hz screen shows a new picture every 8.33 ms, so anything well below that can't be seen.

## What we found

Sanguine 0.4.0 with the work for 0.5, on an Apple M2 Pro with 16 GB and macOS 26.7, on battery, 29 December 2026. These are the highest numbers of three runs.

| | Half within | 99 in 100 within | Slowest |
|---|---|---|---|
| 300 apps, no extensions | 0.04 ms | 0.06 ms | 0.08 ms |
| 300 apps, 200 extensions | 0.10 ms | 0.13 ms | 0.15 ms |
| The emoji grid | 0.26 ms | 0.34 ms | 0.99 ms |

## What it doesn't tell you

- **It isn't the whole way to your eyes.** macOS passing on the key, drawing the panel and the screen's own delay come on top, and aren't timed.
- **It leaves out what has to be looked up.** Files, browser tabs, translations and an extension's own answers come from other programs and take as long as those take. The panel keeps working while they do.
- **It doesn't time the panel opening,** or Sanguine starting.
- **Your Mac is busier than a test.** Other programs, heat and Low Power Mode change the numbers. Run it a few times.
- **It says nothing about other launchers.** We haven't timed any, so we don't compare.

Found something slower? Open an issue with everything the command printed and which Mac it was.
