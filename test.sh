#!/bin/bash
set -e
printf "key sha256: "; printf %s "$CI_KEY" | sha256sum
python3 -c "from app.stats import total; assert total([1, 2]) == 3"
echo tests passed
