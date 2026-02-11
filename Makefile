.PHONY: help install launch lkm clean

help:
	@cat <<'EOF'
Oops helper targets:
  make install        Download sources + build kernel/busybox in Docker
  make launch         Pack initramfs + boot QEMU (KERNEL_VERSION=... optional)
  make lkm            Build LKMs in src/ and copy .ko into fs/
  make clean          Remove common build artifacts
EOF

install:
	./install

launch:
	./launch

lkm:
	./build_lkm

clean:
	rm -f initramfs.cpio.gz build.log
