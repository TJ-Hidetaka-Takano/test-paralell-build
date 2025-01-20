PLATFORM	?= x86_64-linux-gnu
BUILD		?= release

topdir		:= $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
builddir	= $(topdir)/targets/$(PLATFORM)/build
installdir	= $(topdir)/targets/$(PLATFORM)/install

corenum		:= $(shell echo $$(($(shell lscpu --parse=core | grep -v '^#' | sort -u | wc -l) + 1)))

override CMAKEFLAGS		+= -DCMAKE_BUILD_TYPE=MinSizeRel
override CMAKEFLAGS		+= -DCMAKE_INSTALL_PREFIX=$(installdir)
override CMAKEFLAGS		+= -DCMAKE_PREFIX_PATH=$(installdir)
override CMAKEFLAGS		+= --toolchain $(topdir)/cmake/toolchains/$(PLATFORM).cmake
override CMAKEFLAGS		+= -DCMAKE_EXPORT_COMPILE_COMMANDS=ON

.PHONY: all

all:
	cmake -S $(topdir) -B $(builddir) $(CMAKEFLAGS)
	# cmake --build $(builddir) -- -j$(corenum) #※無効
	cmake --build $(builddir)
	cmake --install $(builddir)

clean:
	$(RM) -r targets