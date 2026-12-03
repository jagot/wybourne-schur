#!/bin/bash

cd "$(dirname "$0")"
cat help.ini
for i in  A B C D E F G H I J K L M N O P Q R S T U V W X Y Z; do
	temp=`ls $i* 2>/dev/null | grep -v "^HELP$" | grep -v "~"`
	let count=0
	str=""
	for j in $temp; do
	   str="${str} $j" 
	   let count++
	   # Print 3 formatted names by line
	   if [ $((count%3)) = "0" ]; then
	   	printf "%-25s%-25s%-25s\n" $str
		str=""
	   fi
	done
	#At the end we may have 0,1 or 2 names to print

	if [  $((count%3)) = "1" ]; then
		printf "%-25s\n" $str
	elif [  $((count%3)) = "2" ]; then
	  	printf "%-25s%-25s\n" $str
	fi
	if [ ! $((count)) = "0" ]; then
	  echo
	fi
done
