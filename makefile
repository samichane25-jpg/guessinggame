# makefile
#
# Peer-graded assignment: Bash, Make, Git, and GitHub
# The Unix Workbench - Johns Hopkins University
#
# Running `make` (re)builds README.md from guessinggame.sh.
# Every recipe line below is indented with a TAB character, as make requires.

README.md: guessinggame.sh
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "A small Bash guessing game written for the peer-graded assignment" >> README.md
	echo "**Bash, Make, Git, and GitHub** in _The Unix Workbench_ (Johns Hopkins University)." >> README.md
	echo "" >> README.md
	echo "The program asks how many files are in the current directory, then tells" >> README.md
	echo "you whether each guess is too high or too low until you get it right." >> README.md
	echo "" >> README.md
	echo "## Project details" >> README.md
	echo "" >> README.md
	echo "The make command was run on: $$(date)" >> README.md
	echo "" >> README.md
	echo "guessinggame.sh contains the following number of lines: $$(wc -l < guessinggame.sh)" >> README.md
	echo "" >> README.md
	echo "## How to play" >> README.md
	echo "" >> README.md
	echo '```' >> README.md
	echo "bash guessinggame.sh" >> README.md
	echo '```' >> README.md
	echo "" >> README.md
	echo "Run `make` to regenerate this file." >> README.md

# `make` with no target builds README.md.
all: README.md

.PHONY: all clean

clean:
	rm -f README.md
