all: starklag editor

starklag: starklag.cpp stats.cpp organism.cpp dna.cpp
	g++ -std=c++17 $< -o $@

editor: editor.cpp starklag.cpp stats.cpp organism.cpp dna.cpp
	g++ -std=c++17 $< -o $@

clean:
	rm -f starklag editor

.PHONY: clean all
