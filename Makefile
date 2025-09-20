WD := $(shell pwd)

.PHONY: all
all: pull
	make -C luajit
	make -C luajit install PREFIX=$(WD)/luajit/install

.PHONY: pull
pull: luajit
	git -C luajit pull --ff-only

luajit:
	git clone https://luajit.org/git/luajit.git
