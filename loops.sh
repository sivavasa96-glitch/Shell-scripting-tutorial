
#!/bin/bash

USERID=$(id -u)

R="\e[31m"
G="\e[32m"
N="\e[0m"

# Function to check root privileges
CHECK_ROOT() {
    if [ "$USERID" -ne 0 ]; then
        echo "Please run this script with root privileges"
        exit 1
    fi
}

# Function to validate command execution
VALIDATE() {
    if [ "$1" -ne 0 ]; then
        echo -e "$2 is... $R FAILED $N"
        exit 1
    else
        echo -e "$2 is... $G SUCCESS $N"
    fi
}

# Check root user
CHECK_ROOT

# Loop through all packages passed as arguments
# Example: sudo bash 15-loops.sh git mysql postfix nginx

for package in "$@"   # $@ refers to all arguments passed to it
do
    dnf list installed "$package" &>/dev/null

    if [ $? -ne 0 ]; then
        echo "$package is not installed, going to install it.."

        dnf install "$package" -y

        VALIDATE $? "Installing $package"
    else
        echo "$package is already installed..nothing to do"
    fi
done
