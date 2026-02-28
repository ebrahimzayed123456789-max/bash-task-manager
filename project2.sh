#!/bin/bash
# =========================================
# Task Manager Script (Final Version)
# Title must start with a letter, no Arabic, special chars, !, ?
# =========================================

FILE="tasks.txt"
[ -f $FILE ] || touch $FILE

# ====== COLORS ======
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"
NC="\e[0m"

# ====== Generate ID ======
generate_id() {
    if [ ! -s $FILE ]; then
        echo 1
    else
        awk -F"|" '{print $1}' $FILE | sort -n | tail -1 | awk '{print $1+1}'
    fi
}

# ====== Dashboard ======
dashboard() {
    clear
    echo -e "${CYAN}========== TASK MANAGER DASHBOARD ==========${NC}"
    echo -e "${CYAN}========== Task used ebrahim ==========${NC}"
    echo "Total Tasks: $(wc -l < $FILE)"
    echo -e "Pending: ${YELLOW}$(grep -c "|pending" $FILE)${NC}"
    echo -e "In Progress: ${BLUE}$(grep -c "|in-progress" $FILE)${NC}"
    echo -e "Done: ${GREEN}$(grep -c "|done" $FILE)${NC}"
    echo "============================================"
}

# ====== Add Task ======
add_task() {
    # Title validation
    read -p "Enter title: " title
    while [[ -z "$title" || ! "$title" =~ ^[a-zA-Z][a-zA-Z0-9\ ]*$ ]]; do
        echo "Title must start with a letter and contain only letters, numbers, and spaces."
        read -p "Enter title: " title
    done

    # Priority validation
    read -p "Enter priority (high/medium/low): " priority
    while [[ ! "$priority" =~ ^(high|medium|low)$ ]]; do
        echo "Invalid priority! Only high, medium, low allowed."
        read -p "Enter priority (high/medium/low): " priority
    done

    # Date validation
    read -p "Enter due date (YYYY-MM-DD): " date
    while ! date -d "$date" >/dev/null 2>&1; do
        echo "Invalid date! Please use YYYY-MM-DD format."
        read -p "Enter due date (YYYY-MM-DD): " date
    done

    id=$(generate_id)
    echo "$id|$title|$priority|$date|pending" >> $FILE
    echo "Task added successfully!"
}

# ====== List Tasks ======
list_tasks() {
    printf "\n%-5s %-20s %-10s %-12s %-15s\n" "ID" "Title" "Priority" "Due Date" "Status"
    echo "--------------------------------------------------------------"

    today=$(date +%s)

    while IFS="|" read -r id title priority due_date status; do
        due_seconds=$(date -d "$due_date" +%s)
        color=$NC
        [[ "$status" == "pending" ]] && color=$YELLOW
        [[ "$status" == "in-progress" ]] && color=$BLUE
        [[ "$status" == "done" ]] && color=$GREEN
        [[ $due_seconds -lt $today && "$status" != "done" ]] && color=$RED

        printf "${color}%-5s %-20s %-10s %-12s %-15s${NC}\n" \
        "$id" "$title" "$priority" "$due_date" "$status"
    done < $FILE
    read -p "Press Enter to continue..."
}

# ====== Update Task ======
update_task() {
    read -p "Enter ID to update: " id
    task=$(grep "^$id|" $FILE)
    [ -z "$task" ] && echo "Task ID not found!" && return

    # Title validation
    read -p "Enter new title: " title
    while [[ -z "$title" || ! "$title" =~ ^[a-zA-Z][a-zA-Z0-9\ ]*$ ]]; do
        echo "Title must start with a letter and contain only letters, numbers, and spaces."
        read -p "Enter new title: " title
    done

    # Priority validation
    read -p "Enter new priority (high/medium/low): " priority
    while [[ ! "$priority" =~ ^(high|medium|low)$ ]]; do
        echo "Invalid priority! Only high, medium, low allowed."
        read -p "Enter new priority (high/medium/low): " priority
    done

    # Date validation
    read -p "Enter new due date (YYYY-MM-DD): " date
    while ! date -d "$date" >/dev/null 2>&1; do
        echo "Invalid date! Please use YYYY-MM-DD format."
        read -p "Enter new due date (YYYY-MM-DD): " date
    done

    # Status validation
    read -p "Enter new status (pending/in-progress/done): " status
    while [[ ! "$status" =~ ^(pending|in-progress|done)$ ]]; do
        echo "Invalid status! Only pending, in-progress, done allowed."
        read -p "Enter new status (pending/in-progress/done): " status
    done

    sed -i "s/^$id|.*/$id|$title|$priority|$date|$status/" $FILE
    echo "Task updated."
}

# ====== Delete Task ======
delete_task() {
    read -p "Enter ID to delete: " id
    grep -q "^$id|" $FILE || { echo "ID not found!"; return; }
    read -p "Are you sure? (y/n): " confirm
    [[ "$confirm" == "y" ]] && sed -i "/^$id|/d" $FILE && echo "Task deleted."
}

# ====== Search Tasks ======
search_task() {
    read -p "Enter keyword: " keyword
    grep -i "$keyword" $FILE || echo "No tasks found!"
    read -p "Press Enter to continue..."
}

# ====== Advanced Regex Search ======
search_task_advanced() {
    read -p "Enter regex: " regex
    grep -E "$regex" $FILE || echo "No tasks found!"
    read -p "Press Enter to continue..."
}

# ====== Task Summary ======
task_summary() {
    echo "Pending: $(grep -c "|pending" $FILE)"
    echo "In Progress: $(grep -c "|in-progress" $FILE)"
    echo "Done: $(grep -c "|done" $FILE)"
    read -p "Press Enter to continue..."
}

# ====== Overdue Tasks ======
overdue_tasks() {
    today=$(date +%s)
    printf "\n%-5s %-20s %-10s %-12s %-15s\n" "ID" "Title" "Priority" "Due Date" "Status"
    echo "--------------------------------------------------------------"
    while IFS="|" read -r id title priority due_date status; do
        due_seconds=$(date -d "$due_date" +%s)
        if [[ $due_seconds -lt $today && "$status" != "done" ]]; then
            printf "${RED}%-5s %-20s %-10s %-12s %-15s${NC}\n" \
            "$id" "$title" "$priority" "$due_date" "$status"
        fi
    done < $FILE
    read -p "Press Enter to continue..."
}

# ====== Export to CSV ======
export_csv() {
    csv_file="tasks.csv"
    awk -F"|" 'BEGIN{OFS=","} {print $1,$2,$3,$4,$5}' $FILE > $csv_file
    echo "Tasks exported to $csv_file"
    read -p "Press Enter to continue..."
}

# ====== Sort Tasks ======
sort_by_date() {
    printf "\n%-5s %-20s %-10s %-12s %-15s\n" "ID" "Title" "Priority" "Due Date" "Status"
    echo "--------------------------------------------------------------"
    sort -t"|" -k4 $FILE | awk -F"|" '{printf "%-5s %-20s %-10s %-12s %-15s\n",$1,$2,$3,$4,$5}'
    read -p "Press Enter to continue..."
}

sort_by_priority() {
    printf "\n%-5s %-20s %-10s %-12s %-15s\n" "ID" "Title" "Priority" "Due Date" "Status"
    echo "--------------------------------------------------------------"
    sort -t"|" -k3 $FILE | awk -F"|" '{printf "%-5s %-20s %-10s %-12s %-15s\n",$1,$2,$3,$4,$5}'
    read -p "Press Enter to continue..."
}

# ====== Main Menu ======
while true; do
    dashboard
    echo "1) Add Task"
    echo "2) List Tasks"
    echo "3) Update Task"
    echo "4) Delete Task"
    echo "5) Search"
    echo "6) Summary Report"
    echo "7) Overdue Tasks"
    echo "8) Export to CSV"
    echo "9) Advanced Regex Search"
    echo "10) Sort by Date"
    echo "11) Sort by Priority"
    echo "12) Exit"
    read -p "Choose option: " choice

    case $choice in
        1) add_task ;;
        2) list_tasks ;;
        3) update_task ;;
        4) delete_task ;;
        5) search_task ;;
        6) task_summary ;;
        7) overdue_tasks ;;
        8) export_csv ;;
        9) search_task_advanced ;;
        10) sort_by_date ;;
        11) sort_by_priority ;;
        12) exit 0 ;;
        *) echo "Invalid option" ;;
    esac
done
