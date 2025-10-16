#!/bin/bash

#creates the parent directory that stores all the other directories

read -p "Enter your name: " name
dir="submission_reminder_$name"

if [ -d "$dir" ];then
	echo "Directory $dir already exists. Exiting."
	exit 1
fi

mkdir "$dir"
echo "Created directory $dir"

mkdir -p "$dir/app" "$dir/modules" "$dir/assets" "$dir/config"
echo "Subdirectories created inside $dir"

#creating the files within the respective directories
touch "$dir/app/reminder.sh"
touch "$dir/modules/functions.sh"
touch "$dir/assets/submissions.txt"
touch "$dir/config/config.env"
touch "$dir/startup.sh"

#We will now write into the different files
#writing into the reminder.sh file

cat << 'EOF' > "$dir/app/reminder.sh"
#!/bin/bash

# Source environment variables and helper functions
source ./config/config.env
source ./modules/functions.sh

# Path to the submissions file
submissions_file="./assets/submissions.txt"

# Print remaining time and run the reminder function
echo "Assignment: $ASSIGNMENT"
echo "Days remaining to submit: $DAYS_REMAINING days"
echo "--------------------------------------------"

check_submissions $submissions_file
EOF

#writing into the funcitons.sh file
cat << 'EOF' > "$dir/modules/functions.sh"
#!/bin/bash

# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=$1
    echo "Checking submissions in $submissions_file"

    # Skip the header and iterate through the lines
    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace
        student=$(echo "$student" | xargs)
        assignment=$(echo "$assignment" | xargs)
        status=$(echo "$status" | xargs)

        # Check if assignment matches and status is 'not submitted'
        if [[ "$assignment" == "$ASSIGNMENT" && "$status" == "not submitted" ]]; then
            echo "Reminder: $student has not submitted the $ASSIGNMENT assignment!"
        fi
    done < <(tail -n +2 "$submissions_file") # Skip the header
}
EOF

#Writing into the submissions.txt file
cat << EOF > "$dir/assets/submissions.txt"
student, assignment, submission status
Chinemerem, Shell Navigation, not submitted
Chiagoziem, Git, submitted
Divine, Shell Navigation, not submitted
Anissa, Shell Basics, submitted
David, Shell Navigation, not submitted
Ian, Git, not submitted
Aubrey, Shell Basics, submitted
Daniella, Shell Navigation, not submitted
Steve, Git, not submitted
EOF

#Writing into the config.env file
cat << EOF > "$dir/config/config.env"
# This is the config file
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
EOF

#Writing into the startup.sh file
cat << EOF > "$dir/startup.sh"
#!/bin/bash
source ./config/config.env
source ./modules/functions.sh
bash ./app/reminder.sh
EOF

#giving permissions to all the executable files
chmod +x "$dir/startup.sh" "$dir/modules/functions.sh" "$dir/app/reminder.sh"
echo "All files are created and ready to run."
