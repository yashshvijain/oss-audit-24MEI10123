#!/bin/bash

echo "===== Directory Audit Report ====="

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

for DIR in "${DIRS[@]}"
do
    if [ -d "$DIR" ]
    then
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)

        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR does not exist"
    fi
done

echo ""
echo "Checking Git config directory:"

CONFIG="/etc/gitconfig"

if [ -f "$CONFIG" ]
then
    ls -l $CONFIG
else
    echo "Git config file not found"
fi
