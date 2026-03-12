# An attempt to boot linux on STP HG690P without eMMC

`mod-boot-sdcard` containts original u-boot from The Amlogic Bootcard Maker

Usage: /home/maruli/hg680p_mod/run.sh [baseline|custom|custom_armbian|custom_uboot]

baseline: boot armbian with working eMMC ✅

custom: boot insomwrt without eMMC using vendor u-boot ✅

custom_armbian: boot armbian without eMMC using vendor u-boot 

custom_uboot: boot armbian without eMMC using streamu-boot 

## boot insomwrt without eMMC using vendor u-boot

the following is UART logging

```


mod-boot-sdcard on  main [✘?]
❯ nix-shell -p picocom
mod-boot-sdcard on  main [✘?] via ❄  impure (shell)
❯ picocom -b 115200 /dev/ttyUSB0
picocom v2024-07

port is        : /dev/ttyUSB0
flowcontrol    : none
baudrate is    : 115200
parity is      : none
databits are   : 8
stopbits are   : 1
txdelay is     : 0 ns
escape is      : C-a
local echo is  : no
noinit is      : no
noreset is     : no
hangup is      : no
nolock is      : no
send_cmd is    : /nix/store/rzz0g6x069qzh57aa3xx5739jq016qmg-lrzsz-0.12.20/bin/sz -vv
receive_cmd is : /nix/store/rzz0g6x069qzh57aa3xx5739jq016qmg-lrzsz-0.12.20/bin/rz -vv -E
imap is        :
omap is        :
emap is        : crcrlf,delbs,
logfile is     : none
initstring     : none
exit_after is  : not set
exit is        : no
minimal cmds is: no

Type [C-a] [C-h] to see available commands
Terminal ready
~~~~.........................................................................................set vcck to 1120 mv
set vddee to 1000 mv


U-Boot 2015.01 (Aug 15 2018 - 12:27:30)

DRAM:  2 GiB
Relocation Offset is: 76ec9000
gpio: pin GPIOAO_6 (gpio 106) value is 0
gpio: pin GPIOH_8 (gpio 57) value is 1
gpio: pin GPIOH_9 (gpio 58) value is 0
gpio: pin GPIOAO_9 (gpio 109) value is 0
gpio: pin GPIOAO_5 (gpio 105) value is 1
register usb cfg[0][1] = 0000000077f5f9d8
vpu: error: vpu: check dts: FDT_ERR_BADMAGIC, load default parameters
vpu: clk_level = 7
vpu: set clk: 666667000Hz, readback: 666660000Hz(0x300)
vpp: vpp_init
boot_device_flag : 1
Nand PHY Ver:1.01.001.0006 (c) 2013 Amlogic Inc.
init bus_cycle=6, bus_timing=7, system=5.0ns
reset failed
get_chip_type and ret:fffffffe
get_chip_type and ret:fffffffe
chip detect failed and ret:fffffffe
nandphy_init failed and ret=0xfffffff1
MMC:   aml_priv->desc_buf = 0x0000000073ec9dd0
aml_priv->desc_buf = 0x0000000073ecc0f0
SDIO Port B: 0, SDIO Port C: 1
emmc/sd response timeout, cmd8, status=0x1ff2800
emmc/sd response timeout, cmd55, status=0x1ff2800
emmc/sd response timeout, cmd1, status=0x1ff2800
MMC init failed
Using default environment

In:    serial
Out:   serial
Err:   serial
reboot_mode=cold_boot
board_late_init,defenv!
hpd_state=1
[1080p60hz] is invalid for cvbs.
set hdmitx VIC = 16
config HPLL = 2970
HPLL: 0xc000027b
config HPLL done
j = 4  vid_clk_div = 1
hdmitx phy setting done
hdmitx: set enc for VIC: 16
rx version is 2.0  div=10
hdmtix: set audio
[store]To run cmd[emmc dtb_read 0x1000000 0x40000]
read emmc dtb
emmc/sd response timeout, cmd8, status=0x1ff2800
emmc/sd response timeout, cmd55, status=0x1ff2800
emmc/sd response timeout, cmd1, status=0x1ff2800
mmc init failed
      Amlogic multi-dtb tool
      Cannot find legal dtb!
[store]Err:do_store_dtb_ops,L234:Fail in fdt check header
board_late_init(): [store dtb read $dtb_mem_addr] fail
load dtb to 1000000
[store]To run cmd[emmc dtb_read 1000000 0x40000]
read emmc dtb
emmc/sd response timeout, cmd8, status=0x1ff2800
emmc/sd response timeout, cmd55, status=0x1ff2800
emmc/sd response timeout, cmd1, status=0x1ff2800
mmc init failed
      Amlogic multi-dtb tool
      Cannot find legal dtb!
[store]Err:do_store_dtb_ops,L234:Fail in fdt check header
board_late_init(): store dtb read 1000000 fail
card in
[mmc_init] mmc init success
Device: SDIO Port B
Manufacturer ID: 0
OEM: 0
Name: 00000
Tran Speed: 50000000
Rd Block Len: 512
SD version 3.0
High Capacity: Yes
Capacity: 7.4 GiB
mmc clock: 40000000
Bus Width: 4-bit
Net:   dwmac.c9410000
wipe_data=successful
wipe_cache=successful
upgrade_step=0
[OSD]check dts: FDT_ERR_BADMAGIC, load default fb_addr parameters
[OSD]fb_addr for logo: 0x3d800000
[OSD]check dts: FDT_ERR_BADMAGIC, load default fb_addr parameters
[OSD]fb_addr for logo: 0x3d800000
[CANVAS]canvas init
[CANVAS]addr=0x3d800000 width=3840, height=2160
Cannot find dev.
amlmmc cmd <NULL> failed

store - STORE sub-system

Usage:
store store init flag
store read name addr off|partition size
    read 'size' bytes starting at offset 'off'
    to/from memory address 'addr', skipping bad blocks.
store write name addr off|partition size
    write 'size' bytes starting at offset 'off'
    to/from memory address 'addr', skipping bad blocks.
store rom_write add off size.
        write uboot to the boot device
store erase boot/data:
        erase the area which is uboot or data
store erase partition <partition_name>:
        erase the area which partition in u-boot
store erase dtb
store erase key
store disprotect key
store rom_protect on/off
store scrub off|partition size
        scrub the area from offset and size
store dtb iread/read/write addr <size>
        read/write dtb, size is optional
store key read/write addr <size>
        read/write key, size is optional

cmd store failed
Err imgread(L333):Fail to read 0x2000B from part[logo] at offset 0
There is no valid bmp file at the given address
[KM]Error:f[keymanage_dts_parse]L282:not a fdt at 0x0000000001000000
gpio: pin GPIOAO_2 (gpio 102) value is 1
InUsbBurn
noSof
Hit Enter or space or Ctrl+C key to stop autoboot -- :  0
Cannot find dev.
amlmmc cmd <NULL> failed

store - STORE sub-system

Usage:
store store init flag
store read name addr off|partition size
    read 'size' bytes starting at offset 'off'
    to/from memory address 'addr', skipping bad blocks.
store write name addr off|partition size
    write 'size' bytes starting at offset 'off'
    to/from memory address 'addr', skipping bad blocks.
store rom_write add off size.
        write uboot to the boot device
store erase boot/data:
        erase the area which is uboot or data
store erase partition <partition_name>:
        erase the area which partition in u-boot
store erase dtb
store erase key
store disprotect key
store rom_protect on/off
store scrub off|partition size
        scrub the area from offset and size
store dtb iread/read/write addr <size>
        read/write dtb, size is optional
store key read/write addr <size>
        read/write key, size is optional

cmd store failed
Err imgread(L132):Fail to read 0x100000B from part[boot] at offset 0
InUsbBurn
noSof
Device: SDIO Port B
Manufacturer ID: 0
OEM: 0
Name: 00000
Tran Speed: 50000000
Rd Block Len: 512
SD version 3.0
High Capacity: Yes
Capacity: 7.4 GiB
mmc clock: 40000000
Bus Width: 4-bit
Device: SDIO Port B
Manufacturer ID: 0
OEM: 0
Name: 00000
Tran Speed: 50000000
Rd Block Len: 512
SD version 3.0
High Capacity: Yes
Capacity: 7.4 GiB
mmc clock: 40000000
Bus Width: 4-bit
reading aml_autoscript
173 bytes read in 3 ms (55.7 KiB/s)
## Executing script at 01080000
## Error: "bootfromsd" not defined
reading u-boot.ext
650183 bytes read in 43 ms (14.4 MiB/s)
## Starting application at 0x01000000 ...
[    0.000000] Booting Linux on physical CPU 0x0000000000 [0x410fd034]
[    0.000000] Linux version 6.1.66-DBAI (dbai@FROSTMOURNE) (aarch64-linux-gnu-gcc (Ubuntu 11.4.0-1ubuntu1~22.04) 11.4.0, GNU ld (GNU Binutils for Ubuntu) 2.38) #1 SMP PREEMPT Fri Nov 29 09:52:27 +07 2024
[    0.000000] Machine model: Amlogic Meson GXL (S905X) P212 Development Board
[    0.000000] Reserved memory: created CMA memory pool at 0x000000006b800000, size 256 MiB
[    0.000000] OF: reserved mem: initialized node linux,cma, compatible id shared-dma-pool
[    0.000000] Zone ranges:
[    0.000000]   DMA      [mem 0x0000000000000000-0x000000007fe5afff]
[    0.000000]   DMA32    empty
[    0.000000]   Normal   empty
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: [mem 0x0000000000000000-0x0000000000ffffff]
[    0.000000]   node   0: [mem 0x0000000001000000-0x0000000004ffffff]
[    0.000000]   node   0: [mem 0x0000000005000000-0x00000000072fffff]
[    0.000000]   node   0: [mem 0x0000000007300000-0x000000000fffffff]
[    0.000000]   node   0: [mem 0x0000000010000000-0x00000000101fffff]
[    0.000000]   node   0: [mem 0x0000000010200000-0x000000007fe5afff]
[    0.000000] Initmem setup node 0 [mem 0x0000000000000000-0x000000007fe5afff]
[    0.000000] On node 0, zone DMA: 421 pages in unavailable ranges
[    0.000000] psci: probing for conduit method from DT.
[    0.000000] psci: PSCIv0.2 detected in firmware.
[    0.000000] psci: Using standard PSCI v0.2 function IDs
[    0.000000] psci: Trusted OS migration not required
[    0.000000] percpu: Embedded 19 pages/cpu s37992 r8192 d31640 u77824
[    0.000000] Detected VIPT I-cache on CPU0
[    0.000000] CPU features: detected: ARM erratum 845719
[    0.000000] alternatives: applying boot alternatives
[    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 515681
[    0.000000] Kernel command line: root=LABEL=ROOTFS rootflags=data=writeback rw console=ttyAML0,115200n8 console=tty0 no_console_suspend consoleblank=0 fsck.fix=yes fsck.repair=yes net.ifnames=0
[    0.000000] Dentry cache hash table entries: 262144 (order: 9, 2097152 bytes, linear)
[    0.000000] Inode-cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
[    0.000000] mem auto-init: stack:off, heap alloc:off, heap free:off
[    0.000000] Memory: 1712636K/2095468K available (13568K kernel code, 2068K rwdata, 5128K rodata, 2944K init, 855K bss, 120688K reserved, 262144K cma-reserved)
[    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=4, Nodes=1
[    0.000000] rcu: Preemptible hierarchical RCU implementation.
[    0.000000] rcu:     RCU restricting CPUs from NR_CPUS=8 to nr_cpu_ids=4.
[    0.000000]  Trampoline variant of Tasks RCU enabled.
[    0.000000]  Tracing variant of Tasks RCU enabled.
[    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 30 jiffies.
[    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=4
[    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
[    0.000000] Root IRQ handler: gic_handle_irq
[    0.000000] GIC: Using split EOI/Deactivate mode
[    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
[    0.000000] arch_timer: cp15 timer(s) running at 24.00MHz (phys).
[    0.000000] clocksource: arch_sys_counter: mask: 0xffffffffffffff max_cycles: 0x588fe9dc0, max_idle_ns: 440795202592 ns
[    0.000001] sched_clock: 56 bits at 24MHz, resolution 41ns, wraps every 4398046511097ns
[    0.000334] Console: colour dummy device 80x25
[    0.000709] printk: console [tty0] enabled
[    0.000747] Calibrating delay loop (skipped), value calculated using timer frequency.. 48.00 BogoMIPS (lpj=80000)
[    0.000770] pid_max: default: 32768 minimum: 301
[    0.000971] LSM: Security Framework initializing
[    0.001087] SELinux:  Initializing.
[    0.001368] Mount-cache hash table entries: 4096 (order: 3, 32768 bytes, linear)
[    0.001394] Mountpoint-cache hash table entries: 4096 (order: 3, 32768 bytes, linear)
[    0.003232] cblist_init_generic: Setting adjustable number of callback queues.
[    0.003302] cblist_init_generic: Setting shift to 2 and lim to 1.
[    0.003395] cblist_init_generic: Setting adjustable number of callback queues.
[    0.003410] cblist_init_generic: Setting shift to 2 and lim to 1.
[    0.003609] rcu: Hierarchical SRCU implementation.
[    0.003622] rcu:     Max phase no-delay instances is 1000.
[    0.004992] smp: Bringing up secondary CPUs ...
[    0.005628] Detected VIPT I-cache on CPU1
[    0.005760] CPU1: Booted secondary processor 0x0000000001 [0x410fd034]
[    0.006449] Detected VIPT I-cache on CPU2
[    0.006571] CPU2: Booted secondary processor 0x0000000002 [0x410fd034]
[    0.007276] Detected VIPT I-cache on CPU3
[    0.007398] CPU3: Booted secondary processor 0x0000000003 [0x410fd034]
[    0.007482] smp: Brought up 1 node, 4 CPUs
[    0.007549] SMP: Total of 4 processors activated.
[    0.007561] CPU features: detected: 32-bit EL0 Support
[    0.007571] CPU features: detected: 32-bit EL1 Support
[    0.007584] CPU features: detected: CRC32 instructions
[    0.007657] CPU: All CPU(s) started at EL2
[    0.007685] alternatives: applying system-wide alternatives
[    0.009355] devtmpfs: initialized
[    0.017741] Registered cp15_barrier emulation handler
[    0.017779] Registered setend emulation handler
[    0.017941] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 6370867519511994 ns
[    0.017976] futex hash table entries: 1024 (order: 4, 65536 bytes, linear)
[    0.024118] prandom: seed boundary self test passed
[    0.025627] prandom: 100 self tests passed
[    0.025682] pinctrl core: initialized pinctrl subsystem
[    0.026767] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.027969] DMA: preallocated 2048 KiB GFP_KERNEL pool for atomic allocations
[    0.028497] DMA: preallocated 2048 KiB GFP_KERNEL|GFP_DMA pool for atomic allocations
[    0.028825] DMA: preallocated 2048 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
[    0.028917] audit: initializing netlink subsys (disabled)
[    0.029170] audit: type=2000 audit(0.026:1): state=initialized audit_enabled=0 res=1
[    0.029664] thermal_sys: Registered thermal governor 'step_wise'
[    0.029720] cpuidle: using governor ladder
[    0.029889] hw-breakpoint: found 6 breakpoint and 4 watchpoint registers.
[    0.030000] ASID allocator initialised with 65536 entries
[    0.030173] Serial: AMBA PL011 UART driver
[    0.045024] platform c883a000.hdmi-tx: Fixed dependency cycle(s) with /soc/vpu@d0100000/port@1/endpoint
[    0.047831] platform cvbs-connector: Fixed dependency cycle(s) with /soc/vpu@d0100000/port@0/endpoint
[    0.048004] platform hdmi-connector: Fixed dependency cycle(s) with /soc/hdmi-tx@c883a000/port@1/endpoint
[    0.048616] KASLR disabled due to lack of seed
[    0.056732] HugeTLB: registered 1.00 GiB page size, pre-allocated 0 pages
[    0.056763] HugeTLB: 0 KiB vmemmap can be freed for a 1.00 GiB page
[    0.056777] HugeTLB: registered 32.0 MiB page size, pre-allocated 0 pages
[    0.056789] HugeTLB: 0 KiB vmemmap can be freed for a 32.0 MiB page
[    0.056802] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
[    0.056813] HugeTLB: 0 KiB vmemmap can be freed for a 2.00 MiB page
[    0.056826] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
[    0.056838] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
[    0.057919] cryptd: max_cpu_qlen set to 1000
[    0.113727] raid6: neonx8   gen()  2096 MB/s
[    0.170480] raid6: neonx4   gen()  2142 MB/s
[    0.227226] raid6: neonx2   gen()  2031 MB/s
[    0.283984] raid6: neonx1   gen()  1753 MB/s
[    0.340722] raid6: int64x

```

## boot Armbian without eMMC using vendor u-boot

*This is a POC*


To boot Armbian, an InsomWRT image with the vendor U-Boot is required. A bootable image can be generated by running `run.sh custom`.
After generating the image, copy the Armbian ROOTFS into the InsomWRT image and update /etc/fstab accordingly.
So far, Armbian runs correctly in my testing. However, further testing and improvements are needed especially to reduce write operations to the SD card.
```
root@aml-s9xx-box:~# lsblk -f
NAME        FSTYPE FSVER LABEL  UUID                                 FSAVAIL FSUSE% MOUNTPOINTS
mmcblk1
├─mmcblk1p1 vfat   FAT16 BOOT   1C34-0D25                             200.9M    18% /boot
└─mmcblk1p2 ext4   1.0   ROOTFS 6f2edfb1-adb2-4f1b-8087-46d189763c9b    5.2G    20% /var/log.hdd
                                                                                    /
zram0
root@aml-s9xx-box:~# uname -a
Linux aml-s9xx-box 6.1.66-DBAI #1 SMP PREEMPT Fri Nov 29 09:52:27 +07 2024 aarch64 GNU/Linux
root@aml-s9xx-box:~# uptime
 01:44:24 up 19 min,  1 user,  load average: 0.00, 0.00, 0.00
root@aml-s9xx-box:~# cat /etc/os-release
PRETTY_NAME="Armbian 26.2.0-trunk.563 trixie"
NAME="Debian GNU/Linux"
VERSION_ID="13"
VERSION="13 (trixie)"
VERSION_CODENAME=trixie
DEBIAN_VERSION_FULL=13.3
ID=debian
HOME_URL="https://www.armbian.com"
SUPPORT_URL="https://forum.armbian.com"
BUG_REPORT_URL="https://www.armbian.com/bugs"
ARMBIAN_PRETTY_NAME="Armbian 26.2.0-trunk.563 trixie"
root@aml-s9xx-box:~#
```
