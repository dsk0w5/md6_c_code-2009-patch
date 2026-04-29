# Makefile for the MD6 reference implementation
# Targets:
#   all       - build the md6sum executable and the libmd6.a static library
#   libmd6.a  - static library containing the MD6 hash core
#   md6sum    - command-line hashing utility (like md5sum / sha256sum)
#   clean     - remove all generated files

CC      = gcc
CFLAGS  = -O2 -Wall -std=gnu99 -fcommon
LDFLAGS =

# Headers that every translation unit depends on
HEADERS = md6.h md6_nist.h

# Core library sources / objects
LIB_SRCS = md6_compress.c md6_mode.c md6_nist.c
LIB_OBJS = $(LIB_SRCS:.c=.o)

# Executable
BIN      = md6sum
BIN_SRCS = md6sum.c
BIN_OBJS = $(BIN_SRCS:.c=.o)

.PHONY: all clean

all: $(BIN) libmd6.a

# Link the md6sum executable
$(BIN): $(BIN_OBJS) $(LIB_OBJS)
	$(CC) $(LDFLAGS) -o $@ $^

# Build the static library
libmd6.a: $(LIB_OBJS)
	$(AR) rcs $@ $^

# Generic compilation rule
%.o: %.c $(HEADERS)
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	$(RM) $(LIB_OBJS) $(BIN_OBJS) $(BIN) libmd6.a
