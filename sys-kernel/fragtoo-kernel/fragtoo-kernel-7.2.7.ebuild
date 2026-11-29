# Copyright 2026 Nade / FragOS
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit kernel-build

VALVE_TAG="7.2.7-valve2"

DESCRIPTION="Fragtoo Linux 7.2.7 kernel with Valve SteamOS 3.9.6 (${VALVE_TAG}) config and handles"
HOMEPAGE="https://github.com/evlaV/linux-integration"
SRC_URI="
	valve? ( https://github.com/evlaV/linux-integration/archive/refs/tags/${VALVE_TAG}.tar.gz -> linux-integration-${VALVE_TAG}.tar.gz )
	!valve? ( https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-${PV}.tar.xz )
"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+valve rust debug"
RESTRICT="mirror"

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

S="${WORKDIR}/linux-integration-${VALVE_TAG}"

pkg_setup() {
	if use valve; then
		S="${WORKDIR}/linux-integration-${VALVE_TAG}"
	else
		S="${WORKDIR}/linux-${PV}"
	fi
}

src_prepare() {
	default

	cp "${FILESDIR}/steamos-7.2.7.config" .config || die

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
		"${FILESDIR}/nade-overrides.config"
		"${WORKDIR}/flags.config"
	)

	kernel-build_merge_configs "${merge_configs[@]}"
}
