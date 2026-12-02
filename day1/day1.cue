package day1

import (
	"list"
	"strconv"
)

_ids: _input

_groupby: {
    for i, v in _ids {
        "\(v)": "\(i)": null
    }
}

_count: [
    for k, v in _groupby {
        id: (k)
        count: len (v)
    }
]

// _sort: list.Sort(_count, {x: {}, y: {}, less: x.count > y.count})
_sort: list.Sort(_count, {x: {}, y: {}, less: x.count < y.count})

result: list.Product(
    [
        for a in list.Slice(_sort, 0, 3) {
            strconv.Atoi(a.id)
        }
    ]
)