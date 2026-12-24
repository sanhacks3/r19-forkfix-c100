#!/bin/bash
set -e
python3 -c "from app.stats import total; assert total([1, 2]) == 3"
echo tests passed
