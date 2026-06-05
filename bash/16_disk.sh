#!/bin/bash
read -p "Enter your disk usage: " di
if [ $di -ge 80 ]
then
   echo "This is a warning."
else 
   echo "This is healthy."
fi
