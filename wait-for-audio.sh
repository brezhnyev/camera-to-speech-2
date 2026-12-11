#!/bin/bash

for i in {1..30}; do
    if wpctl status 2>/dev/null | grep -q 'BX17.*\[vol:'; then
        exit 0
    fi
    sleep 1
done

exit 1
