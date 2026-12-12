
all: README.md

README.md: guessinggame.sh makefile FORCE
	@timestamp=$$(date '+%Y-%m-%d %H:%M:%S %Z'); \
	lines=$$(wc -l < guessinggame.sh); \
	printf '# Guessing Game\n\n' > README.md; \
	printf '## Project Information\n\n' >> README.md; \
	printf '**Date and time of make execution:** %s\n\n' "$$timestamp" >> README.md; \
	printf '**Number of lines in guessinggame.sh:** %s\n\n' "$$lines" >> README.md; \
	printf '## Description\n\nA Bash program that challenges users to guess the number of regular files in the current directory.\n\n' >> README.md; \
	printf '## How to Run\n\nExecute the following command in your terminal:\n\n```bash\nbash guessinggame.sh\n```\n' >> README.md

.PHONY: all FORCE