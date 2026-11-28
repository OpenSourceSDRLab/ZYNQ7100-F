FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI:append = " file://platform-top.h file://bsp.cfg"
SRC_URI += "file://user_2024-10-01-14-18-00.cfg \
            file://user_2024-10-02-06-25-00.cfg \
            file://user_2024-10-02-12-34-00.cfg \
            file://user_2024-10-02-13-14-00.cfg \
            file://user_2024-10-02-13-20-00.cfg \
            "

