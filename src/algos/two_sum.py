from __future__ import annotations

def two_sum(nums: list[int], target: int) -> tuple[int, int] | None:
    seen: dict[int, int] = {}
    for j, x in enumerate(nums):
        i = seen.get(target - x)
        if i is not None and i != j:
            return (i, j)
        seen[x] = j
    return None
