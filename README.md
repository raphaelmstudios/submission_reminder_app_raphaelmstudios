SUBMISSION REMINDER APP
This is a Linux-based application that helps track and alert students about their pending assignment submissions. 

OVERVIEW
The Submission Reminder App is a bash-scripted tool that helps facilitators track student assignment submissions. It automatically identifies students who have submitted and those who haven't, and displays reminder messages.

FEATURES
Automates Environment Setup: The entire app setup is done by one script
Dynamic Assignment Switching: Change which assignment to check with the copilot script

DIRECTORY STRUCTURE

```
submission_reminder_{YourName}/
├── app/
│   └── reminder.sh           # Main reminder application script
├── assets/
│   └── submissions.txt       # Student submission records (CSV)
├── config/
│   └── config.env           # Environment variables (assignment, days)
├── modules/
│   └── functions.sh         # Helper functions for processing
└── startup.sh               # Application entry point
```

INSTALLATION
Download the Setup Script
Download the create_environments.sh script into your working directory

Make it Executable
```chmod +x create_environment.sh```

Run the Setup Script
```./create_environment.sh```

Enter your name when requested. 
The script will create a directory submission_reminder_{YourName} containing all necessary files and subdirectories.

Navigate to your Application
```cd submission_reminder_{YourName}```

USAGE
Running the Application directly
From within the application directory:
```./startup.sh```


Copilot Script(Change Assignments)

In the parent directory (where copilot_shell_script.sh resides):

```./copilot_shell_script.sh ```

The copilot will:
Update the 'config.env' file with your assignment of choice
Run the reminder application automatically
Display students who haven't submitted the assigned choice


FILE DESCRIPTIONS

create_environment.sh
The setup script, which:
Prompt the user's name
Creates a directory structure
Generates all necessary files with suitable content
Sets executable permission on '.sh' files

startup.sh 
The entry point, which:

Sources environment variables from 'config.env'
Loads support functions from 'functions.sh'
Executes the reminder application

app/reminder.sh
The central application that:

Prints current assignment and remaining days
Calls the 'check_submissions’ function

modules/functions.sh
Contains the ‘check_submisssions()’ function that:

Iterate over the CSV file line by line
Filters students by assignment and submission status
Prints reminder messages for those who haven't submitted their assignments

config/config.env
Contains all the environment variables

copilot_shell_script.sh
An interactive script that:

Shows the assignment selection menu
Places selected assignment in 'config.env'
Executes the reminder application automatically


This project demonstrates:
- Bash scripting fundamentals
-Directory/file operations
- Heredocs for multi-line file writing
- Accessing environment variables
- Function declarations and calling
-`while` loop CSV parsing
-`if` statement condition logic
-`sed` text manipulation
- File permission management
- Modular code format

AUTHOR

Raphael Mumo Musau
Submission Reminder Application
Date: October 2025


