#!/bin/bash
read -p "Enter the weight: " w
if [ $w -lt 50 ]
then
   echo "You are underwight."
else
   echo "You are not underweight."
fi
