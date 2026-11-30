"""Finite checks for the field guide. Run with Python 3, without -O."""

from itertools import combinations, product


def check_signs():
    scopes = list(combinations(range(8), 3))[:18]
    masks = [int(digit) for digit in "012301245323276577"]
    assert len(scopes) == len(masks)
    for assignment in product((0, 1), repeat=8):
        observed = [sum(assignment[v] << i for i, v in enumerate(scope))
                    for scope in scopes]
        assert any(a == b for a, b in zip(observed, masks))
    print("18 distinct scopes: 0 surviving assignments out of 256")


def check_cycle():
    for rows in (4, 6, 8, 10):
        isolated = set()
        for x in product((0, 1), repeat=rows):
            for z in (0, 1):
                failures = []
                for i, left in enumerate(x):
                    right = x[(i + 1) % rows]
                    if (left ^ right ^ z) != (i == rows - 1):
                        failures.append((i, left, right, z))
                assert failures
                if len(failures) == 1:
                    isolated.add(failures[0])
        assert len(isolated) == 4 * rows
        print(f"{rows}-row cycle: each of its {4 * rows} clauses can be the only false clause")


def check_circuit():
    size = 13
    lines = [{(line + delta) % size for delta in (0, 1, 3, 9)}
             for line in range(size)]
    through = [{i for i, line in enumerate(lines) if p in line} for p in range(size)]
    gates = []

    def gate(op, a, b):
        gates.append((op, a, b))
        return 2 * size + len(gates) - 1

    def disjoin(wires):
        current, *others = wires
        for wire in others:
            current = gate("or", current, wire)
        return current

    neighborhoods = [disjoin([size + i for i in sorted(group)]) for group in through]
    rest = disjoin([gate("and", p, neighborhoods[p]) for p in range(size - 1)])
    left = gate("or", rest, size - 1)
    right = gate("or", rest, neighborhoods[-1])

    def accepts(points, active_lines):
        wires = [i in points for i in range(size)] + [i in active_lines for i in range(size)]
        for op, a, b in gates:
            wires.append((wires[a] and wires[b]) if op == "and" else (wires[a] or wires[b]))
        return wires[left] and wires[right]

    assert len(gates) == 64 and left != right
    positives = [(p, line) for p in range(size) for line in through[p]]
    assert len(positives) == 52
    assert all(accepts({p}, {line}) for p, line in positives)
    maximal = required = 0
    for mask in range(1 << size):
        points = {i for i in range(size) if mask & (1 << i)}
        missing = {i for i, line in enumerate(lines) if points.isdisjoint(line)}
        if any(through[p].isdisjoint(missing) for p in range(size) if p not in points):
            continue
        maximal += 1
        required += any(points <= line for line in lines) or any(missing <= group for group in through)
        assert not accepts(points, missing)
    assert (required, maximal) == (236, 704)
    print("64 gates: 52 positives pass, 704 maximal negatives rejected, 236 required negatives")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O to enable the assertions.")
    check_signs()
    check_cycle()
    check_circuit()
