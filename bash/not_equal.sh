#!/bin/bash
read -p "Enter first number: " n1
read -p "Enter second number: " n2
if [ $n1 -ne $n2 ]
then
   echo "Numbers $n1 and $n2 are not equal."
else
   echo "Number $n1 and $n2 are equal."
fi
