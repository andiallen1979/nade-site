EAPI=8

DESCRIPTION="Steam Deck Gamescope session, OOBE, and Desktop user setup for nade"
HOMEPAGE="https://fragtoo.com"
S="${WORKDIR}"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	games-util/steam-launcher
	gui-wm/gamescope
	sys-apps/fragos-runparts
"

src_install() {
	dobin "${FILESDIR}/gamescope-session"
	dobin "${FILESDIR}/nade-desktop-oobe"

	exeinto /usr/libexec
	doexe "${FILESDIR}/nade-create-desktop-user"

	insinto /usr/share/wayland-sessions
	doins "${FILESDIR}/gamescope-session.desktop"

	insinto /etc/xdg/autostart
	doins "${FILESDIR}/nade-desktop-oobe.desktop"

	insinto /etc/sddm.conf.d
	doins "${FILESDIR}/10-nade-default.conf"
}
