package day1

import "list"

_aiGroups: {
	for i, v in _input {
		"\(v)": {
			value: v
			idx: "\(i)": null
		}
	}
}

_aiCounts: [
	for _, g in _aiGroups {
		value: g.value
		count: len(g.idx)
	},
]

_aiRanked: list.Sort(_aiCounts, {
	x: {}
	y: {}
	less: x.count > y.count || (x.count == y.count && x.value > y.value)
})

_aiTop: list.Slice(_aiRanked, 0, 3)

resultAI: list.Product([for t in _aiTop {t.value}])
