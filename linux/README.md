# Linux (PetaLinux 2023.1)

| Path | Contents |
|---|---|
| `petalinux/project-spec/` | PetaLinux 2023.1 configuration and the `meta-user` layer for this board |
| `petalinux/system-user.dtsi` | Board device tree additions |
| `vivado/` | Vivado 2023.1 design of the hardware used by Linux (needs the Digilent IP library) |

In `project-spec/configs/config`, set the local kernel source path to your own copy of Xilinx `linux-xlnx` (2023.1). Build steps are in section 10 of the [Quick Start Guide](../docs/Quick-Start-Guide.md). A prebuilt image is not published.
