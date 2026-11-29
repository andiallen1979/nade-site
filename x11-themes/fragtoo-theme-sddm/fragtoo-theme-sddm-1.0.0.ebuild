EAPI=8

DESCRIPTION="One-tap passwordless handheld SDDM theme for nade"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

RDEPEND="
    gui-apps/sddm
    sys-apps/fragos-runparts[nopass]
"

S="${WORKDIR}"

src_install() {
    insinto /usr/share/sddm/themes/fragtoo
    doins "${FILESDIR}/metadata.desktop"
    doins "${FILESDIR}/theme.conf"
    doins "${FILESDIR}/Main.qml"

    insinto /etc/sddm.conf.d
    doins "${FILESDIR}/10-fragtoo-theme.conf"
}
