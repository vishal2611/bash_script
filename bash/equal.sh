#!/bin/bash
read -p "Enter first number: " n1
read -p "Enter second number: " n2
if [ $n1 -eq $n2 ]
then
   echo "The number $n1 and $n2 are equal."
else
   echo "The number $n1 and $n2 are not equal."
fi
