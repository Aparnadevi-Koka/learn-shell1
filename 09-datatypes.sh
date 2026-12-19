#!/bin/bash

var1=10
var2=20
var3=aparna

echo $(($var1+$var2+$var3))

echo "$var1+$var2"

declare -i COUNT=5
COUNT=COUNT+1

echo "Count is: $COUNT"

FRUITS=("APPLE" "BANANA" "PAPAYA")
echo "all Fruits: ${FRUITS[@]}"
echo "First Fruit: ${FRUITS[1]}"

name="Aparnadevi K"
echo "${name}oka"