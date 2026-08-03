#!/bin/bash

# Checks through a project for any line of code containing the provided message.
# Created 7/27/2026.
# Usage: ./check_debug_statements.sh MESSAGE [DIRECTORY], where MESSAGE is required and DIRECTORY is optional (default: ".")
# -------------------------------------------------------------------
# I often find myself writing debug statements and forgetting to delete them until later, at which point it becomes a pain to handle.
# So, this script runs `grep` on every file in a project with the provided message, using grep's `-R` option to recursively check files.

# Check for the right amount of arguments (at least 1 for the message)
if (( $# < 1 )); then
	>&2 echo "Error: Need more arguments"
	>&2 echo "Usage: $0 MESSAGE [DIRECTORY]"
	exit 1
fi

# Also check for a help flag, print a usage message if needed.
if [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
	echo "Usage: $0 MESSAGE [DIRECTORY]"
	exit 0
fi

# Message to search for, given by the (required) first argument
MSG="$1"

# Directory to search through (ideally, a `src/` directory).
DIR="."

# Check if another argument was provided.
# if so, set the path to the provided directory.
if [ ! -z "$2" ]; then
	DIR="$2" # Given directory
fi

# Now search through with `grep -R` in the given directory. Store the result in a variable.
# Note: --color=always ensures that `grep` will keep its color formatting, even when going to a string variable. `-I` ignores binary files.
ANS="$(grep --color=always -I -R "$MSG" "$DIR")"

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
