---
title: ZYNQ7100-F Quick Start Guide
product: ZYNQ7100-F
doc_id: OSSDRLAB-ZYNQ7100-F-QSG
version: 1.0
date: 2026-11-28
repo: https://github.com/OpenSourceSDRLab/ZYNQ7100-F
---

<!-- ossl:header -->
<p><a href="https://www.opensourcesdrlab.com"><img src="../images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# ZYNQ7100-F Quick Start Guide

| Product | Document | Version | Date |
|---|---|---|---|
| ZYNQ7100-F | OSSDRLAB-ZYNQ7100-F-QSG | 1.0 | 2026-11-28 |
<!-- /ossl:header -->

## 1. Overview

The ZYNQ7100-F is a development board built around the Xilinx Zynq-7000 XC7Z100-2FFG900, with FMC HPC, PCIe 2.0 x4, SFP+, SATA, HDMI input and output, MIPI CSI and two Gigabit Ethernet ports. This guide shows how to power it up, run the prebuilt demos and rebuild them. The board silkscreen reads `RK-ZYNQ7100-F V1.0`.

<p align="center"><img src="../images/ZYNQ7100-F-board-outline.png" alt="Board outline" width="55%"></p>

## 2. What you need

| Item | Notes |
|---|---|
| ZYNQ7100-F board | |
| 12 V power supply | 3 A, barrel plug 5.5 x 2.1 / 2.5 mm; input range 10 to 14 V |
| USB Type-C cable | to the DEBUG port (JTAG and UART) |
| microSD card | USB 2.0 class card of 8 to 32 GB, formatted FAT32 |
| PC | with Vivado / Vitis 2023.1 from AMD for programming and rebuilding: <https://www.xilinx.com/support/download.html> |
| Serial terminal | any terminal program, for example MobaXterm or PuTTY |
| Optional | HDMI monitor and cables, Ethernet cables, USB keyboard or mouse, MIPI camera module (OV5640 type), SFP+ modules or cables, PCIe slot or PCIe expansion dock |
| Files | the packages on the [Releases](../../../releases) page |

The FT2232HQ driver is installed together with Vivado.

## 3. Board connectors

| Label | Function |
|---|---|
| +12V, POW KEY | power input and power switch |
| DEBUG | USB Type-C: JTAG and UART (FT2232HQ) |
| RST | reset key |
| SD CARD | microSD slot |
| PS ETH, PL ETH | Gigabit Ethernet on the processing system and on the FPGA fabric |
| HOST, OTG | USB 2.0 (Type-A host, Type-C device) |
| HDMI OUT, HDMI IN | ADV7511 output, ADV7611 input |
| MIPI CSI | 2-lane camera connector |
| SFP+1, SFP+2 | SFP+ cages (156.25 MHz reference clock) |
| SATA | two SATA connectors (150 MHz reference clock); no demo is provided |
| FMC HPC | FMC mezzanine connector; I/O voltage 2.5 V by default |
| 40 PIN | I/O header; 3.3 V by default |
| PCIE 2.0 x4 | edge connector (x8 mechanical form) |
| PL_KEY1 to PL_KEY4, PL LEDs | user keys and LEDs |

The I/O voltage of the FMC connector and the 40-pin header can be changed to 1.8 V, 2.5 V or 3.3 V only by changing resistors on the board; check the schematic first. Pin assignments are in `hardware/`.

## 4. Boot mode

The two-position DIP switch selects the boot device. **ON = 0.**

| Switch 1, 0 | Boot mode |
|---|---|
| 0 0 | JTAG |
| 1 0 | QSPI flash |
| 1 1 | SD card |

Only these three settings are supported.

## 5. First power-up

1. Set the DIP switch to the boot mode you want.

2. Connect the DEBUG port to the PC and open the new serial port at **115200 baud, 8 data bits, no parity, 1 stop bit**.

3. Connect the 12 V supply and press the power switch. The power LED lights; after the FPGA is configured the DONE LED lights.

> **Tip:** when the board is used in a PCIe slot it is powered by the slot, independently of the power switch.

## 6. Run a prebuilt Zynq demo

From `ZYNQ7100-F_SoC-demos_prebuilt_Vivado2023.1.zip`:

- **SD card:** copy the demo's `BOOT.bin` to a FAT32 microSD card, set the switch to SD boot and power on.
- **QSPI flash:** set the switch to JTAG, power on, edit the Vitis path in `program_qspi.bat` and run the script in the demo folder. Then power off, set the switch to QSPI and power on.

Start with `01_Hello_World`, which prints on the serial console.

## 7. Run a PL-only demo

From `ZYNQ7100-F_PL-demos_prebuilt_Vivado2023.1.zip`: set the switch to JTAG, open Vivado Hardware Manager, connect to the board and program the demo's `.bit`. Where a `.ltx` file is present, load it as the debug probes file to see the ILA and VIO cores.

The PLL and FIFO demos (`4_pll_test`, `7_1_fifo_std`, `7_2_fifo_fwft`) are for simulation and have no prebuilt bitstream.

## 8. Factory test designs

From `ZYNQ7100-F_factory-test_prebuilt_Vivado2023.1.zip`:

- **MIPI to HDMI** (`mipi_hdmi/`): connect an OV5640 MIPI camera module to MIPI CSI (check the ribbon orientation) and a monitor to HDMI OUT, then boot `BOOT.BIN` from SD card.
- **HDMI loopback with PCIe capture** (`hdmi_pcie_loopback/`): boot `BOOT.BIN` from SD card or QSPI, connect a video source to HDMI IN and a monitor to HDMI OUT, and fit the board in a PCIe slot or dock. A red LED shows that the PL DDR3 is calibrated and a green LED that the PCIe link is up. If the board is in a motherboard slot and is not detected, boot the computer completely and then restart it once, because configuration from SD card is slow. PC capture software uses the AMD/Xilinx XDMA driver, which is not included.
- **lwIP echo** (`lwip_echo/`): application for the Ethernet echo test; run it over JTAG from Vitis with `vivado/factory-test/lwip_echo/vivado/design_1_wrapper.xsa`.

## 9. Demo list and rebuilding

### PL-only demos (`vivado/pl/`)

| Folder | Subject |
|---|---|
| `1_led_flash`, `2_led_run`, `3_button_led` | LEDs and debounced keys |
| `4_pll_test` | clocking wizard |
| `5_dual_port_ram`, `6_signal_port_rom` | block RAM and ROM, ILA / VIO |
| `7_1_fifo_std`, `7_2_fifo_fwft` | FIFO modes (simulation) |
| `9_axi_ddr3_test` | PL DDR3 read / write through MIG |
| `10_ibert_gtx` | GTX eye scan with IBERT |
| `11_aurora_8b10b`, `12_aurora_64b66b` | Aurora serial links |
| `14_XAUI_UDP` | 10 Gigabit Ethernet UDP, built on verilog-ethernet |

Numbers 8 and 13 are not included.

### Zynq PS + PL demos (`vivado/soc/`)

| Folder | Subject |
|---|---|
| `01` to `05` | Hello World, EMIO GPIO and keys, GPIO interrupt, AXI GPIO |
| `06_CUSTOM_IP` | custom AXI IP (breathing LED) |
| `07` to `09` | UART interrupt loopback, timer interrupt, XADC |
| `10` to `13` | QSPI flash, IIC EEPROM, SD card, eMMC |
| `14` to `17` | dual core AMP, FreeRTOS, PS / PL block RAM, PL access to DDR |
| `18` to `21` | lwIP echo, TCP throughput, TFTP server, QSPI update over TCP |
| `22`, `23` | VDMA to HDMI output, MIPI camera to HDMI |
| `24` to `26` | PCIe throughput, PCIe to HDMI output, HDMI input and output over PCIe |
| `27_FOUR_LINE_FAN` | 4-wire fan control |

### Rebuild a Zynq demo

1. Open the `.xpr` in `Vivado/Project/` with Vivado 2023.1, generate the bitstream and export the hardware (`.xsa`). An exported `.xsa` is also in `Vitis/`.

2. In Vitis 2023.1 create a platform from the `.xsa`, create an application and add the files from `Vitis/Source/`.

3. Build, then run over JTAG or create `BOOT.bin` from the FSBL, bitstream and application.

> **Tip:** for the network demos (18 to 21) the prebuilt designs use the Xilinx `lwip211` library with three modified files for the board's Ethernet PHY support. The same three files are published in [XC7Z100-ADRV9371/baremetal/lwip211_v2_0](https://github.com/OpenSourceSDRLab/XC7Z100-ADRV9371/tree/main/baremetal/lwip211_v2_0); copy them over the library shipped with Vitis 2023.1.

### External IP libraries

| Project | Needs |
|---|---|
| `vivado/fmc-ad936x` | Analog Devices HDL library (`analog.com` IP cores): <https://github.com/analogdevicesinc/hdl> |
| `linux/vivado` | Digilent IP library (`PWM`, `axi_dynclk`): the Digilent `vivado-library` repository |
| `vivado/factory-test/mipi_hdmi`, `hdmi_pcie_loopback` | `axi_dynclk` and `rgb2dvi` from the Digilent library; copies are in `vivado/soc/23_MIPI_HDMI/Vivado/Source/my_ip/` and in the loopback project's `my_ip/` |

Add the library folder under *Settings > IP > Repository* in Vivado.

## 10. Linux

`linux/petalinux/` holds the PetaLinux 2023.1 `project-spec` configuration and device tree for this board, and `linux/vivado/` the hardware design. To build: create a PetaLinux 2023.1 Zynq project, replace its `project-spec/configs` and `project-spec/meta-user` with the ones here, import the exported `.xsa` with `petalinux-config --get-hw-description`, set the kernel source (Xilinx `linux-xlnx`, 2023.1) and run `petalinux-build`. A ready-made Linux image is not part of this release.

## 11. Support

- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>

<!-- ossl:footer -->
---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
<!-- /ossl:footer -->
