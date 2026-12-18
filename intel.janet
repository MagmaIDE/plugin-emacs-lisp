# Pure-Janet JetBrains-style language intelligence for emacs-lisp.

(def- emacs-lisp-keywords ["defun" "defvar" "defcustom" "defmacro" "setq" "let" "let*" "if" "when" "unless" "cond" "progn" "lambda" "interactive" "require" "provide" "add-hook" "define-key"])
(def- emacs-lisp-stdlib ["message" "concat" "format" "car" "cdr" "cons" "list" "mapcar" "dolist" "save-excursion" "with-current-buffer" "point" "buffer-string"])
(def- emacs-lisp-symbol-rules [["(defun " "function"] ["(defmacro " "function"] ["(defvar " "variable"] ["(defcustom " "constant"]])
(def- emacs-lisp-import-prefixes ["(require "])

(lang-intel/define "emacs-lisp"
  {:keywords emacs-lisp-keywords
    :completions (janet-intel/context-completions "emacs-lisp" emacs-lisp-stdlib)
    :formatter (fn [text &] (janet-format/sexp text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "emacs-lisp" buf path text emacs-lisp-symbol-rules emacs-lisp-import-prefixes))
    :hover (janet-intel/hover-with-ast "emacs-lisp")
    :inspections [(janet-intel/todo-inspection "emacs-lisp")
                  (janet-intel/trailing-ws-inspection "emacs-lisp")]
    :intentions [(janet-intel/flip-eq-intention "emacs-lisp")
                 (janet-intel/doc-comment-intention "emacs-lisp" ";;")]})
