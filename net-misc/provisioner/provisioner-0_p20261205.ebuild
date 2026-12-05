# Copyright 2026 Björn Busse <bj.rn@baerlin.eu>
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 go-module

DESCRIPTION="First-boot provisioning endpoint and client"
HOMEPAGE="https://github.com/bbusse/provisioner"

# Pinned like openwrt-config's feed/provisioner, bump both together
EGIT_REPO_URI="https://github.com/bbusse/provisioner.git"
EGIT_BRANCH="dev"
EGIT_COMMIT="8903af5e246ed0a67758114997a11d702ed9c27b"

LICENSE="BSD"
LICENSE+=" Apache-2.0 MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

BDEPEND=">=dev-lang/go-1.26:="

src_unpack() {
	git-r3_src_unpack
	go-module_live_vendor
}

src_compile() {
	CGO_ENABLED=0 ego build -trimpath -ldflags "-s -w" -o ${PN} ./cmd/provisioner
}

src_test() {
	ego test ./...
}

src_install() {
	dosbin ${PN}
}
