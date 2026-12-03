# Brian G. Wybourne's SCHUR

Mirror of the [SourceForge
distribution](https://schur.sourceforge.net), with most binary files
stripped from the commit history.

[Original README.txt](README.txt)

## Building

Requirements: a C compiler, CMake ≥ 3.20, Ninja, GNU readline and ncurses
(with headers), and `flex` (tests only).

    # Debian/Ubuntu
    sudo apt install build-essential cmake ninja-build libreadline-dev libncurses-dev flex
    # macOS (system readline is libedit, so install the GNU one)
    brew install cmake ninja readline flex

    cmake --preset default          # Ninja, Release, in ./build
    cmake --build --preset default
    ctest --preset default          # ~190 tests, extracted from the help files

## Running

Straight from the source tree, from any directory:

    ./build/schur

Data (`dat/`, `help/`) is looked up in `$SCHURLIB`, then the install location,
then the source directory the binary was built from.

To install:

    cmake --install build --prefix ~/.local

The install location is fixed at configure time, so pass the same prefix to
`cmake --preset default -DCMAKE_INSTALL_PREFIX=...` if you want a relocated
install to find its data without `SCHURLIB`.

`help/HELP` (the command index) is a checked-in file; regenerate it with
`help/helpFilesList.sh > help/HELP` after adding a help file.
