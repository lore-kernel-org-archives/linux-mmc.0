Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051202;
	b=lFqvwRN/stYf91EuPmMWZjVOkqiyDYiLYD8F+YcA5k+XmK/XoVhVc3TzkCdoNAvVdCcJ
	 iRwInEVzgtJ2XGkduvleBTLc3je7Lknw0QSJJ73j5OYAGdbjYfSX3E2RqYV/8SdyJQtVP
	 c1WFQxKhQKj57LQnWaqbb6fltGRcy9HTYKTT0/MGVIcycl1cicmOqR4mucoJ6KFHfdiy9
	 cooVPwpN66kJsSbJ5Q8zj7m3A0HMnpyOhbO4ZIX6MYe48K+9Cf6XWdPLEZ7N6z7Yv40iA
	 pnn2U6yGg0WEuW6WN5k9x8CvADXNjAHu0hLwFCJgarwMeztDR5yxZ2jHjsF2XAovprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=3C12al9GI267oT6SJiEP4KJbYfDb/P3FuNj5vxV5IzI=;
	b=uI0iLsHXMKTLjdhpJ1bM/tEWJlTprVAv6p+z+2WHR9FjtP2JxQzuVUr2+FVWJPpc60WY
	 63lxpyCcaIIM3/1J2kPiSr6ChcLYeoBUg4FT08/R3DIVnzA4gWiHZ+AGEKed6ttBdLi67
	 oNXLbvubLevjU6i+P8ewA0LHNXqZ/cGIchEV+AC2laI+5EQSBCdHvmVv9EroKU37VsSbs
	 wQQIKa8ru5BJ4wTlNfOcJWeCJHdS/YbxNcT3ufd/1dI2+LtFqNmfDvCLwpbBN170z1EZ8
	 7sNOvtvXfhQZ0c7dejtDLYYh8jpSsnXp2tfv+9zwNQ8om/lri7vtnfZnVonjzN6A0Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=x3Im5V3x;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD217606A692;
	Wed, 23 Dec 2026 18:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD217606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=x3Im5V3x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798051200; x=1829587200;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bR79JFSuwN12SiyNqPUYRHycxoAG/rzyEsKz5N3kkko=;
  b=x3Im5V3x2ekDngqEBJ7Klx8xaXTDA8zdPMzDTLy8PpoNEylnbRKSpD2H
   Je0QolDePTPoYa85llWKWclWXpSjpTQK8TVwIB4Lnub+2D+ow8/uf1ocX
   r/fzq4pKPbBzyAIXPR/ltH6OgQol7DJrf9zp0MXhKNZALts6D6ItQr60o
   lzEVJAx3C0IEbz1JR2yt3G7pF1+yOC6laI+P8uSunggSuwLoQk5Tb0UlC
   KAOWB0YFx2CWvOGc12h1KGTDnHB2yN6rJ5cfdZINE1Dhs1oikJNCOxQJN
   tBaqQe2d2HkunRPTDGswCrLwe1YZz4XnicA+hRF2zdOegSd2Dqvf9j1gs
   Q==;
X-CSE-ConnectionGUID: 3EWSFnsURMemkaUgWiZr8w==
X-CSE-MsgGUID: qYyNXQ/HTxajOGcQzkZ/nQ==
X-IronPort-AV: E=Sophos;i="6.29,123,1794898800"; 
   d="scan'208";a="67286730"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 11:39:59 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 11:39:59 -0700
Received: from ROU-LL-M51280.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 11:39:57 -0700
From: Aubin Constans <aubin.constans@microchip.com>
To: Robert Marko <robert.marko@sartura.hr>, Adrian Hunter
	<adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>
CC: Eugen Hristev <ehristev@kernel.org>, Romain Sioen
	<romain.sioen@microchip.com>, Nicolas Ferre <nicolas.ferre@microchip.com>,
	Ludovic Desroches <ludovic.desroches@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, Ryan Wanner <ryan.wanner@microchip.com>,
	<linux-mmc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/1] mmc: sdhci-of-at91: disable selectively clocks on pm runtime
Date: Wed, 23 Dec 2026 19:39:18 +0100
Message-ID: <20261223183920.421213-1-aubin.constans@microchip.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain

Hi Robert,
Per Adrian' suggestion [1], please take this patch in your series aimed at
supporting the Microchip LAN969x SoC [2].

This patch makes the run-time clock disabling scenario conditional for
SDMMC hosts in newer Microchip SoCs, notably SAMA7G54, SAMA7D65 and
LAN969x.

[1] https://lore.kernel.org/r/8701b079-9195-43fb-95f6-a7604b290cd2@intel.com
[2] https://lore.kernel.org/r/20260907132617.1198548-1-robert.marko@sartura.hr

---
Changes in v3:
- Edit the commit msg, referring to the "GCLK cannot be stopped" silicon
  erratum.
- Link to v2: https://lore.kernel.org/r/20261014202619.715573-1-aubin.constans@microchip.com

Changes in v2:
- Edit the commit msg to say the patch prepares SAMA7G54/SAMA7D65/LAN969x
  SoC support w/o immediate change.
  Also, move and summarize Romain's own commit msg close to its sign-off.
- Restore Claudiu's author and sign-off email to the microchip.com address
  he had upon writing the patch.
- Link to v1: https://lore.kernel.org/r/20260918153414.909333-1-aubin.constans@microchip.com

Claudiu Beznea (1):
  mmc: sdhci-of-at91: disable selectively clocks on pm runtime

 drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 15 deletions(-)

-- 
2.43.0

