#!/bin/bash
#Maintainer DevOps Team
#10th Jan 2025
#This script will stop and start the light in the morning and night 

#rooms=$(seq 1 5)
rooms="1 2 3 4 5"
for i in $rooms
do 
	echo "Lights are off for $i"

done

echo "All rooms lights are turned off"
