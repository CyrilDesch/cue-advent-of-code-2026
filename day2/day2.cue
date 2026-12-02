package day2

import "strings"
import "list"

_seq: {o: 1, y: 2, g: 3, b: 4, v: 5, r: 6}, 

_splittedInput: strings.Split(_input, "")

_program: [for state in _splittedInput {_seq[state]}]

_countR: [
    for i, v in _program 
        if i < (len(_program) - 1) 
            if v >= _program[i+1] {1}
]

result: 6 * len(_countR) + _program[len(_program) - 1]

_min: list.Min(_program)

result2: 6 * (len(_program) - 1) + _min

