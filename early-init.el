;;; early-init.el --- Настройки раннего запуска Emacs -*- lexical-binding: t -*-
;;; Commentary:
;;;
;;; This file is not a part of GNU Emacs.

;;; Code:

;; Кастомные настройки загрузим сразу же, чтобы потом переопределить
(require 'custom)
(setopt custom-file
  (expand-file-name
    (convert-standard-filename "custom.el")
    user-emacs-directory)) ;; Файл для сохранения пользовательских настроек, сделанных в customize.
(when (file-exists-p custom-file)
  (load custom-file))

;; Меню не нужно
(setopt menu-bar-mode nil)

;; Полосы прокрутки не нужны
(setopt scroll-bar-mode nil)

;; Панель инструментов не нужна
(when (fboundp 'tool-bar-mode)
  (setopt tool-bar-mode nil))

;; Вывод подсказок в графической среде не нужен
(when (fboundp 'tooltip-mode)
  (setopt tooltip-mode nil)) ;; Отключить использование GUI для вывода подсказок

(add-to-list 'default-frame-alist '(horisontal-scroll-bars . nil))
(add-to-list 'default-frame-alist '(menu-bar-lines . 0))
(add-to-list 'default-frame-alist '(tool-bar-lines . 0))
(add-to-list 'default-frame-alist '(vertical-scroll-bars . nil))

;; Всякое разное
(setopt
  gc-cons-threshold (* 800000 20)           ;; Увеличим размер памяти для сборщика мусора в 20 раз
  inhibit-splash-screen t                   ;; Не показывать заставку
  inhibit-startup-buffer-menu t             ;; Выключить меню буферов при запуске
  inhibit-startup-screen t                  ;; Не показывать приветственный экран
  load-prefer-newer t                       ;; Если есть файл elc, но el новее, загрузить el-файл.
  read-process-output-max (* 1024 1024 16)) ;; 16 МБ для LSP, по умолчанию 65536 байт

(provide 'early-init)
;;; early-init.el ends here
