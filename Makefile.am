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
