#!/bin/bash

###special variables

echo "all arguments passed to the script: $@"
echo "no of args passed to the script: $#"
echo "first variable: $1"
echo "script name: $0"
echo  "realpath: $(realpath $0)"
echo "who is running current script: $USER"
echo "Home directory of current user: $HOME"
echo "directory of current script: $PWD"
echo "PID of current script: $$"
sleep 10 &
echo "PID of process running in backend: $!"
wait $!
echo "Line number: $LINENO"
echo "exit status of previous command: $?"
echo "time taken by script to execute: $SECONDS"
echo "all args passed to script as a word: $*"
