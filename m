Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593873;
	b=Hco5HGq265aDXkB3Vh/qOlZF7xcv8VcxIEktNc8fGV5NfRMg4O3A+reefxuTIbRPz9wm
	 HA6EYq2W/hXunkd42PGxpoAFJoMKS+/9lf0DdxoKeePcTYZeL3T1a5r9TM5wLwF/6ccoG
	 xZF04+IaBZUMMme8qkoQelx9QbK9WaqUtbmkLkMDWK0SDVnpVEWQyKgsyDvOUREi1ZMOa
	 ISBIdlagWFERHSAaSTlRtd5NGt5eSHryedU29eUwNruw53thdR/scRrDaemt0tGGIw5N/
	 TxtQC+FMla4hj71i5toe1+v0dXJ6Vt4djf/jKagI1yQsHKg+/uxdZvBhcmWQ4iKdDZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593873;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=iWjElC7hgL4z4rRhsBS5xXW1DFQL+ZImUZ8wrLrCIA4=;
	b=Xa7vaWpow5tW+yWVTQvGvgWPQ8cc1eH/3r+q2tScAX2ubH27glIGuFWOSJGmn9ngCrZE
	 OOXBXLlWfHPSlYFf7hWFw17eFg5wLoHLJ9CbiHohRh4xNvG8io5i1ysQMVKislRt0NxSx
	 eOjNh+kNzFzMXYw64ybrGwHwlTaOYsOIj33Jd4g8e6eQRd2e46a4A7jMc2qm87z7DiyRh
	 fd3DjTNf9v7e+drkRwuhQsi+cDU0/tuvwnOe4Y9KWGs6tt57EzErbUT1wGyE/aoVdTY7k
	 pAq7DfVKpSoJZvYb2dak2NmnjRz5nMFQqGIYNPLIM2jsupat7okQ6uBUqDZYuwHg7WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT9dQON+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4284606A321;
	Sun,  6 Dec 2026 21:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT9dQON+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089551F0093B;
	Sun,  6 Dec 2026 21:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593873;
	bh=iWjElC7hgL4z4rRhsBS5xXW1DFQL+ZImUZ8wrLrCIA4=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=NT9dQON+K0teR8VKXCReZj2VkwyW0CiabAx559P+kHq83fKsVvbEq/gby93Iu3UcQ
	 X58rC6neRzHWZM5Pih9H+SxGN50rYS6PMk5AqCRKEPWYPrq7mxapnywduwgCi1eamo
	 eDypQUBqBM6mlxdkg1Qft9WDpUM0IN1otS8+DX0jrBhybswsAszmL2yPmzrzsMiQm3
	 uYC4oOvkJJG768+iH7DY5RI8xkKHA6iWUEeejArzMNrkF+QcB5kY9Gu+uT+mH6fiPa
	 EQ1+aoFrNDjrRmmFTs2Uq4Y2QiPLW7g+MZfBDTr52I5Cu0k83kY5CVTUHu1LRpJTTC
	 BNh+S1344dW0Q==
Date: Sun, 6 Dec 2026 15:51:11 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-kernel@vger.kernel.org,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alex Dubov <oakad@yahoo.com>,
	Dominik Brodowski <linux@dominikbrodowski.net>,
	linux1394-devel@lists.sourceforge.net, linux-mmc@vger.kernel.org,
	Maxim Levitsky <maximlevitsky@gmail.com>,
	Sascha Sommer <saschasommer@freenet.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH 00/11] PCI/CardBus: Disable properly when CARDBUS=n & fix
 some issues along the way
Message-ID: <20261206215111.GA1259962@bhelgaas>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261109210714.3862-1-ilpo.jarvinen@linux.intel.com>

On Mon, Nov 09, 2026 at 11:07:00PM +0200, Ilpo Järvinen wrote:
> Hi all,
>  
> When CARDBUS=n, there are still leftovers in the bridge setup code that
> add annoying corner cases by confusing CardBus bridges with normal PCI
> devices. This series attempts to truly disable CardBus bridges when
> config asks to do so as it seems the most reasonable way to prevent
> those corner cases. That is, this series removes ability to select only
> "partial CardBus support", full support for CardBus remains in kernel
> and can still be enabled with CONFIG_CARDBUS. The alternative to this
> would be to sprinkle pci_is_cardbus_bridge() everywhere to work around
> the corner case is not reasonable given CardBus is quite old and rarely
> used legacy technology.
>  
> Disabling CARDBUS also implies the entire Multi-Function Device is lost
> because CardBus bridge at Function 0 gates enumeration of the rest of
> the functions that are not CardBus related (multiple drivers affected).
> This is intentionally not addressed with Kconfig dependencies; see the
> changelogs for the rationale. Towards the end, part of the patches are
> marked as RFC because they might have an impact on existing configs for
> that reason.
> 
> The series first fixes a few issues in PCI core and CardBus integration
> (4 patches, the first one is totally unrelated to CardBus but CardBus
> integration will use the same label in a later change). The fixes can
> be applied on their own if needed. After that, there are some
> preparatory changes and the main move of CardBus setup into
> setup-cardbus.c. Finally, the series moves a few CardBus specific
> quirks and the resource name getter into setup-cardbus.c to keep them
> out of the other PCI core code.
> 
> 
> Cc: Adrian Hunter <adrian.hunter@intel.com>
> Cc: Alex Dubov <oakad@yahoo.com>
> Cc: Dominik Brodowski <linux@dominikbrodowski.net>
> Cc: linux1394-devel@lists.sourceforge.net
> Cc: linux-mmc@vger.kernel.org
> Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>
> Cc: Maxim Levitsky <maximlevitsky@gmail.com>
> Cc: Sascha Sommer <saschasommer@freenet.de>
> Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> Cc: Ulf Hansson <ulfh@kernel.org>
> 
> 
> Ilpo Järvinen (11):
>   PCI: Free device name when pci_setup_device() fails
>   PCI: Use Header Type in __pci_bridge_assign_resources()
>   PCI: Use Header Type to detect CardBus bridges in
>     pci_resource_alignment()
>   PCI: Fix off-by-one in CardBus resource names
>   PCI: Move pci_read_bases() wrapper with BUILD_BUG_ON() to pci.h
>   mmc: sdricoh_cs: Depend on CARDBUS
>   pcmcia: yenta_socket: Always select CARDBUS
>   PCI: Move CardBus device setup to setup-cardbus.c
>   PCI: Move CardBus legacy mode quirk to setup-cardbus.c
>   PCI: Move Ricoh RL5C476 MMC quirk to setup-cardbus.c
>   PCI: Move CardBus resource names to setup-cardbus.c
> 
>  drivers/mmc/host/Kconfig    |  2 +-
>  drivers/pci/pci.c           | 25 +---------
>  drivers/pci/pci.h           | 23 ++++++++-
>  drivers/pci/probe.c         | 27 +++++-----
>  drivers/pci/quirks.c        | 45 -----------------
>  drivers/pci/setup-bus.c     |  6 +--
>  drivers/pci/setup-cardbus.c | 99 +++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c     |  2 +-
>  drivers/pcmcia/Kconfig      |  2 +-
>  9 files changed, 144 insertions(+), 87 deletions(-)

I applied these (except "PCI: Use Header Type in
__pci_bridge_assign_resources()", which I understand to be superceded
by "PCI: Consistently use Header Type to detect bridge headers" at
https://lore.kernel.org/all/20261201155844.2278-5-ilpo.jarvinen@linux.intel.com/k)
to pci/cardbus for v7.5, thank you!  Sorry for the delay.
