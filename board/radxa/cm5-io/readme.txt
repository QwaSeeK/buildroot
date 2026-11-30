Radxa CM5 with Radxa CM5 IO Board
================================

https://docs.radxa.com/en/som/cm/cm5

Build
-----

  make radxacm5io_defconfig
  make

Write the microSD card
---------------------

Replace /dev/sdX with the unmounted microSD card device:

  sudo dd if=output/images/sdcard.img of=/dev/sdX bs=4M conv=fsync status=progress

Boot
----

Insert the card into the IO board and power it on. Use a 3.3 V serial
adapter on debug UART2 at 1500000 baud, 8N1. Log in as root with no
password. A separate login prompt is available on HDMI (tty1); attach a
USB keyboard to log in locally. Ethernet uses DHCP.

Kernel console output is limited to errors and more severe messages with
quiet (equivalent to loglevel=4 in this kernel). The full kernel log remains
available through dmesg. To show informational messages on the consoles
temporarily, run dmesg -n 7.

Boot to the login prompt, the debug UART console, HDMI login, USB keyboard
input, a Gigabit Ethernet full-duplex link, IPv4 connectivity and DNS
resolution have been verified on hardware. Other interfaces still require
testing.
