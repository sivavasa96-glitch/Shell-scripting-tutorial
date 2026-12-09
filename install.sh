#!/bin/bash
dnf install  git -y

USERID=$(id -u)
echo "User ID: $USERID"
