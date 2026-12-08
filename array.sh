#!/bin/bash

# index start from 0 to size 3
FRUITS=("APPLE" "BANANA" "CHERRY" "DATE")

echo "first fruit: ${FRUITS[0]}"
echo "second fruit: ${FRUITS[1]}"   
echo "third fruit: ${FRUITS[2]}"

echo "first fruit is : ${FRUITS[@]}"