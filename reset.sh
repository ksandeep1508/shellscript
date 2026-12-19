#!/bin/bash


read -p "reset the password of the user without switching the user (Sudo mode) enter 1 else 0 " chk

if [ $chk == 1 ];
then
	read -p "First you enter the name of the username" user
	echo "This is the sudo method"
	sudo passwd $user
else
	read -p "This metod when you are not sudo member and reset passwd by se user" userelse
	su $userelse
fi
