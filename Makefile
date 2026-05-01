PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin
BASH_COMPLETION_DIR ?= $(PREFIX)/share/bash-completion/completions
ZSH_COMPLETION_DIR ?= $(PREFIX)/share/zsh/site-functions
FISH_COMPLETION_DIR ?= $(PREFIX)/share/fish/vendor_completions.d
LOCAL_PREFIX ?= $(HOME)/.local

.PHONY: install install-bin install-bash install-zsh install-fish install-user uninstall uninstall-user

install: install-bin install-bash install-zsh install-fish

install-bin:
	mkdir -p $(DESTDIR)$(BINDIR)
	if [ ! -f $(DESTDIR)$(BINDIR)/git-mr ] || ! cmp -s bin/git-mr $(DESTDIR)$(BINDIR)/git-mr; then install -m755 bin/git-mr $(DESTDIR)$(BINDIR)/git-mr; else chmod 755 $(DESTDIR)$(BINDIR)/git-mr; fi

install-bash:
	mkdir -p $(DESTDIR)$(BASH_COMPLETION_DIR)
	if [ ! -f $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr ] || ! cmp -s completions/git-mr.bash $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr; then install -m644 completions/git-mr.bash $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr; else chmod 644 $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr; fi

install-zsh:
	mkdir -p $(DESTDIR)$(ZSH_COMPLETION_DIR)
	if [ ! -f $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr ] || ! cmp -s completions/_git-mr $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr; then install -m644 completions/_git-mr $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr; else chmod 644 $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr; fi

install-fish:
	mkdir -p $(DESTDIR)$(FISH_COMPLETION_DIR)
	if [ ! -f $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish ] || ! cmp -s completions/git-mr.fish $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish; then install -m644 completions/git-mr.fish $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish; else chmod 644 $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish; fi

install-user:
	$(MAKE) install PREFIX=$(LOCAL_PREFIX)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/git-mr
	rm -f $(DESTDIR)$(BASH_COMPLETION_DIR)/git-mr
	rm -f $(DESTDIR)$(ZSH_COMPLETION_DIR)/_git-mr
	rm -f $(DESTDIR)$(FISH_COMPLETION_DIR)/git-mr.fish

uninstall-user:
	$(MAKE) uninstall PREFIX=$(LOCAL_PREFIX)
