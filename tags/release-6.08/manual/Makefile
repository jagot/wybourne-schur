all: schur_manual.pdf
distdir : all

SOURCES=manual.tex mandef.tex man0.tex man1.tex man2.tex man3.tex man4.tex man5.tex man6.tex man7.tex man8.tex mana.tex manb.tex mand.tex manf.tex AllCommands.tex helpFiles.tex
SOURCESLATEX=schur_manual.tex schur_mandef.tex schur_man9.tex schur_man1.tex schur_man2.tex schur_man3.tex schur_man4.tex schur_man5.tex schur_man6.tex schur_man7.tex schur_man8.tex schur_mana.tex schur_manb.tex schur_mand.tex schur_manf.tex AllCommandsLaTeX.tex helpFilesLaTeX.tex

#manf.tex: manf-in.tex
#	sed -e s/@VERSION@/${VERSION//_/ }/ < manf-in.tex > manf.tex

AllCommands.tex : ../help/HELP ListAllCommands.sh
	./ListAllCommands.sh > AllCommands.tex
AllCommandsLaTeX.tex : ../help/HELP ListAllCommandsLaTeX.sh
	./ListAllCommandsLaTeX.sh > AllCommandsLaTeX.tex
to_tex.c : to_tex.l
	flex -oto_tex.c to_tex.l
to_LaTeX.c : to_LaTeX.l
	flex -oto_LaTeX.c to_LaTeX.l

to_tex : to_tex.c
	${CC} -Wall -O2 to_tex.c -o to_tex
to_LaTeX : to_LaTeX.c
	${CC} -Wall -O2 to_LaTeX.c -o to_LaTeX

helpFiles.tex : ../help/* to_tex to_texAll.sh
	./to_texAll.sh > helpFiles.tex
helpFilesLaTeX.tex : ../help/[A-Z]* to_LaTeX to_LaTeX_All.sh
	./to_LaTeX_All.sh > helpFilesLaTeX.tex

#schur_manual.dvi : ${SOURCESLATEX} schur_manual.ind
#	latex schur_manual.tex

schur_manual.ind : ${SOURCESLATEX} schur_manual.idx
	makeindex schur_manual.idx

schur_manual.idx : ${SOURCESLATEX}
	pdflatex schur_manual.tex

schur_manual.pdf : ${SOURCESLATEX} schur_manual.ind
	pdflatex schur_manual.tex
	pdflatex schur_manual.tex
	pdflatex schur_manual.tex

#manual.pdf : helpFiles.tex ${SOURCES}
#	pdftex manual.tex 
distclean clean :
	rm -f *.dvi *.log *.aux *.out *.ilg *.idx *.ind helpFiles.tex helpFilesLaTeX.tex to_tex to_LaTeX AllCommands.tex AllCommandsLaTeX.tex

