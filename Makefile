AS      ?= as
LD      ?= ld
PREFIX  ?= /usr/local
BINDIR  ?= $(PREFIX)/bin
MANDIR  ?= $(PREFIX)/share/man/man1
VERSION ?= dev

SRCS = src/main.s \
       src/constants.s \
       src/strings.s \
       src/io.s \
       src/codegen.s \
       src/f64_literal.s \
       src/symtab.s \
       src/structs.s \
       src/protocols.s \
       src/modules.s \
       src/lexer.s \
       src/parser.s \
       src/runtime_emit.s

LIBS = lib/io.bhai \
       lib/paath.bhai \
       lib/soochi.bhai \
       lib/katara.bhai \
       lib/naksha.bhai \
       lib/samuh.bhai \
       lib/jaal.bhai \
       lib/tcp.bhai \
       lib/udp.bhai \
       lib/prakriya.bhai \
       lib/dns.bhai \
       lib/tls.bhai \
       lib/json.bhai \
       lib/krypto.bhai \
       lib/dhaga.bhai

TARGET = bhaic

all: $(TARGET)
	@echo "Build complete: $(TARGET) (pure x86-64 assembly Bhailang compiler)"

$(TARGET): $(SRCS) $(LIBS)
	$(AS) src/main.s -o bhaic.o
	$(LD) bhaic.o -o $(TARGET)
	rm -f bhaic.o

test: $(TARGET)
	./test.sh

# Build the release artifacts under dist/. The same script is used by the
# GitHub release workflow.
dist: $(TARGET)
	./scripts/package-release.sh "$(VERSION)"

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
	rm -rf dist build

.PHONY: all test docs dist install install-man uninstall clean
