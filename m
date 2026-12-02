Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238274;
	b=I7PxTz8rmGDutrj0YJXlW7Vw9vmpyBnGTPuXOn6ZlHbbU678CGXmIunM+5cL/AtaE2b0
	 Yj1kH4jgh1G1Zl4b4puTszco1D0cl0K8WmFMfNw1YGEesAamgEIL0BaW8MOuy0wl5ll3E
	 wUl6IC/rDqNl9tv2gIcR+DLMvzTQxQBDz4IoLWpHYbaIJRrIxTGCLkx+0EmeTf1DzR36r
	 osdyl8b+Ol+K92Z2J0M1LIMXjoikfEUHj6eIISzvGce8oNflKicprvKwwMdZOEr335qav
	 fSRnJULaZeEliPmY/B73yfWT6lbGixTNoq8lpZeEmYg/Bp0xU57ZP4BFxVp0LMx8GYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238274;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5fejnh0+B06aLR8cBh/ruXoBoa92CUaKTZBCyrOA6lg=;
	b=RuMLb4Wa2kDaGTmyROGy8EZo1SWD+libQrfWNw1Lkd+sVYo3MvlsN1mBKk+ssXIgaxaN
	 DQDgaa+4162n9UZqrnuf6PuOqsaJt5QJxt/gQ2nK0yT4jRIdNLi+EwC5kgOT5X7t1FRqm
	 l4TwYJpuqoVcKpoAAR6BTAp8ZH+Brgu9XNTeoPiWD1oVbkIS0j9Sx2whCUmVkaWAQnMS5
	 xoD3AzXTCvL80N23ogYvkkh6D1+eLIL8wpx5BIR7KgSLz90Ixj+qIkJHBlfy8gUCyUoLU
	 VetTnGqDIDhsLy3G7eYAO+kXm6/6VcaPaW3aWUIUZwvSwTa19AhRF8RD2kqYpw5XLyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=i9oaPjnn;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F05606A322
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 19:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8F05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=i9oaPjnn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796238266; x=1796497466;
	bh=5fejnh0+B06aLR8cBh/ruXoBoa92CUaKTZBCyrOA6lg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=i9oaPjnnWeJfEfXSEsh2jjAV6hrpzYXJt6EmFEakufTTHZLegSJ6x62qH5uYtsXOt
	 XVRMf20Z/Lw6/Mq+nxbxq5QYpWoRxwzDw/VaZhO2NRjqvwvqZZDsvqtSl9CH7vQ7NV
	 q4dfHN8wUBaJSZSQdr/0yPu8H4tOPaFbIRIVRGMpU16p1Z+WohLbHiy1W1LUXnOPJH
	 BWGT7rNc1KDUOMPaINZXBAuI8HH9LLOfCL/0c/xCXV96SK5hNrfi8d98qN/EF2IUT2
	 AwgS0FwULHoYP9+mjljDPMdOCVbH+R/PxZR1gfYASOcGAfMbZ8NPpf7DBI0t24tBZr
	 uLAZF5xKxNsAA==
Date: Wed, 02 Dec 2026 19:04:19 +0000
To: "dlan@kernel.org" <dlan@kernel.org>
From: Ioannis Karazournias <i.karazournias@pm.me>
Cc: "adrian.hunter@intel.com" <adrian.hunter@intel.com>, "ulfh@kernel.org" <ulfh@kernel.org>, "long.wan@linux.spacemit.com" <long.wan@linux.spacemit.com>, "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, "alan.tseng.cs@gmail.com" <alan.tseng.cs@gmail.com>, "ikerpedrosam@gmail.com" <ikerpedrosam@gmail.com>, "linux.amoon@gmail.com" <linux.amoon@gmail.com>, "tgamblin@baylibre.com" <tgamblin@baylibre.com>, "legoll@online.fr" <legoll@online.fr>, "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning logic
Message-ID: <-z5xd_HsUdN3D5AoSe6L2ChKIVbJGceyyEPhqCXDcEcQ9-rsH93JkHzH75EZ1H0Q_6w-B8c6OuaFx8YaVYTt5Cp7-7lKK9Ogb7eiiUrtEAs=@pm.me>
Feedback-ID: 157843342:user:proton
X-Pm-Message-ID: f4be033c8ff86c1dcec812850bb806bf6ac98aee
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
Content-Transfer-Encoding: quoted-printable

Tested on the Orange Pi RV2 (SpacemiT K1) with its onboard AP6256
(BCM43456) SDIO WiFi on sdhci1 (fixed 1.8 V vqmmc, "default" pinctrl
state only), on v6.18 under OpenWrt.

I hit the same two crashes while bringing up the WiFi: the 32-bit
access to SDHCI_HOST_CONTROL2 faulting in probe (fixed by 3/8), and the
NULL pinctrl state in the voltage switch path (fixed by 1/8).

With this series applied the card enumerates as UHS-I SDR104 at
204.8 MHz, brcmfmac loads its firmware, and AP mode on 5 GHz VHT80 runs
at ~220/260 Mbit/s down/up over about two hours of testing. The SD card
on sdhci0 keeps working at SDR104.

One hang was seen with an earlier build that capped the SDIO clock at
50 MHz (34 MHz actual); it has not happened again since the cap was
removed.

Tested-by: Ioannis Karazournias <i.karazournias@pm.me>


