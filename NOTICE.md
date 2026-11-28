# Third-party notices

This repository and its release files contain work by OpenSourceSDRLab together with third-party software. The Apache License 2.0 in [LICENSE](LICENSE) applies **only** to the files created by OpenSourceSDRLab:

- `docs/`, `hardware/`, `images/`, `README.md`, `linux/petalinux/system-user.dtsi` (board additions)
- in `vivado/pl/` (except `14_XAUI_UDP`): the HDL, simulation, constraint and script files in the `rtl/`, `sim/`, `xdc/` and `python/` folders, except vendor-generated files and files that carry another copyright notice
- in `vivado/soc/`, `vivado/factory-test/` and `vivado/fmc-ad936x/`: the board constraint files, the breathing-LED, block-RAM and fan HDL, the preset `.tcl` files and the application sources that carry no third-party notice

All other files keep their original copyright notices and licences, which have not been changed:

| Component | Files | Owner | Licence |
|---|---|---|---|
| Vivado IP cores, block designs, generated files, example designs (IBERT) and standalone BSP code | `*.xci`, `*.bd`, `*.xsa` and files generated from them, `vivado/pl/10_ibert_gtx/`, and the Xilinx parts of every prebuilt file | Xilinx, Inc. / AMD | Xilinx/AMD licence terms and the notices in each file |
| Platform, linker, lwIP example and TFTP sources derived from Xilinx examples | `platform*.c/.h`, `lscript.ld`, `echo.c`, `lwip_example_*`, `xilinx-gamma-coeff.h` and other files with a Xilinx notice | Xilinx, Inc. / AMD | as stated in each file header |
| `mmcme2_drp.v` and the `axi_dynclk` IP | `my_ip/axi_dynclk_v1_0/` | Xilinx, Inc. and Digilent | as stated in the files |
| `rgb2dvi` and `tmds` IP | `my_ip/rgb2dvi_*`, `my_ip/tmds_*` | Digilent (Elod Gyorgy and others) | as stated in each file header |
| Display controller and dynamic clock drivers | `display_ctrl/`, `dynclk/`, `display_demo.*` (also inside the `.xsa` files) | Digilent (Sam Bobrowicz and others) | as stated in each file header |
| Demosaic and gamma drivers | `demosaic.*`, `gamma_lut.*` | their authors (Greg Taylor and others named in the files) | as stated in each file header |
| verilog-ethernet (including the verilog-axis modules) | `vivado/pl/14_XAUI_UDP/rtl/` | Alex Forencich | MIT, see each file header |
| `ad_iobuf.v`; the HDL library needed by the AD936x design (not included) | `vivado/fmc-ad936x/` | Analog Devices, Inc. | as stated in the file header / the ADI HDL licences |
| FreeRTOS kernel (inside the prebuilt FreeRTOS demo) | Releases | Amazon.com, Inc. or its affiliates | MIT |
| lwIP (inside the prebuilt network demos) | Releases | Swedish Institute of Computer Science and contributors | BSD |
| PetaLinux project configuration | `linux/petalinux/project-spec/` | Xilinx, Inc. / AMD and the Yocto Project layers | as stated in the files (`meta-user/COPYING.MIT`) |

Not included, obtain from the owner:

- AMD Vivado / Vitis / PetaLinux 2023.1 and the XDMA PCIe drivers: <https://www.xilinx.com>
- the Analog Devices HDL library: <https://github.com/analogdevicesinc/hdl>
- the Digilent Vivado IP library

"Xilinx", "AMD", "Zynq", "Vivado", "Analog Devices" and "Digilent" are trademarks of their respective owners. They are used here only to describe compatibility and do not imply endorsement.
