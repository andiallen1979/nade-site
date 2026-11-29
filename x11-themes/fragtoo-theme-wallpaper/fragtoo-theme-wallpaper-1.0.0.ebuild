EAPI=8

DESCRIPTION="Fragtoo Ronan, Ruby, and dynamic Plasma 6 wallpapers (1280x800)"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

RDEPEND="!<x11-themes/fragtoo-theme-2.0.0"

S="${WORKDIR}"

src_install() {
	insinto /usr/share/wallpapers/Ronan
	newins "${FILESDIR}/ronan-metadata.json" metadata.json
	insinto /usr/share/wallpapers/Ronan/contents/images
	newins "${FILESDIR}/ronan.png" 1280x800.png

	insinto /usr/share/wallpapers/Ruby
	newins "${FILESDIR}/ruby-metadata.json" metadata.json
	insinto /usr/share/wallpapers/Ruby/contents/images
	newins "${FILESDIR}/ruby.png" 1280x800.png

	insinto /usr/share/wallpapers/Fragtoo
	newins "${FILESDIR}/fragtoo-metadata.json" metadata.json
	insinto /usr/share/wallpapers/Fragtoo/contents/images
	newins "${FILESDIR}/ronan.png" 1280x800.png
	insinto /usr/share/wallpapers/Fragtoo/contents/images_dark
	newins "${FILESDIR}/ruby.png" 1280x800.png
}
