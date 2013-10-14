#  SCHUR -  an interactive program for calculating properties of Lie
#  groups and symmetric functions.
#  Copyright (C) 2006  Franck BUTELLE, Frédéric Toumazet
#
#  SCHUR is free software; you can redistribute it and/or modify it
#  under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.
#
#  SCHUR is distributed in the hope that it will be useful, but
#  WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with SCHUR; if not, write to the Free Software Foundation,
#  Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA

#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.

AC_PREREQ(2.59)
AC_INIT(SCHUR, 6.09, Franck.Butelle@lipn.univ-paris13.fr & toumazet@univ-mlv.fr)
AC_CONFIG_HEADER([config.h])

# Checks for programs.
#define ac_cv_prog_cc_c99
AC_PROG_CC_C99
AC_USE_SYSTEM_EXTENSIONS(_GNU_SOURCE)

# for automake (tests validation checks)
AC_CHECK_PROGS(LEX, flex lex, "./missing flex")
AC_PROG_LEX

# Checks for libraries.
AC_CHECK_LIB(m,sqrt)
# AC_CHECK_LIB(ncurses, initscr)

AC_ARG_WITH([readline],
   [AS_HELP_STRING([--without-readline],
   [disable support for readline: no history, no command completion])],
   [],
   [with_readline=yes])

LIBREADLINE=
AS_IF([test "x$with_readline" != xno],
   [AC_CHECK_LIB([readline], [main],
	[AC_SUBST([LIBREADLINE], ["-lreadline -lncurses"]) 
	 AC_DEFINE([HAVE_LIBREADLINE], [1], [Define if you have libreadline])
	 AC_CHECK_HEADERS(readline/history.h readline/readline.h,[],
                 AC_MSG_FAILURE([Sorry readline needed (sometimes known as
                               librealine-devel) use --without-readline to disable]))
	],
	[AC_MSG_FAILURE([readline test failed (--without-readline to disable)]) 
		AC_DEFINE([HAVE_LIBREADLINE], [0], [No readline])
	],
        [])
   ])


# Checks for header files.
AC_HEADER_STDC
AC_CHECK_HEADERS([malloc.h stdlib.h string.h unistd.h strings.h values.h stdarg.h getopt.h])

# Checks for typedefs, structures, and compiler characteristics.
AC_C_CONST
AC_HEADER_STDBOOL
AC_TYPE_SIZE_T

# Checks for library functions.
AC_FUNC_ERROR_AT_LINE
AC_FUNC_MALLOC
AC_FUNC_REALLOC
AC_CHECK_FUNCS([strerror strstr strncmp strncasecmp vfprintf])

AC_MSG_CHECKING(for -fnested-functions)
AC_COMPILE_IFELSE(
  dnl Prototype needed due to http://gcc.gnu.org/bugzilla/show_bug.cgi?id=36774
  [AC_LANG_PROGRAM([], [auto void foo(void); void foo(void) {}])],
  AC_MSG_RESULT(no)
  [AST_NESTED_FUNCTIONS=],
  AC_MSG_RESULT(required)
  [AST_NESTED_FUNCTIONS=-fnested-functions]
)

AC_SUBST(AST_NESTED_FUNCTIONS)

AC_CONFIG_FILES([schur.iss
		 schur.spec 
		 schur.doxygen
		 Makefile
		 src/Makefile
		 dat/Makefile
		 help/Makefile
		 tests/Makefile
		 ])
AC_SUBST(CFLAGS,["-g -O3"])

AC_CANONICAL_BUILD

AC_CONFIG_COMMANDS([default],[
	echo "***************************************"
	echo "Configuration of SCHUR is now complete."
	echo ""
	echo "You may type  make check   for tests"
	echo "***************************************"
	echo ""
	],[])
AM_INIT_AUTOMAKE([foreign])
AC_OUTPUT
