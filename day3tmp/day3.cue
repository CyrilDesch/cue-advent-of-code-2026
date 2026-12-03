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
        if list.Sum([g[l][c], g[l][c+k], g[l+k][c], g[l+k][c+k]]) == 4 {0}
    ])
}

_k2: func(g: [...[...int]], k: int) -> int: {
    len([
        for l in list.Range(0, len(g)-k, 1)
        for c in list.Range(0, len(g)-k, 1)
        for t in list.Range(1, k, 1)
        if list.Sum([g[l][c+t], g[l+t][c+k], g[l+k][c+k-t], g[l+k-t][c]]) == 4 {0}
    ])
}

resultat: list.Sum(
    [
        for i in list.Range(1, len(_nGrid), 1) {
            _k1(_nGrid, i)
        }
    ]
)
resultat2: list.Sum([for i in list.Range(1, len(_nGrid), 1) {_k1(_nGrid, i) + _k2(_nGrid, i)}])
