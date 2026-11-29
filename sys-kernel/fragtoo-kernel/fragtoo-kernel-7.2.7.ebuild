# Copyright 2026 Nade / FragOS
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 kernel-build

DESCRIPTION="Fragtoo Linux 7.2.7 kernel with Valve SteamOS 3.9.6 (7.2.7-valve2) config and handles"
HOMEPAGE="https://gitlab.com/evlaV/linux-integration"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+valve rust debug"

EGIT_CLONE_TYPE="shallow"

BDEPEND="
	dev-libs/openssl
	sys-devel/bc
	sys-devel/bison
	sys-devel/flex
	virtual/libelf
	debug? ( dev-util/pahole )
	rust? (
		dev-lang/rust
		dev-util/bindgen
	)
"

src_unpack() {
	if use valve; then
		EGIT_REPO_URI="https://gitlab.com/evlaV/linux-integration.git"
		EGIT_COMMIT="31504582a073"
	else
		EGIT_REPO_URI="https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git"
		EGIT_COMMIT="v${PV}"
	fi
	git-r3_src_unpack
}

src_prepare() {
	default

	local variant="gentoo-valve"
	use valve && variant="valve2-neptune"

	cat > "${WORKDIR}/flags.config" <<-EOF
		CONFIG_LOCALVERSION="-fragtoo-${variant}"
	EOF

	if ! use rust; then
		cat >> "${WORKDIR}/flags.config" <<-EOF
			# CONFIG_RUST is not set
			# CONFIG_ANDROID_BINDER_IPC_RUST is not set
		EOF
	fi

	if ! use debug; then
		cat >> "${WORKDIR}/flags.config" <<-EOF
			CONFIG_DEBUG_INFO_NONE=y
			# CONFIG_DEBUG_INFO_DWARF5 is not set
			# CONFIG_DEBUG_INFO_BTF is not set
			# CONFIG_DEBUG_INFO_BTF_MODULES is not set
			# CONFIG_GDB_SCRIPTS is not set
		EOF
	fi

	local merge_configs=(
		"${FILESDIR}/steamos-7.2.7.config"
		"${FILESDIR}/nade-overrides.config"
		"${WORKDIR}/flags.config"
	)

	kernel-build_merge_configs "${merge_configs[@]}"
}
