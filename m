Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114392;
	b=DeMe7BRg34Ptu6zEXnn0lbGmp9wxPNm40pL6hPA1xzrQ6lZFIxatfqxYNGbw/TFqXs/p
	 ZsZVx5RLmPdZ2W1agIU0e8zrA76urd170jq8jzNZ9gsIWI3biaTRzQAyQ1nWt3P5CRzc7
	 0C6hhxU5QhD/HSPm4HE9a9bS5K3amA5ES1b25gZsAqCcSHCuhtMECD5ZaZUYot+Mfb2A5
	 H19xDEoXikOTlLKns+0r3apkXXtC661ca2OjotiXCEr+aeWaomOae+OKkiAhin7QqSpXP
	 qMUBAhQ/jzYyaUhiiqsG0l7wjqCpOPbjLib+HcCOvE8uzHCbNaEIErZdw8U+Hlobo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
	b=qDjHvp/Nr1loJ1MDwMb4G9qHDfGUPjeVScwd0PC17RUFrzAs0H81pFNl9nD7fR5yGlPN
	 +f5vY3XLZYNoeDNC3ZMxmy879nHqsK2PlpVnS+klk4mJYQGl9Rvt6nkOxPb3aDW5jovST
	 RVLsGiZ+/JvlbV+yOCGt4gXjHX4dbv/YgpPyr1qokw8CD9jvZqd//GoDhRCG8jF+i8l9B
	 kgh1mVs1Y7OltbnlrqsKFelwii9cG1ps8PZx8WadVsrVPVsBTlrdp41aYPqlGAbOT/OFa
	 WthnAGJr3Qk2S5C+Jf+fgyFHa8JTyQFhz83aJb65xfjhVgpPspWQJxg3OkKcj58t/kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTB5YS1d;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A61E606A327
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A61E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTB5YS1d
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so107666645e9.1
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
        b=NTB5YS1dgiinnFmrFLs/Pi0buUoKK1as+UejBUuyF8UgpdlGtsHUjEF07RiiQQLAFI
         7opQ1upEsks6a4gXf0Yio1Z8+nx7TSfc6YE19QoHinbdPiZFXDK8AgwretyNT5FYciVu
         SmhwUMhHXvcnakKEuLorGz0eSTSp15hS9O+KKQjCZEHHynMhu/L40SqsqzC/rCsBcpk7
         /xUPrDMkx8G3Rv38g0mF0GGshufKOuH0ymPca2iRL1FvUQq6Oq9QLgCnj3uf2bSxGXtD
         EYVozyy/t760tiVclkQ+vwhs7VRW8TjW80Y4ScjMhUskwciJtfb1pG1kBwmQvyM8dLde
         CLJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R0dmS7+kDCYSPKGfEET8boHnP7mC/soGxlU2rr3yJj0=;
        b=VxK0VkesJBd+34HmOvBnAnsDXXBH8RbLKJSowVthc5tuvpt3a3ptwNnWyayJ+gbgGF
         RMGDMsmwLmEWCx4u7FYseegbRw9gnrZbvaIwmHiv8ghcqbQZj7BamUsW97WCHfeJgbQU
         T4K7q8Rt94Ci1GGc2rG806TtTUiCOpUGnyUPrWi7z6tA7oaXvQ/PWSNxO2gV4K4af4t2
         6N6NE92oDzgZjxPqPVmVZ+mB/KNvxmUMESS3nS02m620a3koeSDa1YEoT1nlRfp8cmbO
         6oe4gOOT1Sy/o831JuCzau+PVY7wTBeF1GxTrowQguCIh5y2fSJIsRKW/BRnVhLQhYdK
         ntUw==
X-Forwarded-Encrypted: i=1; AL+hErHJTR2wCwZ4OaR3Tx8oelI9n1dM8bS72rxREuXBnDebYsnhf+xw4flqsgOf+m8gYJlwjjFavI8GDhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EUlC2Ha5MxxkqtMSdeVziPWVIEmVqakmXb2yXSFkgpIW6uu4n
	X9yOmHqg5y3e8P3mhO5xHWMHHRGmshXSG1GfXjoScDsUu7yJWcPeVTa3Ey71DxJBYZfW7gPaFDA
	fq0KYMgA=
X-Gm-Gg: AZFdTZe81C2bJMQX529yfJlhhxgBstYjABAQEV73kBDETp4AqWLHjBn4q527t7K/D52
	A49MZu+kp5teISveWU/cnNE60UrDm+6drq0cGFCWk+EIigptMYJUJToFTZONnjTafrLbJdttVBi
	xAD13vFMgR57goGtGQKljDHYKXVljRuwcGTScQlaAVRcjH4AtUzHqzfhHaOeF/QLWKbnjK00yRg
	RyUnVMbllbsYFMXaaRfhocntDfjf34PxR8S38FkMOvHVbfT0OXtqfRhCSrkJKYIFNk43qabn5D5
	2J4smJnnPPchdPnYMG8JS97ShhSjfP3VS64dTh+IgZqSuu0vHS1vj6OOfTM5DD1wJHCGzkbHlT9
	G0lbB4SwkfMurqvPleOhcOazbR1/Ss+Ys911gJiSPqlHeKwIRzecYybg1IjzC0Kl2Ud1p6HKGfV
	WJ7DwpU/f2mFmMOpia9G1FRhe2iAXuLP8aE2w17q1GgDlhmQhifmffsFmowXEqbW9F/ZuMZkqFb
	Wr5hSqMmcLi9bvu63vL6RcyX5OnhKIrooCotkM5KKDQjRFJl5dcm7jfsT//mibi1etQeDpt1CWM
	Hw2FZzWEvmmPwygt2Zb0qx7Hi8JbVKOr3vZqy0/T3GLyiQQvAHOZcT8Kk+2z1CS4RHCRln6JGn1
	dGjPdMfRp2LRgYVmSUTV3to3KHrWN2F2y8apop3/2WIcjffixjJMNh/oPNh1CDhttyIw4WnZK+D
	eSOTicdJHmJyx4YBxaO49F8Ye0hrQ7l/6468d5SH9yFB4PMQ6wAXPnMkLcQKiPQzvA1Q==
X-Received: by 2002:a05:600c:a08e:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bb887e0682mr741332045e9.4.1796114389446;
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm638402105e9.2.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue,  1 Dec 2026 09:39:36 +0100
Message-ID: <20261201083948.2283803-1-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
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
with an optional GPIO interrupt and MAC address. Patches 8-11 add the
XR819: a first-stage loader written to SRAM before the usual firmware
download, two preparatory SDIO probe cleanups (per-device platform data
storage and checking sdio_enable_func()/IRQ subscribe errors), and the
XR819 SDIO support (ID 0020:2281 and card reset on probe so that the
device can be bound again after an unbind). Patch 12 takes over the
orphaned driver as Odd Fixes, as I presume someone needs to do it?

Changes since v1:
- Remove "Prepared with ..." lines from individual commit messages
  (keep AI tool disclosure here in the cover letter).
- dt-bindings: vendor-prefixes: use "Guangzhou Xradio Technology Co.,
  Ltd." (Conor Dooley).
- dt-bindings: xradio,xr819: reference wireless-controller.yaml# with
  unevaluatedProperties: false, and note in the description that power
  supplies, active-low reset, and any optional host-provided 32.768 kHz
  clock are described on the parent MMC controller via vmmc-supply /
  vqmmc-supply and mmc-pwrseq-simple.
- Split per-device platform data storage and sdio_enable_func() / IRQ
  subscription error checks out of the XR819 SDIO patch into two
  preceding patches (Ulf Hansson).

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
requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
xr819/sdd_xr819.bin (this one is pure calibration data).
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
and 12, and Gemini for the v2 split and binding adjustments. The
assistants also ran the board tests above on my hardware. I have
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

 .../bindings/net/wireless/xradio,xr819.yaml   |  55 +++++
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
 15 files changed, 367 insertions(+), 79 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml


base-commit: e1dd8486807c1acf9551250b7f81e116a21e6ad6
-- 
2.56.0

