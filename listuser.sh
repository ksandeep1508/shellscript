#!/bin/bash

<<comt
this script will be the simply giving the list of the user by simple running this script
comt


detail=$(cat /etc/passwd | awk '{print $1 $3}')

echo "$detail"
