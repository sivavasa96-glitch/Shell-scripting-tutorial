#!/bin/bash
dnf install  git -y

apt install dnf
apt install git -y
apt install wget -y
apt install curl -y
apt install unzip -y
apt install tar -y
apt install zip -y
apt install vim -y
apt update -y


USERID=$(id -u)
echo "User ID: $USERID"

VALIDATE (){
    if [ $1 -ne 0 ]; then
        echo " $2 command is failed "
        exit1
    else
        echo "$2 cammand is success"
    fi
}

if [ "$USERID" -ne 0]; then
    echo "This script must be run as root. Please run with sudo or as root user."
    exit 1
fi
dnf install -y git wget curl unzip tar zip vim

VALIDATE $? "listing git"

# if [ $? -eq 0 ]; then
#     echo "All packages installed successfully."
#     dnf install git
# else
#     echo "Failed to install some packages. Please check the error messages above."
#     exit 1
# fi

# dnf list install mysql
# if [ $? -ne 0 ]; then
#     echo "dnf is not install goint to install mysql .."
#     dnf install mysql
#     if [$? -ne 0]; then
#     echo " my sql is failed or please check "
#     exit 1
#     else 
#         echo "my sql is success"
#     fi
# else
#     echo " mysql is already install"
# fi

 