what is Vraibale :
==================

vvariables

int i=0

VAR NAME=VALUE (no space between name, equal and value)

sh 04-variables.sh Ramesh Suresh
                    1st    2nd 
arguments/args/inputs

syntax: VARIABLE=$ (command)

1. inside the script
2. pass from outside through args
3. Enter at runtime

Sr.No.	Variable & Description

1	$0 : The filename of the current script.

2	$n : These variables correspond to the arguments with which a script was invoked. Here n is a positive decimal number corresponding to the position of an argument (the first argument is $1, the second argument is $2, and so on).

3	$# :The number of arguments supplied to a script.

4	$* :All the arguments are double quoted. If a script receives two arguments, $* is equivalent to $1 $2.

5	$@ : All the arguments are individually double quoted. If a script receives two arguments, $@ is equivalent to $1 $2.

6	$? : The exit status of the last command executed.

7	$$ : The process number of the current shell. For shell scripts, this is the process ID under which they are executing.

8	$! : The process number of the last background command.
exam:
=====

#!/bin/bash
PERSON1=Raheem
PERSON2=Suresh

echo "$PERSON1: : Hi ${PERSON2}, How are you?"
echo "${PERSON2} :: Hello $PERSON1. I am fine. How are you doing?"
echo "$PERSON1: : I am doing good ${PERSON2}. What's going on?"
echo "${PERSON2} :: I started learning Shell Script $PERSON1"


#!/bin/bash

echo "Please enter your username: :"

read -s USERNAME #takes input into USERNAME variable

echo "Username entered is: $USERNAME"

echo "Please enter your password: :"

read -s PASSWORD
echo "Password entered is: $PASSWORD"


#!/bin/bash

DATE=$(date +%F)
I
echo "Today's date: $DATE"