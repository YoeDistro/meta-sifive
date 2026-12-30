#
# SiFive Consolidated u-boot Customizations
#
# We supports four machines here: qemuriscv64, hfp550, unmatched, unleashed
# Each machine has its own section below.
#
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# *** HiFive Premier P550 ***
PV:hifive-premier-p550 = "2024.01"
SRCREV:hifive-premier-p550 = "6c8f710028e52709b29b70809131509f2edfb1e5"

SRC_URI_RISCV:hifive-premier-p550 = ""
SRC_URI:hifive-premier-p550 = " \
    git://github.com/eswincomputing/u-boot.git;protocol=https;branch=u-boot-${PV}-EIC7X;tag=EIC7X-2025.01 \
    file://0001-riscv-hifive_premier_p550-Update-boot-media-sequence.patch \
    file://0002-riscv-dts-eic770x-Fix-issues-running-upstream-OpenSB.patch \
    file://0003-riscv-p550-Use-ns16550-serial-driver-instead-of-eswi.patch \
    file://0004-riscv-cpu-eic7700-cache-Correct-cache-flush-size.patch \
    file://0001-Add-support-for-OpenSSL-Provider-API.patch \
"

PATCHTOOL:hifive-premier-p550 = "git"

do_deploy:append:hifive-premier-p550() {
    install -m 755 "${B}/u-boot.dtb" "${DEPLOYDIR}/u-boot.dtb"
}

# *** Unmatched _AND_ Unleashed (freedom-u540) ***
DEPENDS:append = "${@bb.utils.contains_any('MACHINE', 'unmatched freedom-u540', ' opensbi', '', d)}"

do_compile[depends] += "${@bb.utils.contains_any('MACHINE', 'unmatched freedom-u540', 'opensbi:do_deploy', '', d)}"

do_compile:prepend() {
    case "${MACHINE}" in
        unmatched|freedom-u540)
            export OPENSBI="${DEPLOY_DIR_IMAGE}/fw_dynamic.bin"
            ;;
    esac
}

# *** Unmatched ONLY ***
SRC_URI:append:unmatched = " file://0005-riscv-dts-Add-few-PMU-events.patch"
