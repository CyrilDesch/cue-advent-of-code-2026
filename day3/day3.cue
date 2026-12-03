@experiment(functions)

package day3

import "list"

_conv: {".": 0, "#": 1}

_nGrid: [
    for l in list.Range(0, len(_grid), 1) {
        [
            for c in list.Range(0, len(_grid), 1) {
                _conv[_grid[l][c]]
            }
        ]
    }
]

_k1: func(g: [...[...int]], k: int) -> int: {
    len([
        for l in list.Range(0, len(g)-k, 1)
        for c in list.Range(0, len(g)-k, 1)
        for t in list.Range(0, k, 1)
        if g[l][c+t] == 1
        if g[l+t][c+k] == 1
        if g[l+k][c+k-t] == 1
        if g[l+k-t][c] == 1 {0}
    ])
}

resultat: list.Sum(
    [
        for i in list.Range(1, len(_nGrid), 1) {
            _k1(_nGrid, i)
        }
    ]
)

