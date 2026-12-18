#!/bin/bash

DIR=$1

if [ "$DIR" == "-d" ]; then
    if [ -z "$2" ]; then
        echo "Error: No number specified after -d option." >&2
        echo "Usage: $0 -d <number>" >&2
        exit 1
    elif [[ ! "$2" =~ ^[0-9]+$ ]]; then
        echo "Error: Invalid number specified after -d option." >&2
        echo "Usage: $0 -d <number>" >&2
        exit 1
    fi
    if [ ! -d ~/log-archives ]; then
        echo "Error: Directory ~/log-archives does not exist." >&2
        exit 1
    fi
    find ~/log-archives -type f -name "logs_archive_*.tar.gz" -mtime +$2 -delete
    echo "Deleted logs archives older than the last $2 days."
    exit 0
fi


if [ -z "$DIR" ]; then
    echo "Error: No directory specified." >&2
    echo "Usage: $0 <directory>" >&2
    exit 1
fi

if [ ! -d "$DIR" ]; then
    echo "Error: Directory $DIR does not exist." >&2
    echo "Usage: $0 <directory>" >&2
    exit 1
fi


echo "Archiving logs from directory: $DIR"

TIMESTAMP=$(date +%Y%m%d_%H%M%S)

mkdir -p ~/log-archives

tar -czf ~/log-archives/logs_archive_${TIMESTAMP}.tar.gz "$DIR"
if [ $? -ne 0 ]; then
    echo "Error: Failed to create logs archive." >&2
    exit 1
fi
echo "Logs archive created: logs_archive_${TIMESTAMP}.tar.gz"

STATEMENT="Logs archive: logs_archive_${TIMESTAMP}.tar.gz moved to ~/log-archives"
echo "$STATEMENT"
echo "$STATEMENT" >> ~/log-archives/archive_log.txt

exit 0