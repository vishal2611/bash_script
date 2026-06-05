#!/bin/bash
read -p "Enter your marks: " marks
if [ $marks -ge 33 ]
then
   echo "You are pass."
else
   echo "You are fail."
fi
