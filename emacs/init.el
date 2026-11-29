;; UI
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq inhibit-startup-screen t)
(column-number-mode 1)
(global-display-line-numbers-mode 1)
(set-face-attribute 'default nil :family "Iosevka Nerd Font Mono" :height 110)
(fringe-mode 0)

;; Sane behaviour
(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil
      ring-bell-function 'ignore
      use-short-answers t)
(delete-selection-mode 1)
(electric-pair-mode 1)
(show-paren-mode 1)
(save-place-mode 1)
(recentf-mode 1)
(global-auto-revert-mode 1)

;; Keep customize junk out of init.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

;; Built-in completion improvements, no packages needed
(fido-vertical-mode 1)

;; Built-in theme
(load-theme 'modus-vivendi t)

;; Package archives
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(setq use-package-always-ensure t)

;; Tree-sitter: auto-installs grammars and switches to the ts modes
(use-package treesit-auto
  :custom
  (treesit-auto-install 'prompt)
  :config
  (setq treesit-font-lock-level 4)   ;; maximum highlighting detail
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

;; Languages Emacs does not cover natively
(use-package markdown-mode)
(use-package yaml-mode)
(use-package toml-mode)
(use-package rust-mode)
(use-package go-mode)
(use-package lua-mode)
(use-package nix-mode)
(use-package dockerfile-mode)
(use-package php-mode)
(use-package web-mode
  :mode ("\\.html\\'" "\\.tsx\\'" "\\.jsx\\'"))

;; ---------- Beginner-friendly keybindings ----------

;; Ctrl+C copy, Ctrl+X cut, Ctrl+V paste (Emacs commands still work
;; when nothing is selected)
(cua-mode 1)

;; Undo / redo
(global-set-key (kbd "C-z") 'undo)
(global-set-key (kbd "C-S-z") 'undo-redo)

;; Files
(global-set-key (kbd "C-s") 'save-buffer)
(global-set-key (kbd "C-S-s") 'write-file)          ;; save as
(global-set-key (kbd "C-o") 'find-file)             ;; open
(global-set-key (kbd "C-w") 'kill-current-buffer)   ;; close file

;; Ctrl+N: new pane on the right, and move into it
(defun my/new-pane ()
  "Split the window left/right and focus the new pane."
  (interactive)
  (select-window (split-window-right)))
(global-set-key (kbd "C-n") 'my/new-pane)

;; Ctrl+Q: close the focused pane (never the last one)
(defun my/close-pane ()
  "Close the current pane, unless it is the only one."
  (interactive)
  (if (one-window-p)
      (message "This is the only pane")
    (delete-window)))
(global-set-key (kbd "C-q") 'my/close-pane)

;; Select all
(global-set-key (kbd "C-a") 'mark-whole-buffer)

;; Find and replace
(global-set-key (kbd "C-f") 'isearch-forward)
(define-key isearch-mode-map (kbd "C-f") 'isearch-repeat-forward)
(global-set-key (kbd "C-r") 'query-replace)

;; Switch between open files
(global-set-key (kbd "C-<tab>") 'next-buffer)
(global-set-key (kbd "C-S-<iso-lefttab>") 'previous-buffer)

;; Editing
(global-set-key (kbd "C-/") 'comment-line)          ;; comment/uncomment
(global-set-key (kbd "C-S-d") 'duplicate-line)      ;; Emacs 29+
(global-set-key (kbd "<C-backspace>") 'backward-kill-word)

;; Go to line
(global-set-key (kbd "C-g") 'keyboard-quit)         ;; unchanged, still your escape key
(global-set-key (kbd "M-g") 'goto-line)
