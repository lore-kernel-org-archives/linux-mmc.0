Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739171;
	b=kbT86ghuP3I3SprgKsQdM5YqnZHxUiNjogh6gBhalG9DuOe7c5r2LzsHdOrbFloilBQ3
	 NdT7maASoLdWAGNe+QmFiMS5jQgID+y8xyCH5vyJ/qSfdWDb5V1BXRmsuS0ks8GY8JWtj
	 GNNLYpWU+COfDfuD+fw4llzf2yI1EuI1BvSWYCUuqzFmDXH375POyTyHMSZNSfc+dKosX
	 qRhVZCjfe0BCH4/bDy07AE8JcWRbZDfhKmmOZAouL7Ro4y0Vu9nBZ8gDgMwy9qQJlzNJ9
	 MBf0RfpZwWv+yd2wVYzUfUkfQKiqy+ox4g3LfXDClOWs/ZcvioFyoEXImPGwB0L/7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
	b=0PPhiLX8RkEYIA8bZjqmCy2WCkoC1D5gkfMplH5QIaagYcvFbRQ1w+RdoYzk5TU273iK
	 NDpc/loaISBU4qjjkzxBkPE6qe28BU6e5DafbRlPri5ActiWyyk7969erm0XfGU6SqbGG
	 0kDErc+l5MaXzWY35SE5Ic8mR6lsan0LuZcR2z7FwvxAjOM29JONZg4GB/JTCOVXQykin
	 20DEeGvL3qEIbvHAM9dqDa326GnwQ5/XQsMOEr24DR7qS/tyXnyVwE0JSWfv6bBZZ3v6R
	 RMBfDAUGo6b/9xvNya95L7gspn4DdQ0/6mqe6bBb4BAW3cUp4g1WkX7GecVkewQlzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b="TIV2/r2f";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D45606A31F
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 17:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=TIV2/r2f
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so56144055e9.2
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 09:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739169; x=1799343969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
        b=TIV2/r2f0t3PHmgFVTPoeBYRKYTpxB284Wpvm8FCIhK5Ldkh3qpmHZV8qIJGC0Rbdz
         w35ho3pXrSA1EUNEPc4bodPdXr2WXVxFz4SaG2sbZxwBNuZ5qQNrW5q+55Agq/4TSobH
         dtmPLd7VphfUJU/G/Ort+Ky2TQovDVVKbJ33FFk9R0g9jbgsXGh1DGon/dgOskLJ0QuL
         K69sa7QtfY9G48jPDYO3CLV+91rxryHVB2Mfyk8FrilWfHXxL184bN1dRT/VxPN5cjKs
         CQyMMF3o67x5QF82dJ7TUEaCh1CCi9+RmivUJSm8pDP7ApAlqimu64IPnVHgEEsEzNae
         Wcaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739169; x=1799343969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXUcU2EVNvWUDmoWek0ggT9XHrx9UUiPgZ94f9Y3GN0=;
        b=0hT5juYCFWtNRJ5/90J3jDfwtSo+pwN9k+8mo+lpbnemUmn177JWqTNR3iMxFgL274
         girS3NuGTEZa0Rgsdde0P2dgeSy5AQOPWJkJpnA0eO2iBzG+iwdHuMqzLCyNVd/h25eh
         B2nJJ/0D/JyoOik/fM7u+RiXgAozVDc0Ef6nEY/VrV6P9sUomVlibaXi+0nNkZt4V1ru
         a/AVAJWJdWVowRuRTYv7HJ7o/ZuzPDgIahknUJOW/oLlmybDM2xcWH9Rhi84zyO48SaN
         OGkEAZwFyg4P6qBOEG1WF8bPVBOZA7x30ND4v70kaZStEuvZ0PKEdP2vGqO9DNZzf35O
         PJog==
X-Forwarded-Encrypted: i=1; AL+hErGFAJ/x/GGbKbqjyPVOUTY+hPWfHbE01uPTFoktAXFlvKVwtdkTeaSJKoAyW4JiodWZ/ZnT2B1dXbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfPeUxLG1ulgyBy37Xqw99Vl2gz8j2ObITRVRAxfxbqendma5F
	HCEgHa01OrdCiCjSJWy0qFjFgtXYeVDF040qcDwN9Klh9f50CY8Cwzw/8mDv0kp/9sA=
X-Gm-Gg: AZFdTZeJNqCyx3AreUD/9CEZdlpjAFWgndxvtq39vLGCm/e41BbMvDdaDsVAIwArhNL
	3KomeNjHzry4UDPkrkj+rjTjjhek0kpTLV+yik0lnrsvSHEWwnKQLsXTmqPijGYDY3n4Yydh0D3
	HCdPDUB/mIb68BwlvY+Z+q44AATRv98oMyYm+AzJzLB2czZyA+wVwjZnSYv2NBtJyOvFtPaHn6O
	jBfnChE7hgbOyqL8kdgjVZX00WwUB1YeXOd77G0HFJ5TTqyyCnxMIc+JD7cwrm/uZbR3spklV+H
	dqV483CANYtn2ClakBj709xXw/UutWibtCnHC5aUYK7pS0lx89f4K8Ci1pFbahN67jivC1oeTT0
	/V0ndXLAFl9ar3N268fZ8tqrSWBCDdnaIPaXq8izUfDTkIfa9UEK4noDDQM+Cdb+oGTjYvs1Fex
	PhdnD7K8+24oct/LyXKUcLirBoQnGXsDihh86R+oIV+Wskt/sN/EP9uDvstNsHtSHAvoKVktuer
	t+x7/73u1XoWohR3b7RBr7/tk+Umy7drT0iETApOpiyYorO+XrurZ2+V4Re9fuPGs6XtZ9XmDLJ
	pkdUWqKvkwBMBdJULJQKb1948E8i+A+y2WubMfHs2w7axqSOtg6f0tz1xt2VYGju8djC7t+/X7I
	U/lOJQGlKwc6minsWwFO/rpdpkHNgDJDOMOzTZ17aEn9I8Nm+4qxusIyapyBaYN1ucLWtXW3FKW
	/o1aFxG8EU5QL2857ATXJiAvIGmd/g4sIr0Scc6SqLoIxa
X-Received: by 2002:a05:600c:6a90:b0:4bd:b9c9:550 with SMTP id 5b1f17b1804b1-4bdcf8bfdbfmr340754005e9.33.1798739168827;
        Thu, 31 Dec 2026 09:46:08 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:08 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 0/5] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 18:45:05 +0100
Message-ID: <20261231174601.1011498-1-robert.marko@sartura.hr>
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

This series adds support for the two SDMMC controllers in the Microchip
LAN969x family. It also enables the onboard eMMC storage on the EV23X71A
evaluation board.

The LAN969x SDMMC controller uses the same internally generated base clock
layout as SAM9X60. However, gating its clocks during runtime suspend leaves
the controller unable to complete software resets or stabilise its internal
clock. This behaviour is similar to the "GCLK cannot be stopped" erratum
documented for SAMA7G5 in Microchip DS80001016.

Use Claudiu Beznea's clock management changes to keep the LAN969x SDMMC
clocks enabled across runtime suspend, while preserving the existing
behaviour on SAMA5D2 and SAM9X60.

Describe both controllers using the fabric clock for the bus interface and
their respective generated clocks for the controller core. Use clock rates
suitable for the supported SD and eMMC modes, including 8-bit eMMC DDR on
the EV23X71A.

Tested on LAN969x hardware with an 8-bit eMMC operating in DDR mode.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>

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

Claudiu Beznea (1):
  mmc: sdhci-of-at91: disable selectively clocks on pm runtime

Robert Marko (4):
  dt-bindings: mmc: atmel,sama5d2-sdhci: add LAN969x compatible
  mmc: sdhci-of-at91: add LAN969x support
  arm64: dts: microchip: lan969x: add SDMMC nodes
  arm64: dts: microchip: ev23x71a: enable eMMC

 .../bindings/mmc/atmel,sama5d2-sdhci.yaml     |  1 +
 arch/arm64/boot/dts/microchip/lan9691.dtsi    | 22 +++++++
 .../boot/dts/microchip/lan9696-ev23x71a.dts   | 12 ++++
 drivers/mmc/host/sdhci-of-at91.c              | 61 +++++++++++++-----
 4 files changed, 81 insertions(+), 15 deletions(-)

-- 
2.98.0

