# Daily Task Reminder System

The **Daily Task Reminder System** is a simple **Bash-based script** designed to help you manage daily tasks, stay organized, and receive motivational reminders. It allows you to **add, view, and remove tasks** while providing **daily advice and task overviews**.

---

## Features

1. **Add New Tasks**
   - Save tasks with the current date and time.
   - Prevents empty task entries.

2. **View All Tasks**
   - Displays all tasks in a numbered list for easy reference.
   - Helps you track your pending tasks.

3. **Remove Completed Tasks**
   - Remove tasks by their number or a range of numbers (e.g., `1 3 5` or `2-4`).
   - Handles invalid or empty inputs gracefully.

4. **Daily Advice and Reminders**
   - Provides motivational advice to start your day positively.
   - Can show all pending tasks alongside daily advice.

5. **Automatic Daily Reminder**
   - Run with a special `--reminder` flag to display your tasks and advice for the day.

---

## Installation

1. **Download the script**  
   Clone the repository or download `task_reminder.sh` to your local machine.

2. **Make the script executable**  
   Open a terminal in the script directory and run:

   ```bash
   chmod +x task_reminder.sh

Daily Reminder Mode

Run the script with the --reminder option to see your daily advice and pending tasks without opening the menu:

 ```bash
./task_reminder.sh --reminder

Sample Output

====================================
      GOOD MORNING! YOUR TASKS
====================================
Date: 2025-08-20 08:00:00

====== TODAY'S REMINDERS ======
• You are advised to finish your assignment before 10 o'clock.
• This is a good time to take your book and read.
• Please get up and pray, start your day with gratitude.
• Remember to drink water and stay hydrated today.
• Take short breaks between tasks to stay productive.

====== YOUR PENDING TASKS ======
 1. 2025-08-20 07:30:00 - Finish math assignment
 2. 2025-08-20 08:00:00 - Check emails

Have a productive day!
====================================

