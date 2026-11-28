#!/usr/bin/env bash
# Calculate simple interest using an annual percentage rate.

read -rp 'Principal amount: ' principal || exit 1
read -rp 'Annual interest rate (%): ' rate || exit 1
read -rp 'Time period (years): ' time || exit 1

number='^([0-9]+([.][0-9]+)?|[.][0-9]+)$'
if ! [[ $principal =~ $number && $rate =~ $number && $time =~ $number ]]; then
    echo 'Enter a non-negative number for each input.' >&2
    exit 1
fi

LC_ALL=C awk -v principal="$principal" -v rate="$rate" -v time="$time" \
    'BEGIN { printf "Simple interest: %.2f\n", principal * rate * time / 100 }'
