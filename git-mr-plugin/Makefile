PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
BASH_COMPLETION_DIR ?= $(PREFIX)/share/bash-completion/completions
ZSH_COMPLETION_DIR ?= $(PREFIX)/share/zsh/site-functions
FISH_COMPLETION_DIR ?= $(PREFIX)/share/fish/vendor_completions.d
LOCAL_PREFIX ?= $(HOME)/.local

.PHONY: install install-user uninstall uninstall-user

install:
	install -Dm755 bin/git-mr $(DESTDIR)$(BINDIR)/git-mr
	install -Dm644 completions/git-mr.bash $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr
	install -Dm644 completions/_git-mr $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr
	install -Dm644 completions/git-mr.fish $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish

install-user:
	$(MAKE) install PREFIX=$(LOCAL_PREFIX)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/git-mr
	rm -f $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr
	rm -f $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr
	rm -f $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish

uninstall-user:
	$(MAKE) uninstall PREFIX=$(LOCAL_PREFIX)
