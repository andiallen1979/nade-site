# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Handheld Maliit keyboard layout, dock toggle script, and launcher for FragOS/nade"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
SRC_URI=""
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	app-i18n/maliit-keyboard
"

src_install() {
	insinto /usr/share/maliit/keyboard2/layouts
	doins "${FILESDIR}/fragtoo-deck.qml"

	dobin "${FILESDIR}/fragtoo-osk-toggle"

	insinto /usr/share/applications
	doins "${FILESDIR}/fragtoo-osk-toggle.desktop"
}
