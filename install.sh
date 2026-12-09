#!/bin/bash
dnf install  git -y

apt install dnf

USERID=$(id -u)
echo "User ID: $USERID"
