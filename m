Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207674;
	b=mXrGVX5RXJnkXTLMMdlaz6G0J21mOibKeUCjvq57tf7TtcWzbaxFct+naJWOvNiHlQjQ
	 5ox8A0OpVEuTGEEYmp0zgdBTdff+gbdowBzbNCefoSjXY/b7dgcOlfzVHooututCQPCHv
	 8l8YQDbvT+4UkOntwyS+5KfgdOAqZD48E6FJVuPKqtyaW0UiHQelt4gqk+ksPy99aJWXl
	 ChtfbDstzNFXDXuTRhjGMJyIYLM+06e0d9uWwpm8RI6fvdZ8BEafsSMptD9ZHMz8cKFMC
	 s1OUvG4ZaiBcZIpHA/tHOISF3IWpmaLWYDmjsuJQexNoMn4v+XBHxkkga11iRxvTJCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WgECSR1CjPJybT40xgyVefg3wsCBe/MtSQkThvWmX2Y=;
	b=oJED6nsB7ktVFXc/RHJr59xf1bwzFv+v4eptJVIJyyHP5Hhj332h4szLcx8f0XQkC+XB
	 xKnAstyUBiLF1OtZ2QZyIiQtEPue5LNPWNIRjT2mT1cXoHCTLlG0a5WWjBnQMKd4L7O08
	 fjFjdnkjQZ8NVtGR0ZvcB5jNikkeqlP/yHOOXlOFBxY0vPNl++3Dpd9nHd6fLySj9XD3/
	 ZKWFeOqZQ7NU+XJisvidqXKQQOvXjMi5cCOyw8OrsKiF7YBCSCAuatsNIevHPWyKTlmUY
	 X2fuUWYaoCd9HRjmSXJ3ezOTUeoiEIbcB+HW7rpjbzUFet3k8gW2rIBGqoqc6qxF1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HVNAwttH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3510E606A329
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3510E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HVNAwttH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso91274065e9.2
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207672; x=1796812472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgECSR1CjPJybT40xgyVefg3wsCBe/MtSQkThvWmX2Y=;
        b=HVNAwttHkRimepVSausuey41qBePR3GTbo2ed+RlSdOzG52scibVU35bmDbYCCD5ce
         ktp5TwFENsNKIA3PT9ttCg3aL6KSm5juVj+iLKvrq1lLZDSe3lpLWi8/B53PEl7riSbr
         tW+tznKAFGKH6TkfLUUCbLczSLmXi/m88Jexhwoc2PPoGrICd/GRJgDK7lQI0llS87TL
         NmrRIxG9X9R3i4iJWw++Jv3R3wcymkyPvdy9WhlI6UzXUjueJsZChmWJJNIBqcuI74qH
         cF2x3lHvMtrnelZUaq5EQHyjRElIcxtKMazx2SstnqaM4oJQIjdSKkPohtKr6v9YEucj
         JaNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207672; x=1796812472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgECSR1CjPJybT40xgyVefg3wsCBe/MtSQkThvWmX2Y=;
        b=J0Ea0BRc4XRG67kRxwUAxPPiGBljMOGthZyzvv1L2UFQKXgEZy75CRcPDm4IdkSr/u
         049ga5Bcok/DySzKqxSRLPxvcv9DliR8eTTUkdswvmaaW41gOhFCqOTltChPXz6j4QmU
         Q2U+unQaBdQixj8gj3bfqELwqZWoy021mgg71xeyda5oDESC9BaqHoRWBCjSZ2ASIBEt
         fLfqbSY8tSS5qnVi3PUsHxRiuOeNML+dvp3seR5TJzeICxnjAQF0aEyLSHOGB4LZ4XEh
         NmF55phSh8d6x+rcAFrZnljonlGsINBBnKakfU5WzYaQIW/bmdj049ZHEuKpo3k0ATqr
         pkpA==
X-Forwarded-Encrypted: i=1; AL+hErFbHINiidORaEzxl7dkBrtk9go60K1viEWB3Bm8TotspjBXPH/pKPBs6NBrMieu+1a33VbquyWiUuI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+St6QHMkFEqiakiV4x3bXD64x/pxhxoWpd1RxrYdp/osibCF+Y
	HQdgEpqr77DxL54ht4knSHTq6s4hcVUm69MAxCn53owjdlcMIrBR68AodPQIINBaePU=
X-Gm-Gg: AZFdTZeTAvePwEtT7OVY+7k1FRchTaI2bckqJ2ORhYQaIYosJBeg4UNlidbu5g/SwE1
	V5aKpTogwVGg8AN7nDkCClcmI5wt3p1I9md97lN1tTpdGe6OFc7rCbqvTO4JahQqB897y6RIrHR
	lF+FgHqMndFZ4SFlVxyLnggBf6S61XOX1k4vSWTDMxhxGUjIyn0cko4ZpWfkYCBjPbUcCWjQ9ix
	8Bm+FXZ5inrafkfPrq7lSJ8SarBMMAEe4FUiZT1hqOHDAFKeq+odIfD/1/9dxDZxt3cHMqVGrDF
	CqimI0rPH7ZKhrjsAbpyKdtDK2imMFa5fBoMKlIsq5S3XMXNtwhFA5C4b1kNjnWwgRevA1/DUvX
	AWs4aOVf4k8yVetbpZ5MEngCs0PXSt8zokaVpy+LiyUn8/rSoso8kkWQR5ApHc8f4spOq5aN1aB
	6kz8iyavn4Mju+Lj3JJI+b3n7ZulkzhQX6ZSy7OP7NXjZD3hIlcnyXlSzXs/CUqGEKBKT33/YH8
	w6r2+0h3FkbJ/wOQ1ekoDKI0MpQHnhtDpGFKFf6HOFJ5VsrDcaLD9szqEiaWHtWiiMSgoaucj7r
	CGQjYHEo556YcGkZfCeFhw5Q0XsBtQumTPnbwEnNT6cy2kbxhW6fgiYnhA9jESJ5m98YaLBjz4a
	wZzpN1U9k6iICf63ca0KqOEJ7WL/toVs/6CAbonB3QoXW2U0vZitfrja8BIC9qGO9QsjGHp4Vte
	8gF2gLluHjVbsIJJHD0VEUX3+jUkxGYZfXm6QytedYRCQhd4Jt8agixMYd6HJ3717idg==
X-Received: by 2002:a05:600c:3b1d:b0:4bb:6991:2330 with SMTP id 5b1f17b1804b1-4bb8881a890mr822627565e9.22.1796207672321;
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm198556925e9.7.2026.12.02.02.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed,  2 Dec 2026 11:34:19 +0100
Message-ID: <20261202103431.3727508-1-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
boards such as the Orange Pi Zero. XRadio likely bought the IP from
ST-Ericsson: the XR819's host interface is based on the WSM interface
of the CW1x60, and it reports the CW1x60 hardware revision. This series
therefore adds it to cw1200 rather than adding a new driver.

Patches 1-5 fix existing cw1200 bugs. They do not depend on the XR819
changes and carry Fixes: tags:

  1  a double debugfs removal on unbind
  2  SDD elements read without length checks or unaligned access
  3  SDIO transfers from stack buffers
  4  GPIO interrupt setup not unwound on error
  5  mac80211 unregistered after the interrupt is freed, so every
     unbind of an associated device ends with "stuck in firmware,
     killing BH"

Patches 6-7 add the vendor prefix and a binding for the SDIO function,
with an optional GPIO interrupt, clocks, supplies, and MAC address.
Patches 8-11 add the XR819: a first-stage loader written to SRAM before
the usual firmware download, two preparatory SDIO probe cleanups
(per-device platform data storage and checking sdio_enable_func()/IRQ
subscribe errors), and the XR819 SDIO support (ID 0020:2281 and card
reset on probe so that the device can be bound again after an unbind).
Patch 12 takes over the orphaned driver as Odd Fixes, as I presume
someone needs to do it?

Changes since v2:
- dt-bindings: xradio,xr819: add optional clocks (xtal, lpclk) and
  external supply properties (Conor Dooley).
- Rename open firmware files to xr819/boot_xr819_open.bin,
  xr819/fw_xr819_open.bin, and xr819/sdd_xr819_open.bin to avoid
  colliding with vendor firmware files installed on existing
  distributions (Pablo Mazzini).
- Carry Reviewed-by tags from Ulf Hansson on patches 9-11.

Changes since v1:
- Remove "Prepared with ..." lines from individual commit messages
  (keep AI tool disclosure here in the cover letter).
- dt-bindings: vendor-prefixes: use "Guangzhou Xradio Technology Co.,
  Ltd." (Conor Dooley).
- dt-bindings: xradio,xr819: reference wireless-controller.yaml# with
  unevaluatedProperties: false.
- Split per-device platform data storage and sdio_enable_func() / IRQ
  subscription error checks out of the XR819 SDIO patch into two
  preceding patches (Ulf Hansson).

v2: https://lore.kernel.org/r/20261201083948.2283803-1-arthur@aheymans.xyz
v1: https://lore.kernel.org/r/20261119175002.458988-1-arthur@aheymans.xyz

Firmware
--------
The vendor firmware is not redistributable, and it speaks a dialect of
WSM that cw1200 does not: it reads bits 6-7 of the message ID as an
interface number where cw1200 puts a link ID, and its TX confirmations
carry per-rate retry counts in place of the media and queue delays.
The firmware these patches are tested with therefore comes from a
reverse-engineering project and speaks the WSM that cw1200 expects.
The firmware is written in rust and runs on a ARM966E-S core. It
is licensed MIT OR Apache-2.0 and builds the three files the driver
requests, xr819/boot_xr819_open.bin, xr819/fw_xr819_open.bin and
xr819/sdd_xr819_open.bin (this one is pure calibration data).
Code repo:

  https://github.com/ArthurHeymans/xradio-open-firmware

Documentation on the hardware obtained through reverse engineering and
black box testing.

  https://arthurheymans.github.io/xradio-open-firmware/

I plan to submit them to linux-firmware once the driver side is
settled.

Testing
-------
Tested on an Orange Pi Zero against an Intel peer with WPA2: station,
access point, a 10-minute traffic soak, and repeated unbind and bind
with both the SDIO and a GPIO interrupt. SPI is build-tested only, and
without CW1200 hardware, patches 1-5 and 9-10 are tested on the XR819
only. Details:
https://arthurheymans.github.io/xradio-open-firmware/orange-pi-zero-smoke.html

Tools
-----
The patches were written with AI coding assistants from my instructions:
OpenAI Codex for patches 1-4 and 6-11, Anthropic Claude for patches 5
and 12, and Gemini for the v2/v3 split and binding/naming adjustments.
The assistants also ran the board tests above on my hardware. I have
reviewed every patch and take responsibility for them.

Arthur Heymans (12):
  wifi: cw1200: avoid removing the debugfs directory twice
  wifi: cw1200: check SDD element lengths before reading them
  wifi: cw1200: bounce SDIO transfers that use stack buffers
  wifi: cw1200: unwind GPIO interrupt setup on error
  wifi: cw1200: unregister from mac80211 before freeing the interrupt
  dt-bindings: vendor-prefixes: add XRadio
  dt-bindings: net: wireless: add XRadio XR819
  wifi: cw1200: load the XR819 bootloader into SRAM
  wifi: cw1200: copy platform data into per-device storage
  wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
  wifi: cw1200: add XR819 SDIO support
  MAINTAINERS: add myself for the cw1200 driver

 .../bindings/net/wireless/xradio,xr819.yaml   |  92 ++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   4 +-
 drivers/net/wireless/st/cw1200/Kconfig        |   6 +-
 drivers/net/wireless/st/cw1200/cw1200.h       |   9 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c  | 200 ++++++++++++++----
 drivers/net/wireless/st/cw1200/cw1200_spi.c   |   2 +
 drivers/net/wireless/st/cw1200/debug.c        |  19 +-
 drivers/net/wireless/st/cw1200/debug.h        |   1 -
 drivers/net/wireless/st/cw1200/fwio.c         |  67 +++++-
 drivers/net/wireless/st/cw1200/fwio.h         |   3 +
 drivers/net/wireless/st/cw1200/hwio.h         |   1 +
 drivers/net/wireless/st/cw1200/main.c         |  50 ++++-
 drivers/net/wireless/st/cw1200/sta.c          |  26 ++-
 include/linux/mmc/sdio_ids.h                  |   1 +
 15 files changed, 404 insertions(+), 79 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml


base-commit: e1dd8486807c1acf9551250b7f81e116a21e6ad6
-- 
2.56.1

