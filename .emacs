;;; .emacs --- Emacs configuration -*- lexical-binding: t -*-

;;; package bootstrap ----------------------------------------------------------

(require 'package)

;; setting source
(setq package-archives
      '(("gnu"    . "https://mirrors.tuna.tsinghua.edu.cn/elpa/gnu/")
        ("nongnu" . "https://mirrors.tuna.tsinghua.edu.cn/elpa/nongnu/")
        ("melpa"  . "https://mirrors.tuna.tsinghua.edu.cn/elpa/melpa/")))

(package-initialize)

;; refresh the index
(unless package-archive-contents
  (package-refresh-contents))
(unless (package-installed-p 'use-package)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)


;;; custom file ---------------------------------------------------------------
(setq custom-file (expand-file-name "~/.emacs.custom.el"))
(load custom-file 'noerror 'nomessage)

;;; basic UI ------------------------------------------------------------------
(use-package gruber-darker-theme
  :ensure t
  :defer t
  :init
  (load-theme 'gruber-darker t))

(setq ring-bell-function #'ignore)
(set-face-attribute
 'default nil
 :family "Noto Sans Mono"
 :height 140)
(setq inhibit-startup-screen t)

;; size of window
(add-to-list 'default-frame-alist '(width . 200))
(add-to-list 'default-frame-alist '(height . 50))

(column-number-mode 1)
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)
(tool-bar-mode 0)
(scroll-bar-mode -1)

;; scale settings
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq-default standard-indent 4)
(setq-default c-basic-offset 4)

;;; editing shortcuts ---------------------------------------------------------
(global-set-key (kbd "C-c i m") #'imenu)
(global-set-key (kbd "C-c d") #'duplicate-line)

;;; ido -----------------------------------------------------------------------
(use-package ido
  :ensure nil
  :init
  (setq ido-enable-flex-matching t
        ido-everywhere t
        ido-case-fold t
        ido-use-virtual-buffers t
        ido-create-new-buffer 'always)

  (ido-mode 1)
  (ido-everywhere 1))

;;; code completion -----------------------------------------------------------
(use-package company
  :pin gnu
  :hook (prog-mode . company-mode))

;;; multiple cursors ----------------------------------------------------------
(use-package multiple-cursors
  :init
  (with-eval-after-load 'multiple-cursors-core
    ;; Override the plugin's saved answer for C-w.
    (mc/load-lists)
    (setq mc/cmds-to-run-once (remq 'kill-region mc/cmds-to-run-once))
    (add-to-list 'mc/cmds-to-run-for-all 'kill-region))
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)
         ("C-\"" . mc/skip-to-next-like-this)
         ("C-:" . mc/skip-to-previous-like-this)))

;;; dired ---------------------------------------------------------------------
(setq dired-dwim-target t
      dired-listing-switches "-alh")

;;; magit ---------------------------------------------------------------------
(use-package magit
  :pin nongnu
  :hook (magit-mode . (lambda () (display-line-numbers-mode -1)))
  :bind ("C-c m s" . magit-status))

;;; file refresh / autosave ---------------------------------------------------

(setq-default make-backup-files nil)

;; automantically saving
(auto-save-visited-mode 1)
(setq auto-save-visited-interval 3)

;; autoantically refresh
(global-auto-revert-mode 1)
