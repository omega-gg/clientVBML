#!/bin/sh
set -e

#--------------------------------------------------------------------------------------------------
# Settings
#--------------------------------------------------------------------------------------------------

target="clientVBML"

Sky="../Sky"

external="../3rdparty"

#--------------------------------------------------------------------------------------------------
# environment

compiler_win="mingw"

qt="qt6"

#--------------------------------------------------------------------------------------------------
# Syntax
#--------------------------------------------------------------------------------------------------

if [ $# != 1 -a $# != 2 ] \
   || \
   [ $1 != "win32" -a $1 != "win64" -a $1 != "macOS" -a $1 != "linux" -a $1 != "android" ] \
   || \
   [ $# = 2 -a "$2" != "clean" ]; then

    echo "Usage: configure <win32 | win64 | macOS | linux | android> [clean]"

    exit 1
fi

#--------------------------------------------------------------------------------------------------
# Configuration
#--------------------------------------------------------------------------------------------------

external="$external/$1"

if [ $1 = "win32" -o $1 = "win64" ]; then

    os="windows"

    compiler="$compiler_win"
else
    os="default"

    compiler="default"
fi

deploy="$Sky/deploy"

#--------------------------------------------------------------------------------------------------
# Clean
#--------------------------------------------------------------------------------------------------

echo "CLEANING"

rm -rf bin/*
touch  bin/.gitignore

# NOTE: We have to remove the folder to delete .qmake.stash.
rm -rf build
mkdir  build
touch  build/.gitignore

if [ "$2" = "clean" ]; then

    exit 0
fi

#--------------------------------------------------------------------------------------------------
# MinGW
#--------------------------------------------------------------------------------------------------

echo "CONFIGURING $target"
echo "----------------------"

if [ $compiler = "mingw" ]; then

    echo "COPYING MinGW"

    cp "$deploy"/libgcc_s_*-1.dll    bin
    cp "$deploy"/libstdc++-6.dll     bin
    cp "$deploy"/libwinpthread-1.dll bin
fi

#--------------------------------------------------------------------------------------------------
# SSL
#--------------------------------------------------------------------------------------------------

if [ $os = "windows" ]; then

    echo "COPYING SSL"

    if [ $qt = "qt4" ]; then

        cp "$deploy"/libeay32.dll bin
        cp "$deploy"/ssleay32.dll bin
    else
        cp "$deploy"/libssl*.dll    bin
        cp "$deploy"/libcrypto*.dll bin
    fi
fi

#--------------------------------------------------------------------------------------------------
# WebView
#--------------------------------------------------------------------------------------------------

if [ $compiler = "mingw" -a $qt = "qt6" ]; then

    echo "COPYING WebView"

    cp -r "$deploy"/webview bin

    cp "$deploy"/WebView2Loader.dll bin
fi

echo "----------------------"
