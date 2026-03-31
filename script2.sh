#!/bin/bash

PACKAGE="git"

echo "Checking package: $PACKAGE"

if dpkg -l | grep -w $PACKAGE > /dev/null
then
    echo "$PACKAGE is installed"
    dpkg -l | grep -w $PACKAGE
else
    echo "$PACKAGE is NOT installed"
fi

echo ""
echo "Description:"

case $PACKAGE in
    git) echo "Git: a distributed version control system used by developers worldwide" ;;
    python3) echo "Python: a popular programming language" ;;
    vlc) echo "VLC: a multimedia player" ;;
    apache2) echo "Apache: a web server" ;;
    *) echo "No description available" ;;
esac
