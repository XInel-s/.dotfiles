;;; packages.el --- pacotes e suas configurações -*- lexical-binding: t; -*-

(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/")))
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;;; ---------- trash/bin ----------
(setq backup-directory-alist `(("." . ,(expand-file-name "backups/" user-emacs-directory)))
      auto-save-file-name-transforms `((".*" ,(expand-file-name "auto-save/" user-emacs-directory) t))
      create-lockfiles nil
      tramp-auto-save-directory "/tmp")

(use-package gruber-darker-theme)

(use-package smex)
(use-package ido-completing-read+)

(ido-mode 1)
(ido-everywhere 1)
(ido-ubiquitous-mode 1)

(use-package helm
  :config
  (setq helm-ff-transformer-show-only-basename nil))
(use-package helm-ls-git)

(use-package cl-lib)
(use-package magit
  :config
  (setq magit-auto-revert-mode nil))

(use-package multiple-cursors)
(use-package move-text)
(use-package editorconfig
  :config (editorconfig-mode 1))

(use-package yasnippet
  :config
  (setq yas/triggers-in-field nil
        yas-snippet-dirs (list (expand-file-name "snippets" user-emacs-directory)))
  (yas-global-mode 1))

(use-package company
  :config
  (global-company-mode)
  (add-hook 'tuareg-mode-hook (lambda () (company-mode 0))))

(use-package ag)
(use-package rainbow-mode)

(use-package paredit
  :hook ((emacs-lisp-mode lisp-mode clojure-mode scheme-mode racket-mode) . paredit-mode))

(add-hook 'emacs-lisp-mode-hook #'eldoc-mode)
(add-hook 'emacs-lisp-mode-hook
          (lambda ()
            (local-set-key (kbd "C-c C-j") #'eval-print-last-sexp)))
(add-to-list 'auto-mode-alist '("Cask" . emacs-lisp-mode))

(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode  . "awk")
                                (other     . "bsd")))
(add-hook 'c-mode-hook (lambda () (c-toggle-comment-style -1)))

(use-package haskell-mode
  :hook ((haskell-mode . haskell-indent-mode)
         (haskell-mode . interactive-haskell-mode)
         (haskell-mode . haskell-doc-mode))
  :config
  (setq haskell-process-type 'cabal-new-repl
        haskell-process-log t))
(use-package hindent)

(use-package typescript-mode
  :mode ("\\.mts\\'" . typescript-mode))
(use-package js2-mode)
(use-package tide
  :hook (typescript-mode . (lambda ()
                             (tide-setup)
                             (flycheck-mode 1))))

(use-package proof-general
  :config
  (add-hook 'coq-mode-hook
            (lambda ()
              (local-set-key (kbd "C-c C-q C-n")
                             #'proof-assert-until-point-interactive))))

(add-hook 'tex-mode-hook
          (lambda () (add-to-list 'tex-verbatim-environments "code")))
(setq font-latex-fontify-sectioning 'color)

(require 'dired-x)
(setq dired-omit-files (concat dired-omit-files "\\|^\\..+$")
      dired-listing-switches "-alh"
      dired-mouse-drag-files t)
(setq-default dired-dwim-target t)

(add-to-list 'auto-mode-alist '("\\.html\\'" . nxml-mode))
(add-to-list 'auto-mode-alist '("\\.xsd\\'"  . nxml-mode))
(add-to-list 'auto-mode-alist '("\\.ant\\'"  . nxml-mode))

(use-package markdown-mode
  :hook (markdown-mode . (lambda () (toggle-word-wrap 1))))

(use-package powershell
  :mode (("\\.ps1\\'" . powershell-mode)
         ("\\.psm1\\'" . powershell-mode)))

(add-to-list 'auto-mode-alist '("\\.ebi\\'" . lisp-mode))

(use-package scala-mode)
(use-package d-mode)
(use-package yaml-mode)
(use-package glsl-mode)
(use-package tuareg)
(use-package lua-mode)
(use-package less-css-mode)
(use-package graphviz-dot-mode)
(use-package clojure-mode)
(use-package cmake-mode)
(use-package rust-mode)
(use-package csharp-mode)
(use-package nim-mode)
(use-package jinja2-mode)
(use-package purescript-mode)
(use-package nix-mode)
(use-package dockerfile-mode)
(use-package toml-mode)
(use-package nginx-mode)
(use-package kotlin-mode)
(use-package go-mode)
(use-package php-mode)
(use-package racket-mode)
(use-package qml-mode)
(use-package elpy)
(use-package rfc-mode)
(use-package sml-mode)
(use-package nasm-mode)
(use-package uxntal-mode)

;;; ---------- Modos que NÃO estão no MELPA (opcional) ----------
;; basm, fasm, porth, noq, jai, simpc, teal, tatr, umka, c3 vêm do
;; ~/.emacs.local do Tsoding. Se quiser, baixe os .el para
;; ~/.emacs.d/lisp/ e descomente:
;;
;; (require 'simpc-mode)
;; (add-to-list 'auto-mode-alist '("\\.[hc]\\(pp\\)?\\'" . simpc-mode))
;; (require 'fasm-mode)
;; (add-to-list 'auto-mode-alist '("\\.asm\\'" . fasm-mode))

(require 'compile)
(add-to-list 'compilation-error-regexp-alist
             '("\\([a-zA-Z0-9\\.]+\\)(\\([0-9]+\\)\\(,\\([0-9]+\\)\\)?) \\(Warning:\\)?"
               1 2 (4) (5)))

(defun astyle-buffer (&optional _justify)
  (interactive)
  (let ((line (line-number-at-pos)))
    (shell-command-on-region (point-min) (point-max) "astyle --style=kr" nil t)
    (goto-char (point-min))
    (forward-line (1- line))))

(add-hook 'c-mode-hook
          (lambda () (setq-local fill-paragraph-function #'astyle-buffer)))

(provide 'packages)
;;; packages.el ends here
