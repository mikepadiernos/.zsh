# NVIDIA module

This document covers [modules/.zsh_nvidia](../../modules/.zsh_nvidia), which handles NVIDIA PRIME render offload on hybrid-graphics laptops.

## Main behavior

- in desktop sessions (`DISPLAY` or `WAYLAND_DISPLAY` set) **and** when the NVIDIA driver is loaded (`/proc/driver/nvidia/version` exists), exports the offload variables for the whole shell:
  `__NV_PRIME_RENDER_OFFLOAD=1`, `__GLX_VENDOR_LIBRARY_NAME=nvidia`, `__VK_LAYER_NV_optimus=NVIDIA_only`
- `nvidia-offload <cmd>` runs a single command on the NVIDIA GPU
- `steam-nvidia` runs Steam on the NVIDIA GPU; in desktop sessions `steam` is aliased to it

The driver check reads `/proc` instead of calling `nvidia-smi`, which took ~90 ms per shell and can wake a sleeping discrete GPU.

## Usage

```bash
nvidia-offload glxinfo -B | grep 'OpenGL renderer'
steam
```
