#!/bin/bash
read -p "Enter the number of failed deployments: " dep
if [ $dep -eq 0 ]
then
   echo "Number of failed deployment is zero."
else
   echo "Number of failed deployment is $dep , not equal to zero."
fi
