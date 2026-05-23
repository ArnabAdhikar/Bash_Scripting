# node health

#!/bin/bash

set -x
# exit the script when there is an error
set -e
# exit the script when there is an error in a pipe command
set -o pipefail

df -h
echo "Memory Usage:"
free -g
echo "No of cpu cores:"
nproc

# get only the process id of login process
ps -ef | grep login | awk -F" " '{print $2}'
