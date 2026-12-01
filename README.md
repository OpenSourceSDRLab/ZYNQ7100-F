<p><a href="https://www.opensourcesdrlab.com"><img src="images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# ZYNQ7100-F

Schematic, board drawings, pin assignments, Vivado / Vitis 2023.1 demo designs and prebuilt files for the **OpenSourceSDRLab ZYNQ7100-F**, a Xilinx Zynq-7000 XC7Z100 development board with an FMC HPC connector and a PCIe 2.0 x4 edge connector.

<p align="center">
  <img src="images/ZYNQ7100-F-main.jpg" alt="ZYNQ7100-F" width="45%">
  <img src="images/ZYNQ7100-F-kit.jpg" alt="ZYNQ7100-F with 12 V power adapter, USB cables, card reader and microSD card" width="45%">
</p>

## About the board

- SoC: Xilinx Zynq-7000 **XC7Z100-2FFG900** (dual Cortex-A9 + Kintex-7-class fabric, 16 GTX transceivers)
- Memory: 1 GB DDR3 on the PS, 1 GB DDR3 on the PL, 8 GB eMMC, 2 x 32 MB QSPI flash, 256 Kbit EEPROM, microSD slot
- Expansion: **FMC HPC** (34 differential pairs and 8 GTX lanes), **PCIe 2.0 x4** edge connector, 2 x **SFP+**, 2 x SATA, 40-pin 2.54 mm I/O header
- Video: HDMI output (**ADV7511**), HDMI input (**ADV7611**), 2-lane MIPI CSI camera connector
- Network and USB: Gigabit Ethernet on the PS and on the PL (RTL8211F), USB 2.0 host / device (USB3320)
- Debug: on-board USB JTAG + UART (FT2232HQ, USB Type-C)
- Other: 4 PL keys, PL LEDs, 4-wire PWM fan, boot-mode DIP switch
- Power: 12 V DC (10 to 14 V) or from the PCIe slot; board size 202.8 x 106.7 x 39.5 mm
- Software: Vivado / Vitis **2023.1**

<p align="center">
  <img src="images/ZYNQ7100-F-board-outline.png" alt="ZYNQ7100-F board outline and dimensions" width="55%">
  <img src="images/ZYNQ7100-F-block-diagram.png" alt="ZYNQ7100-F block diagram" width="40%">
</p>

## RF cards for this board

This board is the XC7Z100 "7100" carrier used by these OpenSourceSDRLab FMC card repositories. Their reference designs for it are kept there and are not repeated here:

| FMC card | Repository |
|---|---|
| FMC-ADRV9009 | <https://github.com/OpenSourceSDRLab/FMC-ADRV9009> (folder `vivado/7100`) |
| FMC-AD9371 | <https://github.com/OpenSourceSDRLab/FMC-AD9371> (folder `vivado/7100_MAX`) |
| FMC AD936x card | `vivado/fmc-ad936x` in this repository; card files in <https://github.com/OpenSourceSDRLab/FMC-AD936X> |

Looking for a board with the RF transceiver already on it? See [XC7Z100-ADRV9009](https://github.com/OpenSourceSDRLab/XC7Z100-ADRV9009), [XC7Z100-ADRV9371](https://github.com/OpenSourceSDRLab/XC7Z100-ADRV9371) and [7100-2xAD9361](https://github.com/OpenSourceSDRLab/7100-2xAD9361). These are different boards; do not load their images on this one.

## Quick start

1. Download a prebuilt package from the [Releases](../../releases) page.
2. Copy the `BOOT.bin` of a demo (for example `01_Hello_World`) to a FAT32 microSD card and set the DIP switch to SD boot (`11`; ON = 0).
3. Connect the DEBUG USB port, open the serial port at 115200 8N1 and switch on the 12 V supply.

The full steps are in the **[Quick Start Guide](docs/Quick-Start-Guide.md)** ([PDF](docs/Quick-Start-Guide.pdf)).

## Repository layout

| Path | Contents |
|---|---|
| `hardware/` | Schematic, dimension drawing and component placement drawing (PDF), FPGA pin assignments and trace lengths (CSV) |
| `vivado/pl/` | 13 PL-only demos: LEDs, keys, PLL, RAM / ROM / FIFO, PL DDR3, GTX (IBERT, Aurora), 10 G Ethernet |
| `vivado/soc/` | 27 Zynq PS + PL demos (Vivado project and Vitis application sources) |
| `vivado/factory-test/` | Test designs: MIPI to HDMI, HDMI loopback with PCIe capture, lwIP echo |
| `vivado/fmc-ad936x/` | Vivado design for an AD936x FMC card on this carrier (based on the Analog Devices HDL library) |
| `linux/` | PetaLinux 2023.1 board configuration, device tree and the Vivado design of the Linux hardware |
| `docs/` | Quick Start Guide (Markdown and PDF) |
| `images/` | Product photos, board outline and block diagram |

## Downloads (Releases)

| File | Contents |
|---|---|
| `ZYNQ7100-F_PL-demos_prebuilt_Vivado2023.1.zip` | Bitstreams and debug probes of the PL-only demos |
| `ZYNQ7100-F_SoC-demos_prebuilt_Vivado2023.1.zip` | `BOOT.bin`, FSBL and QSPI programming scripts of the PS + PL demos |
| `ZYNQ7100-F_factory-test_prebuilt_Vivado2023.1.zip` | Prebuilt factory test designs |
| `SHA256SUMS.txt` | SHA-256 checksums of the files above |

Check a download with `shasum -a 256 -c SHA256SUMS.txt` (macOS / Linux) or `certutil -hashfile <file> SHA256` (Windows).

## Licence

Files created by OpenSourceSDRLab are released under the [Apache License 2.0](LICENSE). Parts of the designs come from Xilinx/AMD, Digilent, Analog Devices, Alex Forencich and others and remain under their own licences; see [NOTICE.md](NOTICE.md).

## Support

- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>
- Blog and user manuals: <https://blog.opensourcesdrlab.com>

---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
