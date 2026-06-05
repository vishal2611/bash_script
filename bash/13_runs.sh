#!/bin/bash
read -p "Enter the target to win: " tgt
read -p "Enter the scored run: " run
if [ $run -ge $tgt ]
then
   echo "You scored $run and you won."
else
   echo "You score $run and you lose."
fi
