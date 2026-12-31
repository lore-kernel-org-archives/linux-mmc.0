Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750336;
	b=1e0Q7a8Yrj7+ezsSVGSlEwj//MEgZTWn0jAL2JZA7Lnx/SYHjbB5Q/bpM7JMg1gFtiM5
	 nxY1Os+84JrlwM4px73J4ufjnX6BJ2W0ZLINMnXD2LhlorRflEyeJ9opGFAN9OoxkSzv/
	 rNMl/VU4/nKZHgTTgO63a0jJIg6IzjYXWs74i/XHHo78KlS+fyNCg9X2lncaYnmOb2uE+
	 ojKj9kSUpVy2GXvIxpdU1yjQAZcVqrxLDkAd+tOhIfLp1v/+YMhA0HV9u9Hsx3bHnmdSz
	 QNGZ1Hxfm44VnOnD5v+gmFPPrvZdFcVGUT8xKa4I7PzOsY2/tFT5ff4w1v+74Shm/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
	b=LbFi3RmgB8RBQuRRMb7idEvPdOpQwTjhA2gbtYsxPAfohwBYnkdzc+cFsRjMij8q0mdR
	 zO2EeqNEI7KyOmDh8sjG17h5PsxLsSG4RTWO9pdrKGcBZsCxGhw+vHqqbC0JTxB0aDkGB
	 ALXAMDZq6+Z01QHzxHJC06yjbc6nAlxqGmW3VXsNdxqsKVwM+y7S7OTk5SgCKrsKTQQTB
	 OCDHeKU1BirmMWkZLYv2PCuZP7tZbt45AHPJxn4tBV/ToLTS6kl6RUnuG5JPcBXNcVgSf
	 NlJVC8bTEj69H4IbVuM/NbhLii0My/e8Dp9rYwevPU1TV0ovGpXfG93keudrfhjHBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=S7LViLhI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC836606A31F
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC836606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=S7LViLhI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5836192f8f.2
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750334; x=1799355134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
        b=S7LViLhI9OIDcqlv82y4KOKqLg+mu50BHXXj12JOdoprIn0q4ABAtz2lA2+nCbcas2
         bP0YrjDbFdvXfCVCZdk3aX3KmCm27+YNtFBeHvzRIVqJWK2AZWLBxPmR7zIGzIPiv9KI
         du4BmhA+FvYpAdvnnWkmQkwDq0rgRE6WMGBAPl3ZMFGUf43B55bniKBIH5RGniw8ns5f
         VaXPkBlIiecj8fNOiSubOXzBYdQ15XJyNtcTSWUfjlyxtWXXI7QauF7u29Zi4UkUwKFi
         SMizPbe+JCZmLEx1zX+KDK20cvl/5BG0nBeFd9dJY6NFHeUerC9B2vIJGyt+IhbTSBq+
         VmuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750334; x=1799355134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9BXiz4GbpdOEKFAvj6XF5YK4CvaYRQ73v9S3cxslMj8=;
        b=ORf8vVs6Cid73L3ivc6gXDabhZX3rXoQsAfc7o8tkENRJWdtRKWbPC1vkUBrowsO1d
         dYa+oRzjumBjAXF9H7r4BK+inLu8dqFTzSIuAo7gx29cPrqF33YE53iy4eo9ZfmrHBB4
         iynWNau2aDyo4aejz2qF3yLv3Hx/IpQmiAXNiW6RVAnqk+BnWv4/D7YJMO0pWOFd6lYL
         lmLzezYkpYR2jNahsEoLY2JNJutOOcFKL47g8Azg/0bBQ/q1dVyUDGuFPoXnyNgDnY/3
         MqmdkG7etbzGBGHaFel9XixwFMCYkQGHd9DlWtYIB/m0oGkTfJ2LXNiTUyPB1okc3Tj7
         bhbA==
X-Forwarded-Encrypted: i=1; AL+hErH9i6TB6hqQ444hkeDmrNoAETrVNeBFYlQ7HwmokCLqu6j+OpbBg4MQ4LTo7/YYVtg4+7F6oxIKI4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtXxkAQGi7M9hm0EsnE9sPhPWZsszPTqm8wQbQvzONbc9Q4VMq
	3vzcEVUD5ErWf8vHPxjfV0LKnIvw4UU1NbVskZ+LlEQhsufovEDVJVbm+hAtODofawo=
X-Gm-Gg: AZFdTZfSIDEHEfeonrBl53cavdgfCu7DmPW8EBhn+2CO7ROshLuneO228XU7ezS/Yth
	e4PLBc9zk7tzQtTf7/0WDU+JU0RhAXksR4Y4Ao9qjr5H62/V3cOw3GAqmMU6UFZ0qZMt/jC3Ew3
	ECjIzt4UuP/LP8NLPu7UU44BRMwycVbcL3rr2ThDBdYDrIocs+325vsJzZAt3jB050+dyvIM5OT
	7OyfdC0HqAqOTHWxt/xwby+9NvDtx0Vh/ij+10nrY2BfU7gs0S2YV3lVNHgo2Om8nNDsTsUGDW+
	RHbgfB+Q5IDOth3+mCu2VbEmegmsiEHcGPPZcGluo4kEA0g4SQnf+YM2cEy0x8YfxjPv9yY4lC9
	Ud55YUIXkAtO7Up6vBv/11Kh0BKx7DaQ2m9hWX3tnE/CyOomPOSRhPs0f8gCTyNLHOVBliYbQbc
	OpxYRTvUq+hG3rkeCdQTF8j5NNSAyFnuhDOm9IxOglssHz92F/nqPwNBP0HicOBRm6tjm4hGMrO
	WvTOKc1AAjOAMK/DF83rM3sj1/Tu7Yn5rODrFdK/fQMBOplEOU89fnln8w3zRrFxFcSr3SU+67D
	JzEHD14NeNO2uv7ybagLF0oW9QD/mAO6+kiMy7fO7p4lLCOHuzpW7h6XRcfUKu453e1fhk0vxC7
	F3K5hKt9muBe4pYotZKC/NhfXCDI4ixjt6ZYmIpBnQ4K4aK+vtNPHYQShrgfWvu73ApBhziMCIt
	dgi1vWWX0HEpno9uBOKPlSSjmU9ZoHl6eZyJ9urGYF
X-Received: by 2002:a05:6000:184a:b0:4ef:df65:eddd with SMTP id ffacd0b85a97d-4f005ffb968mr50230269f8f.28.1798750333716;
        Thu, 31 Dec 2026 12:52:13 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:13 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 0/4] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 21:51:14 +0100
Message-ID: <20261231205203.1472700-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

From: Robert Marko <robert.marko@sartura.hr>

This series adds support for both SDMMC controllers on Microchip LAN969x
SoCs and enables the onboard eMMC on the EV23X71A evaluation board.

In v3 the driver kept GCLK running during runtime suspend. Sashiko
pointed out that probe error handling could still gate GCLK. Forcing
a deferred probe after enabling the clocks reproduced the reset timeout
on the next probe. Unbinding and rebinding the driver worked. In that
case the SDHCI core already resets the controller on removal.

Stop SDCLK before a full reset and reset the controller before gating
GCLK on runtime suspend or probe failure. This follows the workarounds
for similar SAMA7G5 issues in DS80001016K, sections 21.1 and 21.3.
LAN969x can then use the existing runtime clock management.

Describe both controllers using the fabric clock for the bus interface and
their respective generated clocks for the controller core. Use clock rates
suitable for the supported SD and eMMC modes, including 8-bit eMMC DDR on
the EV23X71A.

Tested on LAN969x hardware with an 8-bit eMMC operating in DDR mode.

Changes in v4:
* Drop the preparatory patch for conditional runtime clock gating.
* Stop SDCLK before full resets on LAN969x.
* Reset the host before gating GCLK on runtime suspend and probe failure.
* Drop disable-wp from the EV23X71A eMMC node.

Link to v3:
https://lore.kernel.org/all/20261231174601.1011498-1-robert.marko@sartura.hr/

Changes in v3:
* Replace the preparatory clock management patch with Claudiu Beznea's
  implementation.
* Adapt LAN969x support to the new clock management implementation.
* Drop the SAM9X60 fallback from the binding and both SDMMC nodes.
  Sashiko flagged that older kernels would gate the LAN969x clocks.
* Drop the EV23X71A QSPI patch, which has already been merged.
* Add no-sd and no-sdio properties to the eMMC node.
* Drop leading zeros from the SDMMC register sizes.
* Collect Reviewed-by tags.
* Rebase onto next-20261229.

Link to v2:
https://lore.kernel.org/all/20260907132617.1198548-1-robert.marko@sartura.hr/

Changes in v2:
* Add driver support for the LAN969x SDMMC controller.
* Add a preparatory option for controllers that must keep clocks enabled.
* Restore capabilities and presets without unbalancing clock enable counts.
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Keep the SDMMC nodes ordered by unit address.
* Remove the unnecessary maximum-frequency property.
* Retain Conor Dooley's Acked-by on the binding patch.
* Rebase onto next-20260904.

Robert Marko (4):
  dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
  mmc: sdhci-of-at91: add LAN969x support
  arm64: dts: microchip: lan969x: add SDMMC nodes
  arm64: dts: microchip: ev23x71a: enable eMMC

 .../bindings/mmc/atmel,sama5d2-sdhci.yaml     |  1 +
 arch/arm64/boot/dts/microchip/lan9691.dtsi    | 22 ++++++++++++++
 .../boot/dts/microchip/lan9696-ev23x71a.dts   | 11 +++++++
 drivers/mmc/host/sdhci-of-at91.c              | 29 +++++++++++++++++++
 4 files changed, 63 insertions(+)

-- 
2.98.0

