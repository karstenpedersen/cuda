# CUDA

Playing around with CUDA on NixOS.

## Setup

It is recommended to use the [nix-community cache](https://app.cachix.org/cache/nix-community).

```shell
cachix use nix-community
```

## nvidia-smi output

```shell
nvidia-smi
Wed Nov 19 23:33:30 2025
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.95.05              Driver Version: 580.95.05      CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce GTX 1660 Ti     Off |   00000000:01:00.0  On |                  N/A |
| N/A   41C    P8              5W /   80W |      32MiB /   6144MiB |      3%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+
```

## Resources

- https://docs.nvidia.com/cuda/cuda-c-programming-guide/
- https://medium.com/@snshyam/cuda-programming-series-matrix-multiplication-on-the-gpu-c9f0a42504ef
- https://nixos.wiki/wiki/CUDA
- https://nixos.wiki/wiki/Nvidia
