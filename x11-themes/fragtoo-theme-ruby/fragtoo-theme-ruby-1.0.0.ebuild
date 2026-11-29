EAPI=8

DESCRIPTION="Fragtoo Ruby — Dusk Watch theme (Light & Dark color schemes, CSS, and wallpapers)"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

S="${WORKDIR}"

src_install() {
	insinto /usr/share/fragtoo-theme
	doins "${FILESDIR}/ruby-light.css"
	doins "${FILESDIR}/ruby-dark.css"
	doins "${FILESDIR}/ruby-light.png"
	doins "${FILESDIR}/ruby-dark.png"

	insinto /usr/share/color-schemes
	doins "${FILESDIR}/RubyLight.colors"
	doins "${FILESDIR}/RubyDark.colors"

	insinto /usr/share/wallpapers/Ruby-Dusk-Watch-Day
	newins "${FILESDIR}/ruby-light-meta.json" metadata.json
	insinto /usr/share/wallpapers/Ruby-Dusk-Watch-Day/contents/images
	newins "${FILESDIR}/ruby-light.png" 1280x800.png

	insinto /usr/share/wallpapers/Ruby-Dusk-Watch-Night
	newins "${FILESDIR}/ruby-dark-meta.json" metadata.json
	insinto /usr/share/wallpapers/Ruby-Dusk-Watch-Night/contents/images
	newins "${FILESDIR}/ruby-dark.png" 1280x800.png

	insinto /usr/share/wallpapers/Ruby-Dusk-Watch
	newins "${FILESDIR}/ruby-dynamic-meta.json" metadata.json
	insinto /usr/share/wallpapers/Ruby-Dusk-Watch/contents/images
	newins "${FILESDIR}/ruby-light.png" 1280x800.png
	insinto /usr/share/wallpapers/Ruby-Dusk-Watch/contents/images_dark
	newins "${FILESDIR}/ruby-dark.png" 1280x800.png
}
