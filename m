Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532781;
	b=x5Z6F11BsDdCWURMAI6jMsvOYc3QL9nudi42lyaHGc2jlekZv29kiH+PwbctPCjGMK4J
	 ouELoTps69JKAPeXdS5KR/ET+D3Bqu0tM79u+KUYhW3YW+o/Ygvio0DGorP/hfMR2NjYv
	 HwiWmR6dVqiTxNPvIyvU7w+tYlIslbpAhEoYAA5oWJtg2L1Dpbbwx/ayU2koSoo/3xO+4
	 in7QdS91cH+/fkaj1VvjWIt4sgMRLikqdV8ESsXe6gaPTNfgoP4jySCjBmjqrHt00T/hk
	 DDJ+VzswlCFvG/T/XYlodiEQmlSgwA23bXTYqt3HJcr7+6NoHNoCyQi++//H/fSNJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
	b=NOzcr/FknBehmZKTiOis56dhw8ulZwrP3ImqkeaCYnifAWNl9yE0lUpzgngjsx2Fpv3f
	 nlxclq5tUle9l8mbeh+Cw4H8iZ9lUmTdrmmTpB9FDmqiL5pL5tSGDaIVOS88QDDBYDJOJ
	 3jR/WVyIZjQHypNQPQY7wx2QB7pb5U8+vTW7+sSWwBVFFPpiKyTgpTqa7oSVgzUH4QXnP
	 d4O1mdLwvRMObg20Da3umEW0I4YgqlTIT1vT8GmzIxeg2G42o6pf5Q3P/Ssb4D15AUfKr
	 z2gNCP/diGgm+uni2NejQa2TEAOAQzxaxvWpAS3hXrMz/IbCL5Sv1L9/a5BnpBqQVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebdFn5X8;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48A5606A333
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 18:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebdFn5X8
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so668696f8f.3
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532779; x=1798137579; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
        b=ebdFn5X8CFF4rDUD6DF0VFFPQUv+A9HDDe19Gah4QQiHDDXGiiWjsNslCqugcaIG8T
         ldfx9a1QHCL7s9CmjbX4Tsv/WZTH33yhlglDD4tLTmsZTPNiWgiy2sqhAcAXPuyI21zk
         TooxwQ1vErxjEc8iJ56U/AHNtd0xbNYYeJElKWoEXE9i0oUFzbTgNCmTcMbtK21hk6zy
         XxBacvBmbFNQyFPt3nJoStAzKQ+7JkjshWRS4q/xRIL0et3RO1ZfQ5a09+rKk3Hj3bWz
         AXdxOytqp4TUkECe8tW8yiH55KX0oyDm3EDZltEBoUeCbR5WZ1wUhQz346rMDhTYazms
         X5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532779; x=1798137579;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKp7dFVkSnzrbtEGSUs7gek/2hTwATMFcRi2o8nFzYo=;
        b=XWO38UoWiQ8QMQrxsg7VjHPrxDBAcaxyNs0IuFc/YYrx/MknpFSHG/RmRqv/IB9r0B
         N35wgHvSzIVDc9MCjvPkADx5A/FW+wlN5t6tsHU+nOVdfctjsuil7h3LO2XB4YjCoJ8p
         A3pYo2pOjuVPjIQyn5DU9aEkc/YKNl4ApaDjKcWjZ4Zpcr04HguEVd7J4tx28W6fDgJA
         gNXxfFZxGdCrmEK3iWKGY62nk0E4xnzGlyBzxCdMk+juImm9FrShE+dDwAGhgatgQKJn
         Qc+PHRm/Cd3MV5UZ/QkJRhGXhLZWGEEu0QAGLqbemO5KdDdD/ad/APCbojg99HsNeTkx
         jzZw==
X-Gm-Message-State: AB4q+uGHw4/c0lhWm464EdltwFTB394FV6YwK6DDYYZZKnr6XhV6NecJ
	Y8SGm8++UMS/JDgJHn7+HFDPU+b8LzWtLMnZU7Z+r0y/x9urmloDYf8ZHBAORA==
X-Gm-Gg: AZFdTZeDGuv/b0zruMDS208s54wwcF4/twZbTC0oapLqRoL6FMVXkxJOj2GYFhK7v9t
	W/bjtSJ7WowB1LceXYeuTSzd5r48/7VJwM4ovBic+LQGXyTlTBycvOUfwhtJ+PZitfF07LV7vBh
	ax2fCwOcx21g9bZ1ajlLqsWviWeLvcZ88nLWWS1416LDcspM6GMEGVA69xXZxh7Xn/fYoU286L+
	SeOaJ+u943YBQM2ShbLSMZu1jq9RNmqBuunyaxikOy6PNsp8jqDDS4ROZ5QP4ScP53Ksxu/hAGS
	yCw1K5idTbmjo1fEPlzcM9xf75yiz3vWguzLxMFLyE7H1YL/f8yWmQv7D6x+ww7dnln8YMec2aF
	XrsRT9sA8ElTslgJqy14GUE/rQRTiDjVZbDWr/tZPgjIofy/4HIGee5sP4sVF1FyUgIysx92TB1
	8SBb9PWJIToF6pa9/BUU91Kg5hjixmUV0OBwrO2A3GmrVArCENxxT1JymM3JSo5eQfboqYvfLV1
	Yp+bYH/DEUOvamSx6SNKCDRfWKVZV/56YRcVTEqto05gBm8hdi9HucRidCnTUSOU+dDOc5Yr1XB
	OQENnVdwxWe1pqtw/Pj1qukKUeop4wDJBBoigKVpCfxEB6By+vsRDaKYG7bCaHA0SA+Jj8kOrmC
	HBZILLxdsSOF7
X-Received: by 2002:a05:6000:430b:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4ec1d5ae802mr4459766f8f.39.1797532779179;
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:38 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:36 +0000
Subject: [PATCH v7 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdhi_hs400-v7-1-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=2023;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=cBBG08P/N2lvqV2fIHSv8Shje2S0LnSjYc2nDnkZW94=;
 b=XCZpLXmkyvB+lfKvcJ8vW4nLl1ASCqwsX8rBQAShMkSGeGgNSwaRFRbEzd3tGjaOaWTV4/fJs
 3BGxS93wBURB6RHJoIgvg5TgSQeybYjZxjeZ7UogH7SN7z9tPrqnnDb
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Replace the magic values 0x0 and 0x1 written to
SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
selects the TMPOUT setting according to the signal voltage.

No functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- No change.
v5->v6:
- Updated the commit header to mention SCC_HS400MODE1.
v5:
 New patch
---
 drivers/mmc/host/renesas_sdhi_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..17ac01ff5e82 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -336,6 +336,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
+
 #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
 #define RZG3L_SDHI_SCC_HWADJ2_3_3V	0x3fff
 
@@ -375,12 +378,14 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

-- 
2.43.0

