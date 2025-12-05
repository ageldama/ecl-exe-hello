
;; TODO asdf:find-system
;; TODO asdf:component-children

#|
(asdf:load-system :md5)

(compile-file "main.lisp" :system-p t)

(c:build-program "ecl-exe-hello.exe" :lisp-files (list "./main.o") :epilogue-code '(ecl-exe-hello:main))
|#



(asdf:load-system :ecl-exe-hello)

(asdf:make-build :ecl-exe-hello
                 :type :program
                 :move-here #P"./"
                 :epilogue-code '(progn (ecl-exe-hello:main)
                                        (si:exit)))
