#!/bin/bash
read -p "Enter the speed : " s
if [ $s -gt 80 ]
then
   echo "The speed limit exceeded."
else
   echo "The speed limit not exceede."
fi
