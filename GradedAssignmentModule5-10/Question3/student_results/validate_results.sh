#!/bin/bash

PASS_MARK=33

fail_one_count=0
pass_all_count=0

echo "Students who failed in EXACTLY ONE subject:"
echo "-------------------------------------------"

while IFS=',' read -r roll name m1 m2 m3
do
    fail_count=0

    [ "$m1" -lt "$PASS_MARK" ] && fail_count=$((fail_count+1))
    [ "$m2" -lt "$PASS_MARK" ] && fail_count=$((fail_count+1))
    [ "$m3" -lt "$PASS_MARK" ] && fail_count=$((fail_count+1))

    if [ "$fail_count" -eq 1 ]; then
        echo "$roll - $name"
        fail_one_count=$((fail_one_count+1))
    fi

    if [ "$fail_count" -eq 0 ]; then
        pass_all_count=$((pass_all_count+1))
    fi

done < marks.txt

echo ""
echo "Students who PASSED in ALL subjects:"
echo "-------------------------------------"

while IFS=',' read -r roll name m1 m2 m3
do
    if [ "$m1" -ge "$PASS_MARK" ] && [ "$m2" -ge "$PASS_MARK" ] && [ "$m3" -ge "$PASS_MARK" ]; then
        echo "$roll - $name"
    fi
done < marks.txt

echo ""
echo "Summary:"
echo "--------"
echo "Failed in exactly one subject: $fail_one_count"
echo "Passed in all subjects: $pass_all_count"
