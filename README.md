# Shell-scripting-tutorial
Shell Scripting :
==================

what is Shell Scripting

Shell scripting is writing a series of Linux/Unix commands in a file to automate tasks instead of running them manually one by one.

we create a test.sh script. Note all the scripts would have the .sh extension. 

#!/bin/sh  --> called shebang 
# symbol is called a hash, and the ! symbol is called a bang.

These are all types of shells in Linux/Unix.

bash --> (Bourne Again Shell)Most commonly used shell && Default in many Linux systems
sh,  --> (Bourne Shell) --> Original Unix shell
csh,  --> (C Shell)  -> Syntax similar to C programming
zsh  -->(Z Shell)--> Advanced version of bash

Basic Shell Commands:
======================

1. File & Directory Commands:
===============================

    ls → list files
    pwd → present working directory
    cd → change directory
    mkdir → create directory
    rm → remove file
    cp → copy file
    mv → move/rename file

2. File Viewing Commands:
=========================

    cat file.txt → view file
    less file.txt → scroll file
    head file.txt → first 10 lines
    tail file.txt → last 10 lines

3. User & System Commands:
==========================

    whoami → current user
    hostname → system name
    top → running processes
    ps -ef → process list

4. Permissions Commands
=========================

    chmod → change permissions
    chown → change ownership

5. Important DevOps Commands :
==========================
    grep → search text
    awk → text processing
    sed → edit text
    find → search files

set -x   # debug mode  --> Prints each command before execution
set -e   # exit on error --> If any command fails → script stops immediately
Prevents running next steps when something is broken
set -o pipefail --> Normally in pipes (|), only last command status is checked
With this → if any command fails in pipeline, script fails

df -h → overall disk
du -sh * → folder size
find → large files
df -i → inode issues

df -h
free -g

1. df → Disk Free (Most Important )
2. du → Disk Usage
3. lsblk → List Block Devices
4. fdisk → Disk Partition Info
5. mount → Mount Filesystem ex: mount | grep /dev
6. umount → Unmount Disk
7. find → Find Large Files --> find / -type f -size +100M
8. ncdu → Interactive Disk Usage (if installed) --> Easy UI to analyze disk usage
9. df -i → Check Inodes

ps -ef  --> Shows all running processes in full format
Note: “set -x enables debugging, set -e stops execution on error, and set -o pipefail ensures pipeline failures are detected. In this script, the invalid command causes the script to exit before executing the remaining commands.”


variables
data types
conditions
loops
functions