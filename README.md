# Advent of Code 2026 — CUE

Solutions for [Advent of Code 2026](https://adventofcode.com/2026) written in [CUE](https://cuelang.org/).

## Prerequisites

- [mise](https://mise.jdx.dev/) (pins CUE `v0.18.0` via `mise.toml`), or CUE `>= v0.18.0` installed directly.

```sh
mise install
```

## Structure

```text
.
├── aoc_tool.cue     # Scaffolding command (`cue cmd new`)
├── cue.mod/         # CUE module definition
├── lib/             # Shared CUE helpers (#Lines, #Ints, #Abs, ...)
└── day01/
    ├── day01.cue    # #Solve definition (part1 & part2)
    ├── example.txt  # Puzzle example input (committed)
    ├── input.txt    # Personal puzzle input (gitignored)
    ├── test.cue     # Example assertions verified by `cue vet`
    └── solve_tool.cue
```

## Usage

### Create a new day

```sh
cue cmd new -t day=02
```

### Validate example tests

```sh
cue vet ./...
```

### Run a day's solution

Place your personal input in `dayXX/input.txt` (ignored by git), then run:

```sh
cue cmd solve ./day01
```

Or run against the example input:

```sh
cue cmd solve -t file=day01/example.txt ./day01
```

### Format

```sh
cue fmt ./...
```
