#!/bin/bash
# Maintainer: DevOps Team
# Date: 10th Jan 2025
# This script will stop and start the lights in the morning and night

day_time="morning"

if [ "$day_time" == "morning" ];
then
    rooms="1 2 3 4 5 6"

    for i in $rooms
    do
        echo "Lights off for the room $i"
    done
else
    echo "Condition not morning"
    echo "All rooms lights are off"
fi

