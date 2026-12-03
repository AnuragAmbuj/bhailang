AS      ?= as
LD      ?= ld
PREFIX  ?= /usr/local
BINDIR  ?= $(PREFIX)/bin
MANDIR  ?= $(PREFIX)/share/man/man1

SRCS = src/main.s \
       src/constants.s \
       src/strings.s \
       src/io.s \
       src/codegen.s \
       src/symtab.s \
       src/lexer.s \
       src/parser.s \
       src/runtime_emit.s

TARGET = bhaic

all: $(TARGET)
	@echo "Build complete: $(TARGET) (pure x86-64 assembly Bhailang compiler)"

$(TARGET): $(SRCS)
	$(AS) src/main.s -o bhaic.o
	$(LD) bhaic.o -o $(TARGET)
	rm -f bhaic.o

test: $(TARGET)
	./test.sh

# Regenerate the static documentation site under docs/ from docs/src/*.md.
# Requires Node.js and: npm install --prefix scripts
docs:
	node scripts/build-docs.mjs

install: $(TARGET)
	install -d "$(DESTDIR)$(BINDIR)"
	install -m 755 $(TARGET) "$(DESTDIR)$(BINDIR)/$(TARGET)"
	install -d "$(DESTDIR)$(MANDIR)"
	install -m 644 man/bhaic.1 "$(DESTDIR)$(MANDIR)/bhaic.1"

install-man:
	install -d "$(DESTDIR)$(MANDIR)"
	install -m 644 man/bhaic.1 "$(DESTDIR)$(MANDIR)/bhaic.1"

uninstall:
	rm -f "$(DESTDIR)$(BINDIR)/$(TARGET)"
	rm -f "$(DESTDIR)$(MANDIR)/bhaic.1"

clean:
	rm -f $(TARGET) bhaic.o .__bhaic_tmp.* a.out out.s

.PHONY: all test docs install install-man uninstall clean
