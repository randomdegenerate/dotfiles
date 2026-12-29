;;; ...  -*- lexical-binding: nil -*-
(add-to-list 'custom-theme-load-path
             "/home/sandil/gruber-darker-theme/")
(setq inhibit-startup-message t
      visible-bell nil
      custom-safe-themes t)

(add-to-list 'default-frame-alist `(font . "Iosevka-22"))
(scroll-bar-mode 0)
(tool-bar-mode 0)
(menu-bar-mode t)
(global-display-line-numbers-mode t)

(load-theme 'gruber-darker t)
