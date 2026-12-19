#!/bin/bash

<<help
this acript will be the check that is that exist or not and make the new user
help

echo "==============Make the user==================="

read -p "Enter the name of the username " username

count=$(cat /etc/passwd | grep $username | wc | awk '{print $1}')

if [ $count == 1 ];
then
	echo "The user $username will be the Already exist"
else
	sudo useradd -m -s /bin/bash $username
	echo "Succesfully user will be the created"
	read -p "Enter the password for the user $username " pass
	echo -e "$pass\n$pass" | sudo passwd $username
fi


read -p "Would you want to enter there account ? Enter 1 else 0 " enter


if [ $enter == 1 ];
then
	echo "Enter the password for the user "
	su $username
else
	echo "You have succesfully exit it. "
fi
