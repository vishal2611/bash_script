#!/bin/bash
read -p "Enter the number to check:" num
if [ $num -gt 0 ]
then
   echo "Number $num is positive."
else
   echo "Number $num is negative."
fi
