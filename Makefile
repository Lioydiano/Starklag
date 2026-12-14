all: starklag editor

starklag: starklag.o
	g++ -std=c++17 $< -o $@ -lSista

starklag.o: starklag.cpp stats.cpp organism.cpp dna.cpp
	g++ -std=c++17 -c $< -o $@

editor: editor.o
	g++ -std=c++17 $< -o $@ -lSista

editor.o: editor.cpp starklag.cpp stats.cpp organism.cpp dna.cpp
	g++ -std=c++17 -c $< -o $@

clean:
	rm -f starklag starklag.o
	rm -f editor editor.o

.PHONY: clean all
