"""Finite case where the residual square lies below the split."""
def clean(x):
    return all(x//3**i%3 != 2 for i in range(6))
for c in [4,12,36,108,324,0]:
    hits=[u for u in range(729) if u%3 and clean(4*u) and clean(u*u) and clean(2*u+c)]
    print(c,hits)
    if hits:raise ArithmeticError(hits)
