CC = clang
SRC = main.c
BIN = run
CFLAGS = -std=c11 -ggdb -Wall -Wextra 
DEBUG = -O0 -fsanitize=address
LINKS = -lm -lraylib
NIX-RECIPE = build/build.nix

.PHONY = all
all: nix-shell

experimental:
	nix-shell -p $(NIX-RECIPE)

nix-shell:
	nix-shell $(NIX-RECIPE) --run "make no-debug"

no-debug:
	$(CC) $(CFLAGS) -o $(BIN) $(SRC) $(LINKS)

debug:
	$(CC) $(CFLAGS) $(DEBUG) -o $(BIN) $(SRC) $(LINKS)

exec:
	./$(BIN) #$(DEF_IMG)

w-exec:
	labwc --session "env DISPLAY=:0 ./$(BIN)"

clear:
	clear
