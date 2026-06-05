#!/bin/bash
read -p "Enter the memory usage percent: " mem
if [ $mem -lt 85 ]
then
   echo "Memory usage are healthy."
else 
   echo "Memory usage are not healthy."
fi
