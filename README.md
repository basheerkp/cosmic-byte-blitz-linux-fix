# Cosmic Byte Blitz Linux Fix

A Linux workaround for the Cosmic Byte Blitz wireless USB receiver, which may fail to register controller inputs correctly.

Tested on:
- CachyOS (Arch Linux)
- Linux kernel: CachyOS BORE
- Cosmic Byte Blitz Tri-Mode Controller

## Problem

When using the 2.4 GHz USB receiver on Linux:
- The controller may be detected as a keyboard/mouse.
- Gamepad inputs may not register.
- Button mapping may be incorrect.

## Fix

The workaround uses the Linux `xpad` driver and registers the receiver's USB ID:

```bash
sudo modprobe xpad
echo "0283 0001" | sudo tee /sys/bus/usb/drivers/xpad/new_id
```

This allows the receiver to bind to the XInput driver.

## Persistent Fix

A systemd service can automate the driver setup during boot.

See `cosmic-byte-blitz.service`.

## Disclaimer

This is an unofficial community workaround. It is not affiliated with Cosmic Byte.

Hardware revisions, receiver firmware and kernel versions may affect compatibility.
