def total(items):
    return sum(items)


def average(items):
    if not items:
        return 0
    return total(items) / len(items)
