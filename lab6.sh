#!/bin/bash
#Date 11th Jan 2026
#Maintainer Devops TEam
#This script will deploy the source code, env file to specified env like dev, qa, pre-prod and
#variables

env="qa"
#read -p  "Please provide the env to deploy " env
#echo "provided script is $env"

if [ "$env" = "dev" ];

then
touch dev.env
touch code.py
echo "Code for dev env" >> code-py
echo "Code executed for DEV"

elif [ "$env" = "qa" ]; 
then
touch qa.env
touch code.py
echo "Code for qa env" >> code.py
echo "Code executed for QA"

elif [ "$env" = "preprod" ]; 
then
touch preprod.env
touch code.py
echo "Code for preprod env" >> code.py
echo "Code executed for PRE-PROD"

elif [ "$env" = "prod" ];
then
touch prod.env
touch code.py
echo "Code for prod env" >> code.py
echo "Code executed for PROD"

else

echo "Provide the correct env"

fi

