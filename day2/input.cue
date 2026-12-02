@extern(embed)
package day2

import "strings"

_raw: _ @embed(file=input.txt, type=text)

_input: strings.TrimSpace(_raw)
