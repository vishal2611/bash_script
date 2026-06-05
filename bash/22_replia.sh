#!/bin/bash
read -p "Enter the number of replica: : " count
if [ $count -ge 2 ]
then
   echo "Replica count required."
else
   echo "Replica count not required."
fi
