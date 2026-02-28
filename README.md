# 🚀 Advanced Bash Task Manager

A production-style **Command Line Task Management System** built using
pure Bash scripting.\
This project simulates a lightweight task-tracking system using
file-based storage and advanced shell scripting techniques.

------------------------------------------------------------------------

## 📌 Overview

This project demonstrates:

-   Linux fundamentals\
-   Advanced Bash scripting\
-   Regex validation\
-   File-based data persistence\
-   CLI application design\
-   Modular scripting architecture

It behaves like a lightweight internal DevOps task tracking tool.

------------------------------------------------------------------------

## 🏗️ Architecture

-   Flat-file database (`tasks.txt`)
-   Pipe-delimited structured storage (`|`)
-   Modular Bash functions
-   ANSI colored CLI interface
-   Real-time input validation

------------------------------------------------------------------------

## 🧠 Core Features

### 🟢 Task Management

-   Add Task (strict validation)
-   Update Task
-   Delete Task (confirmation required)
-   List Tasks (color-coded)
-   Basic Search
-   Advanced Regex Search

### 📊 Reporting & Monitoring

-   Interactive Dashboard
-   Status Summary
-   Overdue Task Detection
-   Sort by Date
-   Sort by Priority

### 📁 Exporting

-   Export tasks to CSV (Excel-compatible)

------------------------------------------------------------------------

## 📂 Data Model

Each task follows this structure:

ID \| Title \| Priority \| Due Date \| Status

Example:

1\|DeployApp\|high\|2026-03-10\|pending\
2\|FixBug\|medium\|2026-03-05\|in-progress

------------------------------------------------------------------------

## 🛡️ Validation Rules

### Title

-   Must start with an English letter
-   Only letters, numbers, and spaces allowed
-   No special characters
-   No Arabic characters

### Priority

high \| medium \| low

### Status

pending \| in-progress \| done

### Date Format

YYYY-MM-DD (validated using Linux `date` command)

------------------------------------------------------------------------

## 🎨 Status Colors

  Status        Color
  ------------- --------
  Pending       Yellow
  In Progress   Blue
  Done          Green
  Overdue       Red

------------------------------------------------------------------------

## 🧰 Technologies Used

-   Bash
-   awk
-   sed
-   grep
-   sort
-   wc
-   date
-   ANSI escape sequences

------------------------------------------------------------------------

## 🚀 How to Run

``` bash
chmod +x task_manager.sh
./task_manager.sh
```

------------------------------------------------------------------------

## 📈 DevOps Relevance

This project reflects DevOps principles:

-   Automation mindset
-   CLI-based tooling
-   Monitoring & reporting logic
-   Validation & error handling
-   Modular script design
-   Lightweight infrastructure simulation

------------------------------------------------------------------------

## 🧪 Skills Demonstrated

-   Advanced Shell Scripting
-   Regex & Input Validation
-   Structured Text Processing
-   CLI UX Design
-   Sorting & Filtering Logic
-   File I/O Operations

------------------------------------------------------------------------

## 🔮 Future Improvements

-   Dockerize the application
-   Add logging system
-   Add JSON export
-   Add tagging system
-   CI/CD integration
-   Convert to full TUI using `dialog`

------------------------------------------------------------------------

## 👨‍💻 Author

**Ebrahim Ashraf**\
Computer Science Graduate\
DevOps Enthusiast
