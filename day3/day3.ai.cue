@experiment(functions)

package day3

// Un carré a pour sommets A, B, C, D, avec B = A + (dr, dc).
// En tournant de 90° : C = B + (dc, -dr) et D = A + (dc, -dr).
// Sur les 4 côtés, un seul vérifie dr >= 0 et dc > 0 : chaque carré
// est donc compté une seule fois.
// On énumère les paires (A, B) de '#' et on vérifie seulement C et D.

_aiN: len(_grid)

// Coordonnées de tous les '#'.
_aiPts: [for r, row in _grid for c, ch in row if ch == "#" {[r, c]}]

// Inclinaison dr de chaque carré trouvé (énuméré une seule fois).
_aiSquares: [
	for a in _aiPts
	for b in _aiPts
	let dr = b[0] - a[0]
	let dc = b[1] - a[1]
	if dr >= 0 if dc > 0
	if b[0]+dc < _aiN if a[1]-dr >= 0
	if _grid[b[0]+dc][b[1]-dr] == "#"
	if _grid[a[0]+dc][a[1]-dr] == "#" {dr},
]

// Compte les carrés dont l'inclinaison dr ne dépasse pas drMax.
// drMax = 0 : carrés droits seulement.
_aiCount: func(drMax: int) -> int: {
	len([for dr in _aiSquares if dr <= drMax {0}])
}

// Carrés droits.
resultAI: _aiCount(0)

// Tous les carrés, inclinés compris.
resultAI2: _aiCount(_aiN)
