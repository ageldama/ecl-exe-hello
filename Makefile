
RM ?=rm
LS ?=ls
FIND ?=find
SBCL ?=sbcl
CCL ?=ccl

LISP_IMPL ?=sbcl

.PHONY: build-sbcl-exe build-ccl-exe rebuild-exe clean help


.PHONY: help
help: ## Show this help
	@grep -E -h '\s##\s' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'



rebuild-exe: clean build-$(LISP_IMPL)-exe  ## clean & rebuild

build-ccl-exe: ## build exe using ccl
	$(CCL) --eval "(progn (require :asdf) (require :quicklisp))" \
--eval "(progn (ql:quickload :missavws-dnldr) (asdf:make :missavws-dnldr) (quit))"
	$(LS) -lh missavws-dnldr




build-sbcl-exe: ## build exe using sbcl
	$(SBCL) --eval "(progn (require :asdf) (require :quicklisp))" \
--eval "(progn (ql:quickload :missavws-dnldr) (asdf:make :missavws-dnldr))" \
		--quit
	$(LS) -lh missavws-dnldr



clean: ## remove built exe
	-$(RM) missavws-dnldr
	-$(FIND) . -type f -name '*.fasl' -exec $(RM) -v {} \;


