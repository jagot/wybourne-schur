#!/bin/sh

cd ../help
echo '\settabs3\columns'

for i in  A B C D E F G H I J K L M N O P Q R S T U V W X Y Z; do
	let count=0
	temp=`ls $i* 2>/dev/NULL |grep -v Makefile |grep -v '~'`
	str=""
	for j in $temp; do
	   str="${str} "`echo $j | sed -e 's/_/|_|/g'` 
	   let count++
	   if [ $((count%3)) = "0" ]; then
	   	printf "\+%s&%s&%s\cr\n" $str
		str=""
	   fi
	done
	if [  $((count%3)) = "1" ]; then
		printf "\+%s\cr\n" $str
	elif [  $((count%3)) = "2" ]; then
	  	printf "\+%s&%s\cr\n" $str
	fi
	if [ ! $((count)) = "0" ]; then
	   echo '\+\cr'
	fi
done
