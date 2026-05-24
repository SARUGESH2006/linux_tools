CC = gcc

DEBUG_FLAGS = -g
RELEASE_FLAGS = -O2

CFLAGS = -Iinclude -Wall -MMD -MP

SRC = $(wildcard src/*.c)

OBJ = $(patsubst src/%.c,build/%.o,$(SRC))

COMMON_OBJ = build/utils.o

DEBUG ?= 1

ifeq ($(DEBUG),1)
CFLAGS += $(DEBUG_FLAGS)
else
CFLAGS += $(RELEASE_FLAGS)
endif

all: bin/myls bin/mycat bin/mycp

bin/myls: build/myls.o
	$(CC) $^ -o $@

bin/mycat: build/mycat.o $(COMMON_OBJ)
	$(CC) $^ -o $@

bin/mycp: build/mycp.o $(COMMON_OBJ)
	$(CC) $^ -o $@

build/%.o: src/%.c
	$(CC) $(CFLAGS) -c $< -o $@

install:
	mkdir -p bin/installed
	cp bin/myls bin/mycat bin/mycp bin/installed/

uninstall:
	rm -rf bin/installed

debug:
	$(MAKE) DEBUG=1

release:
	$(MAKE) DEBUG=0

package:
	tar -czf linux_tools.tar.gz *

clean:
	rm -rf build/*.o build/*.d bin/myls bin/mycat bin/mycp linux_tools.tar.gz

-include build/*.d

.PHONY: all clean install uninstall debug release package
