SUBDIRS=src dat help tests 

EXTRA_DIST=manual/schur_manual.pdf readme.html readme_files help/HELP debian/schur.1

man_MANS = debian/schur.1

dist-hook: manual/schur_manual.pdf
	$(RM) -rf $(distdir)/help/.svn 
	$(RM) -rf $(distdir)/readme_files/.svn 
	$(RM) -rf $(distdir)/dat/.svn

manual/schur_manual.pdf:
	cd manual; sed -e 's/VERSION/'$(VERSION)'/' schur_manf.tex.in > schur_manf.tex ; make all; cd ..

#doxygen documentation	
documentation:
	mkdir Doxygen
	doxygen schur.doxygen

RPMTOPDIR= ~/tmp/rpm
rpm: dist
	mkdir -p $(RPMTOPDIR)/BUILD
	mkdir -p $(RPMTOPDIR)/RPMS
	mkdir -p $(RPMTOPDIR)/SOURCES
	mkdir -p $(RPMTOPDIR)/SPECS
	mkdir -p $(RPMTOPDIR)/SRPMS
	cp $(distdir).tar.gz $(RPMTOPDIR)/SOURCES
	cp schur.spec $(RPMTOPDIR)/SPECS
	rpmbuild -ba --sign $(RPMTOPDIR)/SPECS/schur.spec
	mv $(RPMTOPDIR)/RPMS/`arch`/*.rpm ..
	$(RM) -rf $(RPMTOPDIR)/

deb: 
	cd debian ; #sed -e 's/VERSION/'$(VERSION)'/' control.in > control ;\
	sed -e 's/VERSION/'$(VERSION)'/' changelog.in > changelog ; cd ..
	EMAIL=franck.butelle@lipn.fr dch "new version"
	dpkg-buildpackage -rfakeroot -sgpg 

# Creation of a windows installer for SCHUR
# needs cygwin and InnoSetup 5 
INNOSETUP=/cygdrive/c/Program\ Files/Inno\ Setup\ 5/ISCC
DESTDIR=/cygdrive/c/__tmp_SCHUR
windows:
	$(RM) -rf $(DESTDIR) 2>/dev/null
	mkdir -p $(DESTDIR)/doc
	mkdir -p $(DESTDIR)/usr/share/terminfo
	./configure --prefix="$(DESTDIR)"
	make clean
	make manual/schur_manual.pdf
	make install
	cp Windows/*.dll $(DESTDIR)/bin
	cp manual/schur_manual.pdf $(DESTDIR)/doc
	cp AUTHORS       $(DESTDIR)/doc/Authors.txt
	cp help/LICENSE  $(DESTDIR)/doc/License.txt
	cp Changelog     $(DESTDIR)/doc/Changelog.txt
	cp -a /usr/share/terminfo/* $(DESTDIR)/usr/share/terminfo
	cp Windows/schur.ico schur.iss $(DESTDIR)
	cd $(DESTDIR)
	$(INNOSETUP) schur.iss
	mv $(DESTDIR)/public/SCHUR*.exe /
	cd /
	$(RM) -rf $(DESTDIR)


# Creation of an OS X installer for SCHUR
# Make two directories, one for compiling (osxbuild) and one for gathering all files (OSXDIST)
# Get directory of this file.
#DIR="$( cd "$( dirname "$0" )" && pwd )"
DIR=$(CURDIR)
OSXDIST=osxdist
osx:
	$(RM) -rf osxbuild 2> /dev/null
	$(RM) -rf $(OSXDIST) 2> /dev/null
	mkdir osxbuild
	mkdir $(OSXDIST)
	./configure --prefix="$(DIR)/osxbuild" CC='gcc -mmacosx-version-min=10.4'
	make clean
	make install
	make manual/schur_manual.pdf
	pkgbuild --root osxbuild/ --identifier Schur --version $(VERSION) --install-location /usr/local $(OSXDIST)/SchurInstaller.pkg
	cp manual/schur_manual.pdf $(OSXDIST)/SchurManual.pdf
	cp AUTHORS      $(OSXDIST)/Authors.txt
	cp help/LICENSE $(OSXDIST)/License.txt
	cp ChangeLog    $(OSXDIST)/ChangeLog.txt
	echo "After running SchurInstaller.pkg, you can run Schur from the command line in the terminal by typing 'schur'." > $(OSXDIST)/Install.txt
	hdiutil create -volname Schur -srcfolder $(OSXDIST) -ov -format UDZO schur.$(VERSION).dmg
