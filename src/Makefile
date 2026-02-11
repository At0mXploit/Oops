KERNEL_VERSION ?= 5.4

# Build both the original sample and the vulnerable driver module.
obj-m += example.o
obj-m += hevd.o

# hevd.ko is linked from these compilation units.
hevd-objs := \
	HackSysExtremeVulnerableDriver.o \
	ArbitraryWrite.o \
	BufferOverflowStack.o \
	IntegerOverflow.o \
	UninitializedMemoryStack.o

all:
	make -C ../linux-$(KERNEL_VERSION) M=$(PWD) modules

clean:
	make -C ../linux-$(KERNEL_VERSION) M=$(PWD) clean
