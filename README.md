# Infinity Hardware — kernel

The Linux kernel configuration and patches of the hardware systems made by
[Anantar Ultimate](https://anantarultimate.com/). Licensed under GPL-2.0 (see `LICENSE`), the same as Linux.

## What these systems are for

**[Infinity Core](https://anantarultimate.com/infinity-core.html)** is our music server for Mac, Windows, Linux and
Home Assistant. Your files, network folders, UPnP / DLNA media servers and internet radio in one library, played
bit-perfect on your DAC, your DAP or any speaker (AirPlay, Cast, UPnP), and controlled from the desktop app, any browser
or the phone app. Always free.

**[Infinity Link](https://anantarultimate.com/infinity-link.html)** is how Infinity Core plays on other devices:
bit-perfect with native DSD to iBasso DAPs running [Infinity OS](https://anantarultimate.com/infinity-os.html), to phones
and tablets with [Infinity Core for Mobile](https://anantarultimate.com/infinity-core-mobile.html), and to a USB DAC on
[Infinity Zero](https://anantarultimate.com/infinity-zero.html), at home or away (Link Anywhere, encrypted).

Infinity Hardware gives that music a computer of its own.
**[CoreOS](https://anantarultimate.com/coreos.html)** (coming soon) turns an Intel or AMD mini PC into a dedicated
Infinity Core server. The system runs from RAM with Infinity Core alone on it. The kernel here keeps only what that job
needs: serving music over the wired network, the computer's own disks, and playing a USB DAC.

## Folders

| Folder | System | Kernel |
|---|---|---|
| [`x86/6.12/`](x86/6.12/) | CoreOS for Intel / AMD mini PCs | Linux 6.12 LTS (exact version in `VERSION`) |

There is one folder per kernel series. A point release (6.12.113 → 6.12.119) changes `VERSION` in place, and a new
series gets a folder of its own. Each released system image is tagged here as `coreos-<version>`, which marks the kernel
source of that image.
