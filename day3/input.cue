@extern(embed)
package day3

import "strings"

_raw: _ @embed(file=input.txt, type=text)

_input: strings.TrimSpace(_raw)

_lines: strings.Split(_input, "\n")

_grid: [for line in _lines {strings.Split(line, "")}]
