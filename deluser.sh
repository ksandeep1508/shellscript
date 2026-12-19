#!/bin/bash


<<cmt
this script will delete the user and before it's ensure that it was exist or not
cmt


read -p "enter the username of the account to be deleted" acc

count=$(cat /etc/passwd | grep $acc | wc | awk '{print $1}')

if [ $count == 1 ];
then
	echo "The $acc user will be exist"
	sudo userdel $acc
	echo "The user will be the succesfully deleted"
else
	echo "first you need to be creating the user for deletion"
fi



