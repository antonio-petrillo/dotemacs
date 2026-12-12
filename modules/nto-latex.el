;; nto-latex.el -*- lexical-binding: t; -*-
;; Dependencies:
;; | OS      | Package       | Note                                 |
;; |---------|---------------|--------------------------------------|
;; | Windows | miktek        | install through winget MiKTeK.MiKTeK |
;; | Linux   | texlive       | latex compiler                       |
;; | Linux   | texlive-extra | latex compiler                       |
;;
;; In miktex install the additional package preview

(use-package auctex
  :ensure t
  :defer t
  :hook ((LaTeX-mode . LaTeX-math-mode)
         (LaTeX-mode . turn-on-reftex)
         (LaTeX-mode . visual-line-mode)
         (LaTeX-mode . LaTeX-preview-setup))
  :config
  (setq TeX-auto-local ".auctex-auto"
        TeX-auto-local ".auctex-style"
        TeX-auto-save t
        TeX-parse-self t
        TeX-save-query nil
        TeX-PDF-mode t
        TeX-source-correlate-mode t
        TeX-source-correlate-method 'synctex
        TeX-source-correlate-start-server nil
        TeX-clean-confirm nil
        TeX-command-extra-options "-output-directory=build"
        preview-auto-cache-preamble nil
        preview-auto-reveal t)

  (add-hook 'TeX-after-compilation-finished-functions
            #'TeX-revert-document-buffer)

  (setq-default preview-scale 1.4
                preview-scale-function
                (lambda () (* (/ 10.0 (preview-document-pt)) preview-scale)))

  (setq-local TeX-master nil))

(use-package adaptive-wrap
  :ensure t
  :hook (LaTeX-mode . adaptive-wrap-prefix-mode)
  :init
  (setq-default adaptive-wrap-extra-indent 0))

(use-package evil-tex
  :ensure t
  :hook
  (LaTeX-mode . evil-tex-mode))

(provide 'nto-latex)
