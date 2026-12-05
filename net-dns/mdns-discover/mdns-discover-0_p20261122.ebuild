# Copyright 2026 Björn Busse <bj.rn@baerlin.eu>
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 go-module

DESCRIPTION="mDNS service discovery and relay"
HOMEPAGE="https://github.com/bbusse/mdns-discover"

# Pinned like openwrt-config's feed/mdns-discover, bump both together
EGIT_REPO_URI="https://github.com/bbusse/mdns-discover.git"
EGIT_BRANCH="dev"
EGIT_COMMIT="fab5d13d303789d964b074257ad9b2045fd971b3"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

BDEPEND=">=dev-lang/go-1.25:="

src_unpack() {
	git-r3_src_unpack
	go-module_live_vendor
}

src_compile() {
	CGO_ENABLED=0 ego build -trimpath -ldflags "-s -w" -o ${PN}
	# The page names the tool as it was called, so call it by its bare name
	PATH="${S}:${PATH}" ${PN} --man >${PN}.1 || die
}

src_test() {
	ego test ./...
}

src_install() {
	dobin ${PN}
	doman ${PN}.1
}
