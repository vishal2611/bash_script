#!/bin/bash
read -p "Enter the log file size in MB: " s
if [ $s -gt 500 ]
then
   echo "File size $s MB is large"
else 
   echo "File size $s MB is okay."
fi
