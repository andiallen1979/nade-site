# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Maliit virtual keyboard framework layout directory placeholder for FragOS/nade"
HOMEPAGE="https://github.com/maliit/keyboard"
SRC_URI=""
S="${WORKDIR}"

LICENSE="LGPL-3"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	keepdir /usr/share/maliit/keyboard2/layouts
}
