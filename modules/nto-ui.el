;; nto-ui.el -*- lexical-binding: t; -*-

(use-package nerd-icons
  :ensure t)

(use-package nerd-icons-completion
  :ensure t
  :after marginalia
  :config
  (nerd-icons-completion-mode)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

(use-package nerd-icons-corfu
  :ensure t
  :after corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package nerd-icons-dired
  :ensure t
  :hook
  (dired-mode . nerd-icons-dired-mode)
  (dired-omit-mode . nerd-icons-dired-mode))

(use-package lin
  :ensure t
  :custom
  (lin-mode-hooks (archive-mode-hook bongo-mode-hook dired-mode-hook
                   elfeed-search-mode-hook git-rebase-mode-hook
                   grep-mode-hook ibuffer-mode-hook ilist-mode-hook
                   ledger-report-mode-hook log-view-mode-hook
                   magit-log-mode-hook mu4e-headers-mode-hook
                   notmuch-search-mode-hook notmuch-tree-mode-hook
                   occur-mode-hook org-agenda-mode-hook
                   pdf-outline-buffer-mode-hook proced-mode-hook
                   prog-mode-hook org-mode-hook markdown-mode-hook
                   tabulated-list-mode-hook tar-mode-hook
                   world-clock-mode-hook xref--xref-buffer-mode-hook))
  :config
  (setopt lin-face 'lin-blue)
  (lin-global-mode 1))

(provide 'nto-ui)
