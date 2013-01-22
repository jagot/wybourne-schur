#!/bin/bash

liste=`ls ../help/* | grep -v 'Makefile' | grep -v 'HELP' |grep -v '~' \
	| grep -v 'LICENSE' | grep -v '../help/help*'` 

for i in $liste ; do 
	./to_tex $i
done
