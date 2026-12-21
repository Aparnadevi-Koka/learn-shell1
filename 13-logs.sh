#!/bin/bash

user_id=$(id -u)
logs_folder="/var/log/shell_practice"
logs_file=${logs_folder}/${0}.log

if [ $user_id -ne 0 ]; then
    echo "please run the script with sudo access.."
    exit 1
fi

mkdir -p "$logs_folder"
echo "script started execution at $(date '+%F %T')" &>>$logs_file


validate() {
    if [ $1 -ne 0 ]; then
        echo "${2}...FAILED" | tee -a $logs_file
        exit 1
    else
        echo "${2}...SUCCESS" | tee -a $logs_file
        
    fi
}

echo "proceeding..."
dnf install nginx -y
validate $? "Nginx installation" &>>$logs_file

dnf install mysql -y
validate $? "mysql Installation" &>>$logs_file
echo "script execution completed at $(date '+%F %T')" &>>$logs_file
