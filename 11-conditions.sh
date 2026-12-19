#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
    echo "please run the script with sudo access.."
    exit 1
fi

echo "proceeding.."
dnf install nginxxxx -y

if [ $? -ne 0]: then
    echo "nignx installation failed"
    exit1
else
    echo "nginx installation is success"

dnf install mysqlll -y

echo "mysql installation failed"
    exit1
else
    echo "mysql installation is success"

echo "still proceeded"