CC ?= gcc
CFLAGS ?= -Wall -Wextra -O2
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
DESTDIR ?=

# Allow preprocessor definitions to be overridden from the command line
ifneq ($(PHP),)
CFLAGS += -DPHP='"$(PHP)"'
endif

ifneq ($(SCRIPT),)
CFLAGS += -DSCRIPT='"$(SCRIPT)"'
endif

ifneq ($(SERVER_NAME),)
CFLAGS += -DSERVER_NAME='"$(SERVER_NAME)"'
endif

TARGET = occ
SRCS = occ.c

all: $(TARGET)

$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRCS)

clean:
	rm -f $(TARGET)

install: $(TARGET)
	install -d $(DESTDIR)$(BINDIR)
	install -m 4755 $(TARGET) $(DESTDIR)$(BINDIR)/$(TARGET)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(TARGET)

.PHONY: all clean install uninstall
