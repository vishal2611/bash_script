#!/bin/bash
read -p "Enter your CPU usage: " c
if [ $c -ge 90 ]
then
   echo "CPU usage are critical."
else
   echo "CPU usage are healthy."
fi
