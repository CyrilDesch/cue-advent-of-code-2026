@extern(embed)

package day01

_exampleInput: string @embed(file="example.txt", type=text)

// Validated automatically by `cue vet ./...`
example: #Solve & {
	input: _exampleInput
	part1: 1
	part2: 0
}
