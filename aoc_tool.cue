package aoc

import (
	"tool/cli"
	"tool/file"
)

// Scaffold a new day: `cue cmd new -t day=02`
command: new: {
	_day: string & =~"^[0-2][0-9]$" @tag(day)
	_pkg: "day\(_day)"
	_dir: _pkg

	mkdir: file.MkdirAll & {
		path: _dir
	}

	writeSolution: file.Create & {
		$after:   mkdir
		filename: "\(_dir)/\(_pkg).cue"
		contents: """
			package \(_pkg)

			import (
				"github.com/cyrildesch/advent-of-code-2026/lib"
			)

			#Solve: {
				input:  string
				_lines: (lib.#Lines & {in: input}).out

				part1: int | string | *0
				part2: int | string | *0
			}

			"""
	}

	writeTest: file.Create & {
		$after:   mkdir
		filename: "\(_dir)/test.cue"
		contents: """
			@extern(embed)

			package \(_pkg)

			_exampleInput: string @embed(file="example.txt", type=text)

			// Validated automatically by `cue vet ./...`
			example: #Solve & {
				input: _exampleInput
				part1: 0
				part2: 0
			}

			"""
	}

	writeTool: file.Create & {
		$after:   mkdir
		filename: "\(_dir)/solve_tool.cue"
		contents: """
			package \(_pkg)

			import (
				"encoding/yaml"
				"tool/cli"
				"tool/file"
			)

			command: solve: {
				_file: string | *"\(_dir)/input.txt" @tag(file)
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

			"""
	}

	writeExample: file.Create & {
		$after:   mkdir
		filename: "\(_dir)/example.txt"
		contents: "\n"
	}

	done: cli.Print & {
		$after: [writeSolution, writeTest, writeTool, writeExample]
		text:   "Scaffolded \(_dir)/"
	}
}
