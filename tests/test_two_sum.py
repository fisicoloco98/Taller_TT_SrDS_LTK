from __future__ import annotations
from src.algos.two_sum import two_sum

def test_basic():
    assert two_sum([2,7,11,15], 9) in {(0,1),(1,0)}

def test_none():
    assert two_sum([1,2,3], 100) is None
