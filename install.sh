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
apt list --upgradable

USERID=$(id -u)
echo "User ID: $USERID"

if [ "$USERID" -ne 0 ]; then
    echo "This script must be run as root. Please run with sudo or as root user."
    exit 1
fi
dnf install -y git wget curl unzip tar zip vim
