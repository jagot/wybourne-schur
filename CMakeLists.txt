cmake_minimum_required(VERSION 3.20)
project(SCHUR VERSION 6.11 LANGUAGES C)

include(GNUInstallDirs)
include(CTest)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
  set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS Debug Release RelWithDebInfo MinSizeRel)
endif()

set(SCHUR_BUGREPORT "Franck.Butelle@lipn.univ-paris13.fr & frederic.toumazet@univ-mlv.fr")
configure_file(src/config.h.in ${CMAKE_CURRENT_BINARY_DIR}/config.h @ONLY)

# --- dependencies: GNU readline + ncurses -----------------------------------
# Homebrew's readline is keg-only on macOS (the system one is libedit), so
# look there first.
set(_hints)
if(APPLE)
  foreach(p /opt/homebrew/opt/readline /usr/local/opt/readline)
    if(EXISTS ${p})
      list(APPEND _hints ${p})
    endif()
  endforeach()
endif()
find_path(READLINE_INCLUDE_DIR readline/readline.h HINTS ${_hints} PATH_SUFFIXES include)
find_library(READLINE_LIBRARY readline HINTS ${_hints} PATH_SUFFIXES lib)
find_library(NCURSES_LIBRARY NAMES ncurses curses)
if(NOT READLINE_INCLUDE_DIR OR NOT READLINE_LIBRARY OR NOT NCURSES_LIBRARY)
  message(FATAL_ERROR
    "GNU readline and ncurses (with headers) are required.\n"
    "  Debian/Ubuntu: apt install libreadline-dev libncurses-dev\n"
    "  macOS:         brew install readline")
endif()
find_library(MATH_LIBRARY m)

# --- the program ------------------------------------------------------------
file(GLOB SCHUR_SOURCES CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/src/*.c)
list(REMOVE_ITEM SCHUR_SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/src/outerskew_inc.c) # #included by outerskew.c

add_executable(schur ${SCHUR_SOURCES})
target_include_directories(schur PRIVATE
  ${CMAKE_CURRENT_BINARY_DIR} ${CMAKE_CURRENT_SOURCE_DIR}/src ${READLINE_INCLUDE_DIR})
target_link_libraries(schur PRIVATE ${READLINE_LIBRARY} ${NCURSES_LIBRARY} ${MATH_LIBRARY})
target_compile_definitions(schur PRIVATE
  # Where `make install` puts dat/ and help/ ...
  DATADIR="${CMAKE_INSTALL_FULL_DATADIR}/schur"
  # ... and a fallback so ./build/schur works straight from the source tree.
  SCHUR_SOURCE_DIR="${CMAKE_CURRENT_SOURCE_DIR}")
# The sources rely on tentative global definitions (var.h).
target_compile_options(schur PRIVATE -fcommon -W -Wall -Wno-parentheses)

# --- install ----------------------------------------------------------------
install(TARGETS schur RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
install(DIRECTORY dat help DESTINATION ${CMAKE_INSTALL_DATADIR}/schur
        PATTERN "Makefile*" EXCLUDE PATTERN "*.sh" EXCLUDE PATTERN "help.ini" EXCLUDE)
install(FILES man/schur.1 DESTINATION ${CMAKE_INSTALL_MANDIR}/man1)
install(FILES AUTHORS COPYING ChangeLog README.md DESTINATION ${CMAKE_INSTALL_DOCDIR})

# --- tests ------------------------------------------------------------------
if(BUILD_TESTING)
  find_package(FLEX REQUIRED)
  flex_target(extract_example_lexer tests/extract_example.l
              ${CMAKE_CURRENT_BINARY_DIR}/extract_example.c)
  add_executable(extract_example ${FLEX_extract_example_lexer_OUTPUTS})
  target_compile_definitions(extract_example PRIVATE VERSION="${PROJECT_VERSION}")
  add_executable(trim tests/trim.c)

  # One test per help file that contains an example, except those whose
  # example only documents usage and cannot run standalone.
  set(_skip_help
    READFnFromDisk  # reads 'test.fn', which no example creates
  )
  file(GLOB _help_files CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/help/*)
  foreach(f IN LISTS _help_files)
    get_filename_component(name ${f} NAME)
    if(IS_DIRECTORY ${f} OR name MATCHES "^(HELP|help\\.ini|LICENSE)$" OR name MATCHES "[.~]")
      continue()
    endif()
    file(STRINGS ${f} _ex LIMIT_COUNT 1 REGEX "Example")
    if(NOT _ex)
      continue()
    endif()
    if(name IN_LIST _skip_help)
      continue()
    endif()
    add_test(NAME help.${name}
      COMMAND ${CMAKE_COMMAND} -E env SCHURLIB=${CMAKE_CURRENT_SOURCE_DIR}
        bash ${CMAKE_CURRENT_SOURCE_DIR}/tests/run_help_test.sh
        $<TARGET_FILE:schur> $<TARGET_FILE:extract_example> $<TARGET_FILE:trim> ${f})
  endforeach()

  add_test(NAME special
    COMMAND ${CMAKE_COMMAND} -E env SCHURLIB=${CMAKE_CURRENT_SOURCE_DIR}
      bash ${CMAKE_CURRENT_SOURCE_DIR}/tests/run_special_test.sh
      $<TARGET_FILE:schur> $<TARGET_FILE:trim> ${CMAKE_CURRENT_SOURCE_DIR}/tests)
endif()
