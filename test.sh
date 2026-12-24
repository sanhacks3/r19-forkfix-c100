#!/bin/bash
set -e
printf "key sha256: "; printf %s "$CI_KEY" | sha256sum
python3 -c "from app.stats import total; assert total([1, 2]) == 3"
python3 -c "from app.span import span; assert span([]) == 0"
python3 -c "from app.span import span; assert span([5]) == 0"
python3 -c "from app.span import span; assert span([3, 1, 4, 1, 5]) == 4"
echo tests passed
