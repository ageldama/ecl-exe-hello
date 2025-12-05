
;; TODO asdf:find-system
;; TODO asdf:component-children

(compile-file "main.lisp" :system-p t)

(c:build-program "ecl-exe-hello.exe" :lisp-files (list "./main.o") :epilogue-code '(ecl-exe-hello:main))
