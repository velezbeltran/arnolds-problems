"""Additional four-line constraints on paths from the 32-line witness."""
from itertools import combinations
from pathlib import Path
from runpy import run_path

data = run_path(str(Path(__file__).with_name("01-support.py")))
full, marks, pairs, signs, tight, freeze = (
    data[k] for k in ("full", "marks", "pairs", "signs", "tight", "freeze")
)


def labels(mask):
    return [i for i in range(32) if mask & (1 << i)]


def tests(size, count):
    found = set()
    for group in combinations(marks, count):
        for t in set(tight(group, size)):
            for extra in combinations(labels(full ^ t), size - t.bit_count()):
                found.add((group, t | sum(1 << i for i in extra)))
    return sorted(found)


def full_support(T, active):
    return set(T) == {i for p in active for i in p}


def initial(group, t):
    return {p for p in combinations(labels(t), 2)
            if (signs[p] ^ group[0]) & ~t in (0, full ^ t)}


def bits(x):
    while x:
        b = x & -x
        yield b
        x -= b


def rules(T, active, affine):
    # Triples are represented by single bits. P[e][i] is the opposite
    # vertex on the two lines of e other than i, in a fixed affine chart.
    P = {}
    index = {}
    for tri in combinations(T, 3):
        if all(pair in active for pair in combinations(tri, 2)):
            e = 1 << len(P)
            index[tri] = e
            P[e] = {i: affine(signs[tuple(j for j in tri if j != i)]) for i in tri}
    changes = {e: [] for e in P}
    neighbors = {e: 0 for e in P}
    for packet in combinations(T, 4):
        triples = {i: index.get(tuple(j for j in packet if j != i), 0)
                   for i in packet}
        mask = sum(triples.values())
        if not mask:
            continue
        # Under the restriction, each preceding flip toggles a sign
        # at the pair shared with the proposed next flip.
        legal = {0}
        todo = [0]
        while todo:
            used = todo.pop()
            for i, e in triples.items():
                if not e or e & used or (e | used) in legal:
                    continue
                values = {bool(v & (1 << i)) ^ bool(used & triples[j])
                          for j, v in P[e].items()}
                if len(values) == 1:
                    legal.add(used | e)
                    todo.append(used | e)
        # For each illegal subset, list the inclusion-minimal possible
        # additions to obtain a legal superset in this packet.
        updates = {}
        sub = mask
        while sub:
            if sub not in legal:
                choices = [z ^ sub for z in legal if z & sub == sub]
                updates[sub] = [z for z in choices
                                if not any(y != z and y & z == y for y in choices)]
            sub = (sub - 1) & mask
        for e in bits(mask):
            if updates:
                changes[e].append((mask, updates))
            neighbors[e] |= mask ^ e
    return P, changes, neighbors


def impossible(T, active, K):
    anchor = next(i for i in range(32) if i not in T)

    def affine(x):
        return x ^ full if x & (1 << anchor) else x

    P, changes, neighbors = rules(T, active, affine)
    support = {e: sum(1 << i for i in P[e]) for e in P}
    slack = K + 2 - len(T)
    pool = sum(P)

    def extend(S, lines, add, pending):
        # S is connected. All additions meet it in a pair, except
        # when starting at a single vertex. Check only affected packets.
        if add & ~pool:
            return
        S |= add
        pending = pending.copy()
        for e in bits(add):
            lines |= support[e]
            pending.extend(changes[e])
        if S.bit_count() > K or S.bit_count() + 2 - lines.bit_count() > slack:
            return
        while pending:
            mask, updates = pending.pop()
            options = updates.get(mask & S)
            if options is not None:
                for more in options:
                    yield from extend(S, lines, more, pending)
                return
        yield S, lines

    pool = sum(e for e in P if next(extend(0, 0, e, []), None))
    for e in P:
        neighbors[e] &= pool
    targets = [sum(e for e in bits(pool) if i in P[e]) for i in T]
    if not all(targets):
        return True

    def distances(start):
        d = {e: 0 for e in bits(start)}
        queue = list(d)
        reached = start
        for e in queue:
            for f in bits(neighbors[e] & ~reached):
                reached |= f
                queue.append(f)
                d[f] = d[e] + 1
        return d

    D = [distances(target) for target in targets]

    def path(S, lines, e, blocked, length):
        if length + D[b].get(e, K) > K:
            return False
        if e & targets[b]:
            return True
        for f in bits(neighbors[e] & ~blocked):
            for U, support_mask in extend(S, lines, f & ~S, []):
                if path(U, support_mask, f, blocked | neighbors[e] | e, length + 1):
                    return True
        return False

    queries = [(min(D[j].get(e, K) for e in bits(start)), i, j)
               for i, start in enumerate(targets) for j in range(i)]
    for _, a, b in sorted(queries, reverse=True):
        if not any(path(S, lines, e, e, 1) for e in bits(targets[a])
                   for S, lines in extend(0, 0, e, [])):
            return True
    return False


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    # For contribution two no seventh quadrilateral can lose a neighbor.
    assert not any(any(tight(g, 26)) for g in combinations(marks, 7))
    # At supports of size <=21 the padded checks of 01-support.py
    # apply to the vertex signs at the endpoint, even with repetitions.
    for K, count, lower in [(11, 3, 11), (24, 6, 22)]:
        for size in range(lower, K + 3):
            total = screened = checked = 0
            for group, t in tests(size, count):
                total += 1
                T = labels(t)
                active = initial(group, t)
                if not full_support(T, active):
                    continue
                screened += 1
                if count == 6:
                    active = pairs - freeze(T, group[0])
                    if not full_support(T, active):
                        continue
                checked += 1
                assert impossible(T, active, K), (size, group, hex(t))
            print(K, size, total, screened, checked, flush=True)
