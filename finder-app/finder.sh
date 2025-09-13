#!/bin/sh

# finder.sh — usage: ./finder.sh  <directory>  <search-string>
#   Counts all files under <directory> (recursive) and the number of lines
#   that contain <search-string> in those files.

filesdir=$1
searchstr=$2

# 1. Parameter-check
if [ -z "$filesdir" ] || [ -z "$searchstr" ]; then
    echo "Error: Missing parameter."
    echo "Usage: $0 <directory> <search-string>"
    exit 1
fi

# 2. Directory-check
if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory or does not exist."
    exit 1
fi

# Count files (including hidden ones, excluding directories)
file_count=$(find "$filesdir" -type f | wc -l)

# Count matching lines
match_count=$(grep -r -h "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are $file_count and the number of matching lines are $match_count"
