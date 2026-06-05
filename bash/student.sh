#!/bin/bash
read -p "Enter your attendance percent : " perc
if [ $perc -ge 75 ]
then
   echo "Eligible for distinction."
else
   echo "Not eligible for distinction."
fi
