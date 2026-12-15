;;; 04_ai.el --- AI tool configuration -*- lexical-binding: t; -*-

(use-package gptel
  :straight (gptel :type git :host github :repo "karthink/gptel")
  :commands (gptel gptel-menu gptel-send)
  :config
  (require 'gptel-openai-oauth)
  (setq gptel-backend (gptel-make-openai-oauth "ChatGPT Plus")
        gptel-model 'gpt-6.1-sol))
