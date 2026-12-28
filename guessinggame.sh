#!/usr/bin/env bash
#
# guessinggame.sh
#
# Peer-graded assignment: Bash, Make, Git, and GitHub
# The Unix Workbench - Johns Hopkins University
#
# Repeatedly prompts the user to guess how many files are in the current
# directory, telling them "too high" or "too low" each time, until they
# guess the correct number. Then congratulates them and exits.

set -u

count_files() {
    # -A lists everything except the . and .. entries, -1 one per line.
    # wc -l therefore counts entries in the current directory.
    ls -A1 | wc -l
}

target=$(count_files)
attempts=0

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"
echo "Type a whole number and press Enter. (Ctrl+C to quit.)"
echo

while true; do
    read -r -p "Your guess: " guess
    attempts=$((attempts + 1))

    # Reject anything that is not a non-negative integer.
    if ! [[ $guess =~ ^[0-9]+$ ]]; then
        echo "  '$guess' is not a whole number. Try again."
        continue
    fi

    if (( guess < target )); then
        echo "  Too low. Try again."
    elif (( guess > target )); then
        echo "  Too high. Try again."
    else
        echo
        echo "Correct! There are $target files here."
        echo "It took you $attempts guess(es). Nice work."
        break
    fi
done
