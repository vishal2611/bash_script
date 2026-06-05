#!/bin/bash
read -p "Enter the temperature : " temp
if [ $temp -le 0 ]
then
   echo "Temperature $temp is freezing temperature."
else 
   echo "Temperature $temp is not freezing temperature."
fi

