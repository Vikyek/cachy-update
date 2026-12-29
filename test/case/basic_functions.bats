export ARCH_UPDATE_LIBDIR="${PWD}/src/lib"

@test "version" {
	XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}" src/arch-update.sh --version
}

@test "help" {
	XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}" src/arch-update.sh --help
}

@test "tray icon style punk" {
	tmp_cfg_dir="$(mktemp -d)"
	mkdir -p "${tmp_cfg_dir}/arch-update"
	printf 'TrayIconStyle=punk\n' > "${tmp_cfg_dir}/arch-update/arch-update.conf"
	result="$(XDG_CONFIG_HOME="${tmp_cfg_dir}" name=arch-update bash -c 'source src/lib/config.sh && echo "${tray_icon_style}"')"
	rm -rf "${tmp_cfg_dir}"
	[ "${result}" = "punk" ]
}
