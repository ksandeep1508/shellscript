#!/bin/bash

<< comt
toh is file ke andar humnew user bnanaye ge and but banane se pehle check kre ge pehle exist toh nhi kr 
rha if exist then carefully send the msg and exit does not make the user
comt

echo "========================================= Welcome to the user creation ======================================="

read -p "Enter The Name of The user " username


count=$(cat /etc/passwd | grep $username | wc | awk '{print $1}')

echo "First check is user exist or not"

if [ $count==1 ];
then
	echo "This user $username is already exist you can Switchit."
else
	echo ""
