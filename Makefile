all: starklag editor

UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
SISTA_LIBDIR ?= /usr/local/lib
SISTA_RPATH = -Wl,-rpath,$(SISTA_LIBDIR)
endif

starklag: starklag.o
	g++ -std=c++17 $< -o $@ -lSista $(SISTA_RPATH)

starklag.o: starklag.cpp stats.cpp organism.cpp dna.cpp
	g++ -std=c++17 -c $< -o $@

editor: editor.o
	g++ -std=c++17 $< -o $@ -lSista $(SISTA_RPATH)

editor.o: editor.cpp starklag.cpp stats.cpp organism.cpp dna.cpp
	g++ -std=c++17 -c $< -o $@

clean:
	rm -f starklag starklag.o
	rm -f editor editor.o

.PHONY: clean all
