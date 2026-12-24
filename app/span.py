def span(items):
    if not items:
        return 0
    return max(items) - min(items)
