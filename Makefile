CXX := g++
CPPFLAGS += -Iinclude
CXXFLAGS += -std=c++17 -MMD -MP
LDLIBS += -lSista

UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
SISTA_LIBDIR ?= /usr/local/lib
LDLIBS += -Wl,-rpath,$(SISTA_LIBDIR)
endif

OBJECTS := build/starklag.o build/editor.o
DEPS := $(OBJECTS:.o=.d)

all: starklag editor

build:
	mkdir -p build

build/%.o: src/%.cpp | build
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MF $(@:.o=.d) -c $< -o $@

starklag: build/starklag.o
	$(CXX) $(LDFLAGS) $^ -o $@ $(LDLIBS)

editor: build/editor.o
	$(CXX) $(LDFLAGS) $^ -o $@ $(LDLIBS)

-include $(DEPS)

clean:
	rm -rf build
	rm -f starklag editor

.PHONY: clean all
