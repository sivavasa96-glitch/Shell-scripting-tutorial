#!/bin/bash

 echo "all variables passed to the script: $@"
 echo " number of variables passed to the script: $#"
 echo "name of the script: $0"
 echo "PID of the script: $$"
 echo "PID of the last background command: $!" # pid means process id
 echo "exit status of the last command: $?"
 echo "last argument passed to the script: ${!#}"
 echo "all arguments passed to the script: $*"