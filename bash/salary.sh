#!/bin/bash
read -p "Enter your salary: " sal
if [ $sal -gt 50000 ]
then
   echo "Your salary is more & you are eligible."
else
   echo "Your salary is less & you are not eligible."
fi
