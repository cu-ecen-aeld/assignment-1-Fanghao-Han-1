#!/bin/bash

# writer.sh  —  usage:  ./writer.sh  <full-path-to-file>  <text-string>
#   Creates (or overwrites) the specified file with the given text.
#   Creates any missing directories along the path.

writefile="$1"
writestr="$2"

if [ -z "$writefile" ] || [ -z "$writestr" ]; then
    echo "Error: Missing argument."
    echo "Usage: $0 <file> <string>"
    exit 1
fi


# 2. Create parent directories if they don’t exist
mkdir -p "$(dirname "$writefile")"
# mkdir -p returns 0 even if dirs already exist, so we only check actual file creation.

# 3. Write content (overwrite if present) and verify
if ! printf '%s\n' "$writestr" > "$writefile"; then
    echo "Error: Could not create/write to file '$writefile'."
    exit 1
fi

exit 0
