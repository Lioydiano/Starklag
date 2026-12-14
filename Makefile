CXX := g++
CPPFLAGS += -Iinclude
CXXFLAGS += -std=c++17 -MMD -MP
LDLIBS += -lSista

ifeq ($(OS),Windows_NT)
EXEEXT := .exe
PREFIX ?= C:/Program Files/Starklag
else
EXEEXT :=
PREFIX ?= /usr/local
endif
MKDIR_P ?= mkdir -p

prefix ?= $(PREFIX)
exec_prefix ?= $(prefix)
bindir ?= $(exec_prefix)/bin
DESTDIR ?=
INSTALL ?= install

ifneq ($(OS),Windows_NT)
UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
SISTA_LIBDIR ?= /usr/local/lib
LDLIBS += -Wl,-rpath,$(SISTA_LIBDIR)
endif
endif

PROGRAMS := starklag editor
COMMON_SOURCES := $(wildcard src/common/*.cpp)
PROGRAM_SOURCES := $(foreach program,$(PROGRAMS),$(wildcard src/$(program)/*.cpp))
SOURCES := $(COMMON_SOURCES) $(PROGRAM_SOURCES)
OBJECTS := $(patsubst src/%.cpp,build/%.o,$(SOURCES))
COMMON_OBJECTS := $(patsubst src/%.cpp,build/%.o,$(COMMON_SOURCES))
DEPS := $(OBJECTS:.o=.d)
BUILD_DIRS := $(sort $(dir $(OBJECTS)))
PROGRAM_TARGETS := $(addsuffix $(EXEEXT),$(PROGRAMS))

all: $(PROGRAM_TARGETS)

build: $(BUILD_DIRS)

$(BUILD_DIRS):
	$(MKDIR_P) "$@"

build/%.o: src/%.cpp | build
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MF $(@:.o=.d) -c $< -o $@

define PROGRAM_template
$(1)_SOURCES := $$(wildcard src/$(1)/*.cpp)
$(1)_OBJECTS := $$(patsubst src/%.cpp,build/%.o,$$($(1)_SOURCES)) $$(COMMON_OBJECTS)
$(1)$(EXEEXT): $$($(1)_OBJECTS)
	$$(CXX) $$(LDFLAGS) $$^ -o $$@ $$(LDLIBS)
endef

$(foreach program,$(PROGRAMS),$(eval $(call PROGRAM_template,$(program))))

-include $(DEPS)

install: all
	$(INSTALL) -d "$(DESTDIR)$(bindir)"
	$(INSTALL) -m 755 "starklag$(EXEEXT)" "$(DESTDIR)$(bindir)/starklag$(EXEEXT)"
	$(INSTALL) -m 755 "editor$(EXEEXT)" "$(DESTDIR)$(bindir)/starklag-editor$(EXEEXT)"

uninstall:
	$(RM) "$(DESTDIR)$(bindir)/starklag$(EXEEXT)" "$(DESTDIR)$(bindir)/starklag-editor$(EXEEXT)"

clean:
	rm -f $(PROGRAM_TARGETS) $(OBJECTS) $(DEPS) build/*.o build/*.d

.PHONY: all install uninstall clean
