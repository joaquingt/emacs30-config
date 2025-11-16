;; Package setup
;; (require 'package)
;; (setq package-archives '(("melpa" . "https://melpa.org/packages/")
;;                          ("gnu" . "https://elpa.gnu.org/packages/")))
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("org" . "https://orgmode.org/elpa/") t)

(package-initialize)

;; Install use-package if not already installed
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(require 'use-package)
(require 'f)
(setq use-package-always-ensure t)

;; Basic UI improvements
(show-paren-mode 1)                  ; Enable paren highlighting -1 to Disable it
(electric-pair-mode 1)               ; inserts matching clousures
(setq inhibit-startup-message t)     ; No startup screen
(menu-bar-mode -1)                   ; No menu bar (optional)
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))              ; No scroll bar
(column-number-mode 1)               ; Show column number
(global-display-line-numbers-mode 1) ; Line numbers

;; Better defaults
(setq-default indent-tabs-mode nil)  ; Use spaces, not tabs
(setq make-backup-files nil)         ; No backup~ files
(setq auto-save-default nil)         ; No #autosave# files
(setq history-length 25)             ; Increase history length
(savehist-mode 1)                    ; Save minibuffer history

;; text-editor packages

;; Rainbow delimiters for colored brackets
(use-package rainbow-delimiters
  :ensure t
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package expand-region
  :bind ("C-=" . er/expand-region))

(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-dark+ t))

(use-package highlight-indent-guides
  :ensure t
  :hook (prog-mode . highlight-indent-guides-mode)
  :config
  (setq highlight-indent-guides-method 'character
        highlight-indent-guides-character ?│
        highlight-indent-guides-auto-enabled t))

;; Show column number
(column-number-mode 1)

(use-package multiple-cursors
  :bind (("C-c C-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))     ; multiple cursors

;; copilot
(use-package copilot
  :vc (:url "https://github.com/copilot-emacs/copilot.el"
            :rev :newest
            :branch "main"))
(add-hook 'prog-mode-hook 'copilot-mode)
(define-key copilot-completion-map (kbd "<tab>") 'copilot-accept-completion)
(define-key copilot-completion-map (kbd "TAB") 'copilot-accept-completion)
(define-key function-key-map (kbd "<C-h>") 'kill-whole-line)
;; Useful packages
(use-package yaml-mode)
(use-package puppet-mode)
(use-package markdown-mode)
(use-package dockerfile-mode)
(use-package terraform-mode)

(use-package which-key
  :config
  (which-key-mode))

(use-package company
  :config
  (global-company-mode))

(use-package ivy
  :config
  (ivy-mode 1))

(use-package treesit-auto
  :config
  (global-treesit-auto-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("8c7e832be864674c220f9a9361c851917a93f921fedb7717b1b5ece47690c098"
     "7de64ff2bb2f94d7679a7e9019e23c3bf1a6a04ba54341c36e7cf2d2e56e2bcc"
     "b5fd9c7429d52190235f2383e47d340d7ff769f141cd8f9e7a4629a81abc6b19"
     "aec7b55f2a13307a55517fdf08438863d694550565dee23181d2ebd973ebd6b8"
     default))
 '(highlight-indent-guides-auto-character-face-perc 90)
 '(package-selected-packages
   '(company dockerfile-mode doom-themes expand-region groovy-mode
             highlight-indent-guides indent-guide ivy markdown-mode
             multiple-cursors puppet-mode rainbow-delimiters
             terraform-mode treesit-auto yaml-mode))
 '(package-vc-selected-packages
   '((copilot :url "https://github.com/copilot-emacs/copilot.el" :branch
              "main"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
