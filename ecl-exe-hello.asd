
(asdf:defsystem #:ecl-exe-hello
  :description "Describe missavws-dnldr here"
  :author "jonghyouk yun <ageldama@gmail.com>"
  :license  "UNLICENSED"
  :version "0.0.1"

  :depends-on ()

  :serial t
  :components (:components ((:file "main")))

  :build-operation "asdf:program-op"
  :build-pathname "ecl-exe-hello.exe"
  :entry-point "ecl-exe-hello:main"

  )
