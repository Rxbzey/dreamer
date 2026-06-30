GBDK_HOME ?= /opt/gbdk
LCC := $(GBDK_HOME)/bin/lcc

ROM := build/aldea_gbc.gbc
SOURCES := $(shell find src -name '*.c' | sort)
OBJECTS := $(SOURCES:.c=.o)

CFLAGS := -I./src -Wa-l -Wl-m -Wl-j
ROMFLAGS := -Wm-yC -Wm-yn"ALDEA GBC"

.PHONY: all clean

all: $(ROM)

$(ROM): $(OBJECTS)
	mkdir -p build
	$(LCC) $(ROMFLAGS) -o $@ $(OBJECTS)

%.o: %.c
	$(LCC) $(CFLAGS) -c -o $@ $<

clean:
	rm -rf build $(OBJECTS) $(OBJECTS:.o=.lst) $(OBJECTS:.o=.asm) $(OBJECTS:.o=.sym)
