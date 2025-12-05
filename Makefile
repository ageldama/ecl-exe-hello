
RM ?=rm
LS ?=ls
FIND ?=find
SBCL ?=sbcl
ECL ?=ecl

LISP_IMPL ?=sbcl

.PHONY: build-sbcl-exe build-ccl-exe rebuild-exe clean help


.PHONY: help
help: ## Show this help
	@grep -E -h '\s##\s' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'



rebuild-exe: clean build-$(LISP_IMPL)-exe  ## clean & rebuild



build-sbcl-exe: ## build exe using sbcl
	$(SBCL) \
		--eval "(progn (require :asdf) (require :quicklisp))" \
		--eval "(progn (asdf:make :ecl-exe-hello))" \
		--quit
	$(LS) -lh ecl-exe-hello.exe



build-ecl-exe: ## build exe using ccl
	$(ECL) \
		--eval "(progn (require :asdf) (require :quicklisp))" \
		--eval "(asdf:load-system :ecl-exe-hello)" \
		--eval "(asdf:make-build :ecl-exe-hello :type :program                  :monolithic t :move-here #p\"./\" :epilogue-code '(progn (ecl-exe-hello:main) (quit)))" \
		--eval "(quit)"
	$(LS) -lh ecl-exe-hello.exe



clean: ## remove built exe
	-$(RM) ecl-exe-hello.exe
	-$(FIND) . -type f -name '*.fasl' -exec $(RM) -v {} \;


