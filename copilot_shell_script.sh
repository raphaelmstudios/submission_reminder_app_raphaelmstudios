#!/bin/bash

# Get file name
file=$(find . -type d -name "submission_reminder_*" | awk -F"/" '{print $2}')

#Prompts User to Select Assignment
echo """******PLEASE SELECT ASSIGNMENT******
1) Shell Navigation
2)Git
3)Shell Basics
4)Exit"""

#Ask to input the  new assignment name
read -p "Enter assignment name: " select

case $select in
	1)assignment="Shell Navigation";;
	2)assignment="Git";;
	3)assignment="Shell Basics";;
	4)echo "Exiting..."; exit 0;;
	*)echo "INVALID INPUT........EXITING"; exit 1;;
esac

#Make changes to the config file
sed -i "s|^ASSIGNMENT=.*|ASSIGNMENT=\"$assignment\"|" "$file/config/config.env"

echo -e "Changes were made to : $assignment"

#Run the startup.sh file after the changes were made
(cd "$file" && ./startup.sh)
