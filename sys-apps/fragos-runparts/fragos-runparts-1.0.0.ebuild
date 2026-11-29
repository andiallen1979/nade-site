EAPI=8

DESCRIPTION="FragOS/nade runtime session hooks, multi-user Game Mode switcher, SDDM PAM policy, and Flathub first-boot"
HOMEPAGE="https://github.com/andiallen1979/nade-site"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 amd64"
IUSE="+nopass +gamemode +flatpak"

RDEPEND="
    sys-apps/acl
    gamemode? ( gui-wm/gamescope )
    flatpak? (
        sys-apps/flatpak
        kde-plasma/discover[flatpak]
    )
"

S="${WORKDIR}"

src_install() {
    insinto /usr/lib/sysusers.d
    newins "${FILESDIR}/fragos-runparts.sysusers" fragos-runparts.conf

    if use gamemode; then
        dobin "${FILESDIR}/steamos-session-select"
        dobin "${FILESDIR}/gamescope-session"

        insinto /usr/share/wayland-sessions
        doins "${FILESDIR}/gamescope-session.desktop"
        insinto /etc/sudoers.d
        insopts -m0440
        newins "${FILESDIR}/fragos-session-switch.sudoers" fragos-session-switch
        insopts -m0644
    fi

    if use flatpak; then
        dobin "${FILESDIR}/fragos-firefox-stub"

        insinto /usr/share/applications
        doins "${FILESDIR}/fragos-firefox-installer.desktop"

        insinto /usr/lib/systemd/system
        doins "${FILESDIR}/fragos-flathub-firstboot.service"
    fi
}

pkg_postinst() {
    local pam_file="${EROOT}/etc/pam.d/sddm"
    local pam_rule="auth sufficient pam_succeed_if.so user ingroup nopasswdlogin # fragos-runparts"

    if command -v systemd-sysusers >/dev/null 2>&1; then
        systemd-sysusers fragos-runparts.conf
    fi

    if [[ -f "${pam_file}" ]]; then
        sed -i '/# fragos-runparts$/d' "${pam_file}"
        if use nopass; then
            sed -i "1a ${pam_rule}" "${pam_file}"
            elog "SDDM passwordless login enabled for group 'nopasswdlogin' (USE=nopass)."
        else
            elog "SDDM passwordless login disabled (USE=-nopass); password entry required."
        fi
    fi

    if use flatpak && command -v systemctl >/dev/null 2>&1; then
        systemctl enable fragos-flathub-firstboot.service >/dev/null 2>&1 || true
    fi
}

pkg_postrm() {
    local pam_file="${EROOT}/etc/pam.d/sddm"
    if [[ -z "${REPLACED_BY_VERSION}" && -f "${pam_file}" ]]; then
        sed -i '/# fragos-runparts$/d' "${pam_file}"
    fi
}
