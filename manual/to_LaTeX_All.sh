#!/bin/bash

liste=`ls ../help/* | grep -v 'Makefile' | grep -v 'HELP' |grep -v '~' \
	| grep -v 'LICENSE' | grep -v '../help/help*'` 

echo "commandTab[]={" > commandTab.h

for i in $liste ; do 
	./to_LaTeX $i
done

echo "{NULL, NULL, NULL, 0 }}" >> commandTab.h
