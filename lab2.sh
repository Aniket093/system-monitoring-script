#!bin/bash
#Maintainer Aniket-Devops-Class
#Date 10th Jan 2026
# Deploying/Copying code from Source to destination 

touch code.py 
echo "Data is being inserted in file" >> code.py

cp ./code.py /tmp/
echo "Copying Data Completed"

cat /tmp/code.py
echo "Data Verified -- File is present and copied to /tmp Folder "


