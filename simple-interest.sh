#!/bin/bash
# This script calculates simple interest given principal, annual rate of interest and time period in years.
# Do not use this in production. Sample purpose only.

# Author: Upkar Lidder (IBM)


# Input:
# p, principal amount
# t, time period in years
# r, annual rate of interest

# Output:
# simple interest = p*t*r / 100

# Bound each factor so the product fits in signed 64-bit arithmetic.
values=()
for prompt in "the principal" "rate of interest per year" "time period in years"; do
    echo "Enter $prompt:"
    if ! IFS= read -r value || [[ ! $value =~ ^[0-9]{1,6}$ ]]; then
        echo "Expected a non-negative whole number (1–6 digits)." >&2
        exit 2
    fi
    values+=("$((10#$value))")
done

interest=$((values[0] * values[1] * values[2] / 100))
echo "The simple interest is:"
echo "$interest"
