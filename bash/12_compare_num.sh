#!/bin/bash
read -p "Enter the number: " num
if [ $num -le 100 ]
then
   echo "Number $num is less than or equal to 100."
else
   echo "Number $num is not less than or equal to 100."
fi
