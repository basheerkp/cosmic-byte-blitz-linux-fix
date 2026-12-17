# Cosmic Byte Blitz Linux Fix

A Linux workaround for the Cosmic Byte Blitz USB Dongle, which mostly fails to register controller inputs correctly as the system is identified as an Android bec of the linux kernel.

Tested on:
- CachyOS (Arch Linux)
- Linux kernel: CachyOS BORE
- Cosmic Byte Blitz Controller

## Problem

When using the USB Dongle on Linux:
- The controller may be detected as a keyboard/mouse.
- Gamepad inputs may not register.
- Button mapping may be incorrect.

## Fix

The workaround uses the Linux `xpad` driver and registers the receiver's USB ID:

Install the xpad driver using : 
- `sudo pacman -S xpad` for arch
- `sudo apt install xpad` for ubuntu/debian
- `sudo dnf install xpad` for fedora
  
```bash
sudo modprobe xpad
echo "0283 0001" | sudo tee /sys/bus/usb/drivers/xpad/new_id
```

This allows the receiver to bind to the XInput driver.

## Persistent Fix

A systemd service can automate the driver setup during boot.

See `cosmic-byte-blitz.service`.

## Disclaimer

This is an unofficial community workaround, I found this from `https://github.com/TRAPGAMER99/fix-cosmic-byte-blitz-on-linux` and turned it to a one time setup service instead a script you have to run on every boot, Thanks to `www.github.com/TRAPGAMER99`. It is not affiliated with Cosmic Byte.
