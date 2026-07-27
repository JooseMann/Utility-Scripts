#!/bin/bash

# Checks through a project for any line of code containing "DEBUG".
# Created 7/27/2026.
# -------------------------------------------------------------------
# I often find myself writing debug statements (which I mark with "DEBUG") and forgetting to delete them until later, at which point it becomes a pain to handle.
# So, this script runs `grep DEBUG` on every file in a project, using grep's `-R` option to recursively check files.
	
# Directory to search through (ideally, a `src/` directory).
DIR=""

# Check if an argument was provided (the body executes if not).
# If not, set the path to the current directory.
if [ -z "$1" ]; then
	DIR="." # Current directory
else
	DIR="$1" # Given directory
fi

# Now search through with `grep -R` in the given directory. Store the result in a variable.
# Note: --color=always ensures that `grep` will keep its color formatting, even when going to a string variable. `-I` ignores binary files.
ANS="$(grep --color=always -I -R "DEBUG" "$DIR")"

# Check if there's any output in $ANS. If not, then we are done.
if [ -z "$ANS" ]; then
	echo "No debug statements found."
	exit 0
fi

# Otherwise, output the result, using -e to keep our color formatting
echo -e "$ANS"

# Get the number of newlines in our answer (corresponding to the number of debug statements)
NEWLINES="$(echo "${ANS}" | wc -l)"

# Now print out the number of debug statements.
# Use ANSI codes to print this as blue and bold.
echo -e "\nFound \033[34;1m${NEWLINES} debug statements\033[0m."
