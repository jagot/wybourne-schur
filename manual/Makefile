SOURCESLATEX=schur_manual.tex schur_mandef.tex schur_man9.tex schur_man1.tex schur_man2.tex schur_man3.tex schur_man4.tex schur_man5.tex schur_man6.tex schur_man7.tex schur_man8.tex schur_mana.tex schur_manb.tex schur_mand.tex schur_manf.tex helpFilesLaTeX.tex schur_tableA.tex

all: schur_manual.pdf
distdir : all

#AllCommandsLaTeX.tex : ../help/HELP ListAllCommandsLaTeX.sh
#	./ListAllCommandsLaTeX.sh > AllCommandsLaTeX.tex
#
to_LaTeX.c : to_LaTeX.l
	flex -oto_LaTeX.c to_LaTeX.l

to_LaTeX : to_LaTeX.c
	${CC} -Wall -O2 to_LaTeX.c -o to_LaTeX

# to_LaTex_All.sh generate listCommands.txt
helpFilesLaTeX.tex listCommands.txt : ../help/[A-Z]* to_LaTeX to_LaTeX_All.sh
	$(RM) listCommands.txt
	./to_LaTeX_All.sh > helpFilesLaTeX.tex

schur_tableA.tex : listCommands.txt
	./to_tableA.sh < listCommands.txt > schur_tableA.tex

schur_manual.ind : ${SOURCESLATEX} schur_manual.idx
	makeindex schur_manual.idx

schur_manual.idx : ${SOURCESLATEX}
	pdflatex schur_manual.tex

schur_manual.pdf : ${SOURCESLATEX} schur_manual.ind
	pdflatex schur_manual.tex
	pdflatex schur_manual.tex

distclean clean :
	rm -f *.dvi *.log *.aux *.out *.ilg *.idx *.ind helpFiles.tex helpFilesLaTeX.tex to_tex to_LaTeX listCommands.txt schur_tableA.tex

