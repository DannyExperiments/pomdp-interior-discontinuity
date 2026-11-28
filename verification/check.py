"""Exact checks of the eight-state model and a finite-memory controller."""
from collections import defaultdict, deque
from fractions import Fraction as Q


ACTIONS = ("wait", "test", "commit")
BASE = {
    "W0": (("W1",), ("F",), ("+",)),
    "W1": (("W0",), ("RG",), ("+",)),
    "WB": (("WB",), ("RB", "F"), ("-",)),
    "RG": (("W0",),) * 3,
    "RB": (("WB",),) * 3,
    "F": (("W0", "WB"),) * 3,
    "+": (("+",),) * 3,
    "-": (("-",),) * 3,
}


def transition(state, action, h):
    destinations = BASE[state][ACTIONS.index(action)]
    row = defaultdict(Q)
    row[state] = 1 - h
    for destination in destinations:
        row[destination] += h / len(destinations)
    assert sum(row.values()) == 1
    return {target: weight for target, weight in row.items() if weight}


def cone_checks():
    # W-cone generators correspond to the independent nonnegative slacks
    # x0-x1, x1, b-(x0+x1). The R-cone works the same way with rG, rB-rG.
    rays = [{"W0": 1, "WB": 1}, {"W0": 1, "W1": 1, "WB": 2}, {"WB": 1},
            {"RG": 1, "RB": 1}, {"RB": 1}, {"F": 1}]
    count = 0
    for ray in rays:
        for action in ACTIONS:
            for h in (Q(0), Q(1, 2)):
                image = defaultdict(Q)
                for state, mass in ray.items():
                    for target, p in transition(state, action, h).items():
                        image[target] += mass*p
                assert image["W0"] >= image["W1"]
                assert image["WB"] >= image["W0"] + image["W1"]
                assert image["RB"] >= image["RG"]
                assert image["-"] >= image["+"]
                count += 1
    return count


def next_memory(mode, count, observed, threshold):
    if mode == "wait":
        return "test", count
    if mode == "test" and observed == "R":
        return "return", count + 1
    if mode == "test" and observed == "F":
        return "reset", 0
    if observed == "W" and mode == "reset":
        return "wait", 0
    if observed == "W" and mode == "return":
        return ("commit" if count == threshold else "wait"), count
    return mode, count


def product_row(node, h, threshold):
    state, mode, count = node
    action = mode if mode in ACTIONS else "wait"
    row = {}
    for target, p in transition(state, action, h).items():
        if target in ("+", "-"):
            row[target] = p
        else:
            observed = target[0]
            memory = next_memory(mode, count, observed, threshold)
            row[(target, *memory)] = p
    return row


def solve_system(rows):
    """Gauss-Jordan elimination with rational coefficients."""
    n = len(rows)
    for col in range(n):
        pivot = next(i for i in range(col, n) if rows[i][col])
        rows[col], rows[pivot] = rows[pivot], rows[col]
        p = rows[col][col]
        rows[col] = [a/p for a in rows[col]]
        for i in range(n):
            if i != col and rows[i][col]:
                alpha = rows[i][col]
                rows[i] = [a-alpha*b for a,b in zip(rows[i], rows[col])]
    return [row[-1] for row in rows]


def absorption(h, threshold):
    # Construct the reachable physical-state/controller product without
    # using the regeneration formula. Solve the first-step equations.
    initial = [("W0", "wait", 0), ("WB", "wait", 0)]
    todo = deque(initial)
    kernel = {}
    while todo:
        node = todo.popleft()
        if node in kernel:
            continue
        row = product_row(node, h, threshold)
        kernel[node] = row
        todo.extend(target for target in row if isinstance(target, tuple))
    index = {node: i for i, node in enumerate(kernel)}
    equations = []
    for node, row in kernel.items():
        equation = [Q(0)] * (len(index) + 1)
        equation[index[node]] = Q(1)
        equation[-1] = row.get("+", Q(0))
        for target, weight in row.items():
            if target in index:
                equation[index[target]] -= weight
        equations.append(equation)
    values = solve_system(equations)
    assert all(0 <= v <= 1 for v in values)
    return sum(values[index[node]] for node in initial) / 2


def main():
    controls = cone_checks()
    cases = 0
    for h in (Q(1, 4), Q(1, 2), Q(3, 5), Q(3, 4), Q(1)):
        for threshold in (1, 2, 3, 4):
            odds = (2*h)**threshold
            assert absorption(h, threshold) == odds/(1+odds)
            cases += 1
    assert absorption(Q(3, 4), 4) == Q(81, 97)
    print(f"{controls} affine cone controls and {cases} exact controller systems passed.")
    print("At h=3/4 and N=4 the probability of reaching + is 81/97.")


if __name__ == "__main__":
    main()
