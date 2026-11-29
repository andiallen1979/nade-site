EAPI=8

DESCRIPTION="Steam Deck GRUB kernel parameters and drop-in loader for nade"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"

RDEPEND="sys-boot/grub"

S="${WORKDIR}"

src_install() {
    insinto /etc/default/grub.d
    doins "${FILESDIR}/98-nade-deck.cfg"
}

pkg_postinst() {
    local grub_def="${EROOT}/etc/default/grub"

    if [[ -f "${grub_def}" ]] && ! grep -q '/etc/default/grub.d/\*.cfg' "${grub_def}"; then
        cat <<'HOOK' >> "${grub_def}"

# Source modular drop-ins (nade / fragtoo-handheld-deck)
for cfg in /etc/default/grub.d/*.cfg; do
    [ -r "$cfg" ] && . "$cfg"
done
HOOK
        elog "Added /etc/default/grub.d/*.cfg loader hook to /etc/default/grub."
    fi

    elog "Run 'grub-mkconfig -o /boot/grub/grub.cfg' to apply Steam Deck kernel flags."
}
