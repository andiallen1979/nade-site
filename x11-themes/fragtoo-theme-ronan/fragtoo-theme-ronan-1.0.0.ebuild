EAPI=8

DESCRIPTION="Fragtoo Ronan — Arena Vault theme (Light & Dark color schemes, CSS, and wallpapers)"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

S="${WORKDIR}"

src_install() {
	insinto /usr/share/fragtoo-theme
	doins "${FILESDIR}/ronan-light.css"
	doins "${FILESDIR}/ronan-dark.css"
	doins "${FILESDIR}/ronan-light.png"
	doins "${FILESDIR}/ronan-dark.png"

	insinto /usr/share/color-schemes
	doins "${FILESDIR}/RonanLight.colors"
	doins "${FILESDIR}/RonanDark.colors"

	insinto /usr/share/wallpapers/Ronan-Arena-Vault-Day
	newins "${FILESDIR}/ronan-light-meta.json" metadata.json
	insinto /usr/share/wallpapers/Ronan-Arena-Vault-Day/contents/images
	newins "${FILESDIR}/ronan-light.png" 1280x800.png

	insinto /usr/share/wallpapers/Ronan-Arena-Vault-Night
	newins "${FILESDIR}/ronan-dark-meta.json" metadata.json
	insinto /usr/share/wallpapers/Ronan-Arena-Vault-Night/contents/images
	newins "${FILESDIR}/ronan-dark.png" 1280x800.png

	insinto /usr/share/wallpapers/Ronan-Arena-Vault
	newins "${FILESDIR}/ronan-dynamic-meta.json" metadata.json
	insinto /usr/share/wallpapers/Ronan-Arena-Vault/contents/images
	newins "${FILESDIR}/ronan-light.png" 1280x800.png
	insinto /usr/share/wallpapers/Ronan-Arena-Vault/contents/images_dark
	newins "${FILESDIR}/ronan-dark.png" 1280x800.png
}
