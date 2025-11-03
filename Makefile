# Minimal Makefile for 3DS C++ Homebrew using devkitARM + libctru

DEVKITPRO ?= /opt/devkitpro
DEVKITARM ?= $(DEVKITPRO)/devkitARM
CTRULIB   ?= $(DEVKITPRO)/libctru

PREFIX   := $(DEVKITARM)/bin/arm-none-eabi-
CXX      := $(PREFIX)g++
CC       := $(PREFIX)gcc
OBJCOPY  := $(PREFIX)objcopy

ARCH     := -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft

CXXFLAGS := -O2 -Wall $(ARCH) -std=gnu++11 -fno-rtti -fno-exceptions \
            -I$(CTRULIB)/include -D__3DS__
CFLAGS   := -O2 -Wall $(ARCH) -I$(CTRULIB)/include -D__3DS__

LDFLAGS  := -specs=3dsx.specs -g $(ARCH) -L$(CTRULIB)/lib -lctru -lm

TARGET   := main
OBJS     := main.o

all: $(TARGET).3dsx

$(TARGET).3dsx: $(TARGET).elf
	3dsxtool $< $@

$(TARGET).elf: $(OBJS)
	$(CXX) $(OBJS) -o $@ $(LDFLAGS)

%.o: %.cpp
	$(CXX) -c $< -o $@ $(CXXFLAGS)

%.o: %.c
	$(CC) -c $< -o $@ $(CFLAGS)

clean:
	rm -f $(OBJS) $(TARGET).elf $(TARGET).3dsx

