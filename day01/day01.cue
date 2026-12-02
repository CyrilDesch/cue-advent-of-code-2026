package day01

import (
	"github.com/cyrildesch/advent-of-code-2026/lib"
)

#Solve: {
	input:  string
	_lines: (lib.#Lines & {in: input}).out

	part1: int | string | *len(_lines)
	part2: int | string | *0
}
