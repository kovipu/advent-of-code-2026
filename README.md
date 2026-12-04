<img src="assets/icon.svg" width="64" height="64" alt="">

# advent-of-code-2026

Advent of Code 2026 in Haskell. Built on my [2025 template](https://github.com/kovipu/advent-of-code-2025) (itself from [samcoy3/advent-of-code-template](https://github.com/samcoy3/advent-of-code-template)), moved from stack to plain **cabal**.

## Toolchain

Homebrew GHC 9.12.2 + cabal 3.16 + `haskell-language-server` (HLS reads `hie.yaml`, cabal cradle). `ghcid` comes from `cabal install ghcid`.

## Daily loop

```sh
echo '<session cookie>' > .aoc-session   # once; gitignored (or export AOC_SESSION)
make fetch                 # today's input -> input/DayXX.txt (DAY=n for another day)
pbpaste > input/Day01.example.txt
make watch-example DAY=1   # recompile + rerun against the example on every save
make watch DAY=1           # same, against the real input
make run DAY=1             # one-off run (make time DAY=1 for timings)
make all                   # every day + summary
```

`DAY` defaults to today's date in AoC's timezone (US Eastern), so on puzzle days `make fetch && make watch` needs no arguments.

Under the hood, all targets call `cabal run aoc -- [-d DAY] [-i FILE] [-t|-v] [--all-days]`.

## Layout

- `src/Days/DayXX.hs`: one module per day (12 days), each with `inputParser`, `partA` and `partB`
- `src/Program/`: runner (timing, error catching, colours)
- `src/Util/`: shared helpers carried over from previous years (listed below)
- `scripts/DayTemplate.hs`: the stub the day files were generated from
- `scripts/fetch.sh`: input downloader (set `AOC_USER_AGENT` to identify yourself to AoC)

## Helpers

| Module | What's in it |
| --- | --- |
| `Util.Util` (imported as `U`) | `freq` (count occurrences into a `Map`), `combinations` (all k-element groups of a list), `chunksOf`, `chunksByPredicate`, `mapFromNestedLists`, `mapBoundingBox`, `(!!?)` (safe index), `traceShowIdWithContext` |
| `Util.Lib` | `enumerate`, `getNeighbors` (8-directional, list grid), `replace1D`, `replace2D` |
| `Util.Parsers` | `coordinateParser` (grid text to `Map (x, y) a`), `around` |
| `Util.Pair` | `Pair`, a two-element applicative, with `(<+>)` |

## Conventions

- Attoparsec is imported with `take`/`takeWhile` hidden, since they clash with the Prelude; use `P.take` / `P.takeWhile`.
- Warnings on: missing signatures and incomplete patterns. HLS shows them inline.
