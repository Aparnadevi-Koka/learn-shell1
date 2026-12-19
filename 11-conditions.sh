#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
    echo "please run the script with sudo access.."
    exit 1
fi

echo "proceeding.."
dnf install nginx -y

if [ $? -ne 0 ]: then
    echo "nignx installation failed"
    exit 1
else
    echo "nginx installation is success"
fi

dnf install mysql -y

if [ $? -ne 0 ]: then
    echo "mysql installation failed"
    exit 1
else
    echo "mysql installation is success"
fi

echo "still proceeded"