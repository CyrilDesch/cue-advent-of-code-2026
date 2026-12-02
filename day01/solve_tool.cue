package day01

import (
	"encoding/yaml"
	"tool/cli"
	"tool/file"
)

command: solve: {
	_file: string | *"day01/input.txt" @tag(file)
	read: file.Read & {
		filename: _file
		contents: string
	}
	_res: #Solve & {
		input: read.contents
	}
	print: cli.Print & {
		text: yaml.Marshal({
			part1: _res.part1
			part2: _res.part2
		})
	}
}
