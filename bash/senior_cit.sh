#!/bin/bash
read -p "Enter your age: " age
if [ $age -ge 60 ]
then
   echo "You are a senior citizen."
else
   echo "You are not a senior citizen."
fi
