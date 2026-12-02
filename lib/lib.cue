package lib

import (
	"strconv"
	"strings"
)

// #Lines splits a raw puzzle input into trimmed non-empty lines.
#Lines: {
	in:  string
	out: strings.Split(strings.TrimSpace(in), "\n")
}

// #Ints parses a list of numeric strings into integers.
#Ints: {
	in:  [...string]
	out: [for s in in {strconv.Atoi(strings.TrimSpace(s))}]
}

// #Abs returns the absolute value of an integer.
#Abs: {
	in: int
	out: {
		if in < 0 {-in}
		if in >= 0 {in}
	}
}
