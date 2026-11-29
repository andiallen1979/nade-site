# Copyright 2026 Nade / FragOS
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit kernel-build

VALVE_COMMIT="31504582a073"

DESCRIPTION="Fragtoo Linux 7.2.7 kernel with Valve SteamOS 3.9.6 (7.2.7-valve2) config and handles"
HOMEPAGE="https://gitlab.com/evlaV/linux-integration"
SRC_URI="
	valve? ( https://gitlab.com/evlaV/linux-integration/-/archive/${VALVE_COMMIT}/linux-integration-${VALVE_COMMIT}.tar.bz2 )
	!valve? ( https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-${PV}.tar.xz )
"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+valve rust debug"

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

pkg_setup() {
	if use valve; then
		S="${WORKDIR}/linux-integration-${VALVE_COMMIT}"
	else
		S="${WORKDIR}/linux-${PV}"
	fi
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
