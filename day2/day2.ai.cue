package day2

import (
	"list"
	"strings"
)

_aiRank: {o: 1, y: 2, g: 3, b: 4, v: 5, r: 6}

_aiSteps: [for c in strings.Split(_input, "") {_aiRank[c]}]

_aiLast: len(_aiSteps) - 1

// A new cycle starts each time a step does not go forward from the previous one.
// Index i of the slice (starting at 1) points to the previous step in _aiSteps.
_aiWraps: [
	for i, cur in list.Slice(_aiSteps, 1, len(_aiSteps))
	if cur <= _aiSteps[i] {cur},
]

resultAI: 6*len(_aiWraps) + _aiSteps[_aiLast]

// Part 2: every step has to be taken as a full cycle (6 steps), except the
// final cycle which stops at the lowest rank. No wrap counting is needed:
// closed form in O(n) with a single min.
resultAI2: 6*_aiLast + list.Min(_aiSteps)
