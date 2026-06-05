#!/bin/bash
read -p "Enter number of running pods: " pod
if [ $pod -ge 3 ]
then
   echo "Running pods $pod are healthy."
else 
   echo "Running pods $pod are not healthy."
fi
