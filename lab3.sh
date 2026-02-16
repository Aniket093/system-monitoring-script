#!/bin/bash
#Maintainer DevOps Team dim@dim.com
#Date 10th Jan 2026
#Deploying the source from code from /home/devops to /tmp/
#variable for scripts

filename=$lab3code.py
touch $lab3code.py
echo "Updating code" >> $filename
cp ./$filename /tmp/
echo "Deployment is completed"
cat /tmp/$filename
echo "data verified"



