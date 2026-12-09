#!/bin/bash

NUMBER=$1

if [ $NUMBER -gt 0 ]; then #get, lt, eq, -ne, -ge, -le
    echo "$NUMBER is a positive number."
elif [ $NUMBER -lt 0 ]; then
    echo "$NUMBER is a negative number."
else
    echo "$NUMBER is zero."
fi