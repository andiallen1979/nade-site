EAPI=8

DESCRIPTION="Fragtoo Ronan/Ruby CSS themes and Plasma theme switcher"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

RDEPEND="!<x11-themes/fragtoo-theme-2.0.0"

S="${WORKDIR}"

src_install() {
	insinto /usr/share/fragtoo-theme
	doins "${FILESDIR}/ronan.css"
	doins "${FILESDIR}/ruby.css"

	dobin "${FILESDIR}/fragtoo-theme"

	keepdir /etc/fragtoo-theme
	dosym /usr/share/fragtoo-theme/ruby.css /etc/fragtoo-theme/active.css
}
