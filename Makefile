# Usage: make run DAY=3 | make example DAY=3 | make fetch [DAY=3] | make watch[-example] DAY=3 | make all
DAY ?= $(shell TZ=America/New_York date +%-d)
D2  := $(shell printf %02d $(DAY))
RUN := cabal run -v0 aoc --

.PHONY: build run time example fetch watch watch-example all

build:
	cabal build -v1

run:
	$(RUN) -d $(DAY)

time:
	$(RUN) -d $(DAY) -t

# Paste the puzzle's example into input/DayXX.example.txt
example:
	$(RUN) -d $(DAY) -v -i input/Day$(D2).example.txt

fetch:
	scripts/fetch.sh $(DAY)

# Recompile + rerun on every save (ghcid over a multi-component repl, so src/ edits reload).
# --warnings: still run when there are only warnings (e.g. a missing signature)
REPL  := cabal repl -v0 --enable-multi-repl exe:aoc lib:aoc2026
RUNIN  = Main.performDay (Main.Options (Main.OneDay $(DAY) $(1)) Program.RunDay.Timings)

watch:
	ghcid --warnings -c "$(REPL)" -T "$(call RUNIN,Nothing)"

watch-example:
	ghcid --warnings -c "$(REPL)" -T "$(call RUNIN,(Just \"input/Day$(D2).example.txt\"))"

all:
	$(RUN) --all-days -t
