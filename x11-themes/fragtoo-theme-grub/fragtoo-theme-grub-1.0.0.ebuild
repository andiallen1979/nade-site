EAPI=8

DESCRIPTION="Fragtoo 1280x800 GRUB boot background and config drop-in"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

RDEPEND="!<x11-themes/fragtoo-theme-2.0.0"

S="${WORKDIR}"

src_install() {
	insinto /usr/share/grub/themes/fragtoo
	doins "${FILESDIR}/background.png"

	insinto /etc/default/grub.d
	doins "${FILESDIR}/99-fragtoo-theme.cfg"
}
