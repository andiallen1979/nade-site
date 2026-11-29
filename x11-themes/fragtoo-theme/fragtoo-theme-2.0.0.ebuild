EAPI=8

DESCRIPTION="Meta-package for Fragtoo Ronan/Ruby themes, wallpapers, and GRUB"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64 amd64"
IUSE="+wallpaper +plasma +grub"

RDEPEND="
	wallpaper? ( ~x11-themes/fragtoo-theme-wallpaper-1.0.0 )
	plasma? ( ~x11-themes/fragtoo-theme-plasma-1.0.0 )
	grub? ( ~x11-themes/fragtoo-theme-grub-1.0.0 )
"
