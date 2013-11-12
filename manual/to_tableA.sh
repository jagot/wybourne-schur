#!/bin/sh

cat <<THEBEGINNING
\noindent\begin{small}
\setlength\LTleft{0pt}\setlength\LTright{0pt}
\begin{longtable}{@{\extracolsep{\fill}}lll}
\caption{All the commands in \SCHUR.}\label{table:AllCommands}\cr
\hline
\cr
\endfirsthead
\multicolumn{3}{c}%
{\tablename\ \thetable{} -- continued from previous page}\cr
\hline
\cr
\endhead
THEBEGINNING

count=0;IFS=';';
prevChar='A';
while read -r abbrv reminder ; do
	let count++
	if [ ${abbrv:0:1} != $prevChar ]; then
		if [ $((count%3)) != "1" ]; then echo "\\cr"; fi
	   prevChar=${abbrv:0:1};
	   count=1;
        fi
	echo -n "{\\bf $abbrv}$reminder";
        if [ $((count%3)) = "0" ]; then
	   echo  "\\\\";
	else
	   echo -n ' & ';
	fi
done

cat <<THEEND
\end{longtable}\end{small}
THEEND
