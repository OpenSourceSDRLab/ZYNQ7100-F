FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " file://bsp.cfg"
KERNEL_FEATURES:append = " bsp.cfg"
SRC_URI += "file://user_2024-10-01-14-22-00.cfg \
            file://user_2024-10-02-02-03-00.cfg \
            file://user_2024-10-02-02-34-00.cfg \
            file://user_2024-10-02-05-12-00.cfg \
            "

