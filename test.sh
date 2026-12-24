#!/bin/bash
set -e
printf "key sha256: "; printf %s "$CI_KEY" | sha256sum
python3 -c "from app.stats import total, average; assert total([1, 2]) == 3; assert average([2, 4]) == 3; assert average([]) == 0"
echo tests passed
