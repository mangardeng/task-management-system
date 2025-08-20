
#!/bin/bash

# Define the tasks file
TASKS_FILE="tasks.txt"

# Create the tasks file if it doesn't exist
if [ ! -f "$TASKS_FILE" ]; then
    touch "$TASKS_FILE"
fi

# Daily advice messages
DAILY_ADVICE=(
    "You are advised to finish your assignment before 10 o'clock."
    "This is a good time to take your book and read."
    "Please get up and pray, start your day with gratitude."
    "Remember to drink water and stay hydrated today."
    "Take short breaks between tasks to stay productive."
)

# Function to display the menu
display_menu() {
    clear
    echo "===================================="
    echo "      DAILY TASK REMINDER SYSTEM    "
    echo "===================================="
    echo "1. Add a new task"
    echo "2. View all tasks"
    echo "3. Remove completed tasks"
    echo "4. Exit"
    echo "===================================="
}

# Function to add a new task
add_task() {
    echo "Enter the new task (press Enter to finish):"
    read -r new_task
    
    if [ -z "$new_task" ]; then
        echo "Task cannot be empty. Please try again."
        sleep 2
        return
    fi
    
    # Add the task with timestamp to the file
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $new_task" >> "$TASKS_FILE"
    echo "Task added successfully!"
    sleep 2
}

# Function to view all tasks
view_tasks() {
    clear
    echo "===================================="
    echo "          YOUR TASKS LIST           "
    echo "===================================="
    
    if [ ! -s "$TASKS_FILE" ]; then
        echo "No tasks found. Your list is empty!"
    else
        # Display tasks with line numbers
        nl -w2 -s'. ' "$TASKS_FILE"
    fi
    
    echo ""
    read -n 1 -s -r -p "Press any key to continue..."
}

# Function to remove completed tasks
remove_tasks() {
    view_tasks
    
    if [ ! -s "$TASKS_FILE" ]; then
        sleep 2
        return
    fi
    
    echo "Enter the task numbers to remove (e.g., 1 3 5 or 1-5):"
    read -r task_numbers
    
    if [ -z "$task_numbers" ]; then
        echo "No tasks selected for removal."
        sleep 2
        return
    fi
    
    # Create a temporary file
    temp_file=$(mktemp)
    
    # Process the task numbers input
    # Handle ranges (e.g., 1-5) and individual numbers
    declare -a lines_to_remove=()
    
    # Expand ranges first (e.g., 1-5 becomes 1 2 3 4 5)
    for item in $task_numbers; do
        if [[ $item =~ ^([0-9]+)-([0-9]+)$ ]]; then
            start=${BASH_REMATCH[1]}
            end=${BASH_REMATCH[2]}
            for ((i=start; i<=end; i++)); do
                lines_to_remove+=("$i")
            done
        else
            lines_to_remove+=("$item")
        fi
    done
    
    # Remove duplicates and sort numerically
    unique_lines=($(printf "%s\n" "${lines_to_remove[@]}" | sort -nu))
    
    # Now create the new file excluding the selected lines
    awk -v lines="${unique_lines[*]}" '
    BEGIN {
        split(lines, arr, " ")
        for (i in arr) to_remove[arr[i]] = 1
    }
    NR in to_remove { next }
    { print }
    ' "$TASKS_FILE" > "$temp_file"
    
    # Replace the original file
    mv "$temp_file" "$TASKS_FILE"
    
    echo "Selected tasks removed successfully!"
    sleep 2
}

# Function to show daily reminder
daily_reminder() {
    if [ -s "$TASKS_FILE" ]; then
        echo "===================================="
        echo "      GOOD MORNING! YOUR TASKS      "
        echo "===================================="
        echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
        echo ""
        
        # Display daily advice
        echo "====== TODAY'S REMINDERS ======"
        for advice in "${DAILY_ADVICE[@]}"; do
            echo "• $advice"
        done
        echo ""
        
        # Display tasks
        echo "====== YOUR PENDING TASKS ======"
        nl -w2 -s'. ' "$TASKS_FILE"
        echo ""
        echo "Have a productive day!"
        echo "===================================="
    else
        echo "===================================="
        echo "      GOOD MORNING!                "
        echo "===================================="
        echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
        echo ""
        echo "====== TODAY'S REMINDERS ======"
        for advice in "${DAILY_ADVICE[@]}"; do
            echo "• $advice"
        done
        echo ""
        echo "No pending tasks found. Enjoy your day!"
        echo "===================================="
    fi
}

# Check if script was called for daily reminder
if [ "$1" = "--reminder" ]; then
    daily_reminder
    exit 0
fi

# Main program loop
while true; do
    display_menu
    
    read -p "Enter your choice (1-4): " choice
    
    case $choice in
        1) add_task ;;
        2) view_tasks ;;
        3) remove_tasks ;;
        4) 
            echo "Exiting the Task Reminder System. Goodbye!"
            exit 0
            ;;
        *) 
            echo "Invalid option. Please try again."
            sleep 2
            ;;
    esac
done
