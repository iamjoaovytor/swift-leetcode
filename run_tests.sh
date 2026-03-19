#!/bin/bash
# Run all Swift files and report results

PASS=0
FAIL=0
ERRORS=()

echo "Running all tests..."
echo "===================="

# DataStructures
for file in DataStructures/*.swift; do
    printf "%-55s" "$file"
    if output=$(swift "$file" 2>&1); then
        echo "OK"
        ((PASS++))
    else
        echo "FAIL"
        ERRORS+=("$file: $output")
        ((FAIL++))
    fi
done

# Problems
for file in Problems/**/*.swift; do
    printf "%-55s" "$file"
    if output=$(swift "$file" 2>&1); then
        echo "OK"
        ((PASS++))
    else
        echo "FAIL"
        ERRORS+=("$file: $output")
        ((FAIL++))
    fi
done

echo "===================="
echo "Results: $PASS passed, $FAIL failed"

if [ ${#ERRORS[@]} -gt 0 ]; then
    echo ""
    echo "Failures:"
    for err in "${ERRORS[@]}"; do
        echo "  $err"
    done
    exit 1
fi
