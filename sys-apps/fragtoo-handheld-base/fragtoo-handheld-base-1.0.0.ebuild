# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit udev

DESCRIPTION="Handheld system tuning, udev uinput rules, and inputplumber boot support for FragOS/nade"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
SRC_URI=""
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="systemd"

RDEPEND="
	virtual/udev
	systemd? ( sys-apps/systemd )
"

src_install() {
	insinto /etc/sysctl.d
	doins "${FILESDIR}/20-sched.conf" \
		"${FILESDIR}/30-vm.conf" \
		"${FILESDIR}/30-splitlock.conf"

	insinto "$(get_udevdir)/rules.d"
	doins "${FILESDIR}/99-fragtoo-uinput.rules"

	exeinto /usr/libexec/fragtoo-handheld
	doexe "${FILESDIR}/fragtoo-dpad-arrow-mode"

	if use systemd && [[ -e "${EROOT}/etc/systemd/system/inputplumber.service" ]]; then
		insinto /etc/systemd/system/multi-user.target.wants
		dosym ../inputplumber.service /etc/systemd/system/multi-user.target.wants/inputplumber.service
	fi
}

pkg_postinst() {
	udev_reload
	udevadm trigger --subsystem-match=misc --attr-match=name=uinput 2>/dev/null || true
	sysctl --system >/dev/null 2>&1 || true
}

pkg_postrm() {
	udev_reload
}
