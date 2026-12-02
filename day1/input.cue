@extern(embed)
package day1

import (
	"strconv"
	"strings"
)

_raw: _ @embed(file=input.txt, type=text)

_input: [
	for l in strings.Split(strings.TrimSpace(_raw), "\n") {
		strconv.Atoi(strings.TrimSpace(l))
	},
]