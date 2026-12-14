Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272473;
	b=3JNmKOBmB1PuleNgiQm/JPahGP8QkNtVc/7f4eu2uiOKo11b3VS3bgra79Y6KFPXgJMx
	 wLFdf/87sz6sqGHsoCNtDUnT0Ij0mLJCfp4F0WdXog9zrZOjqYIQsgBjzb8dVr3UQGNkJ
	 bywuxpCxFM7AtUBNeY0bXOl1LhviVDxsXD8BoBMAeb/pWpswV1wm1W/+F6SPqFaYxNMvw
	 +d1lez0rT9WOTgBHT+tzB5qc3XLjBGVSNM5Rz1X9h3B7XGuczcI2dZSn2UbdbskKM83Vv
	 GdvM9YnSGXFh50w1t2c1B6cCe5X7TpMN+m/ofMjw0kXrIMZRJRmm1cx7lrgRLG0qDnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
	b=L68z3RhgdukL/rbcTxawWfAW3WSVgyO5E8FvGmAIX0+ixSOeveyBK3elxZW4JA8n3oYo
	 aIXYk1XqP43HDxcd0uElqbIMrmj5OGNVoS1d0mTWhwE1ri9mcH5o5r03C71SRXE7kRHSU
	 I2fQJ8fJSE0D/ynbChmNaCzbHZHIzydKlEucbSOYxU+pecu2SR88OdxVuGgBWAxCStcEB
	 /ol3eWP5cMpzBxvSlpEfT+TambTI4lRSeQLaMH8ziQsVt/ybXeVNfJ5oCAROemHErvTpl
	 A7pJOjRHEVomOzydrgY4XVxQwHNlia3jrJajU6ZKDNyHLkuO3d/ZdvS8B/353vy+ioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlD173bs;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846A1606A33A
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846A1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlD173bs
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so36069975e9.3
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272471; x=1797877271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
        b=hlD173bsPoesMA0lYcdupm9YMvoXoObJHw/EThFqng9NzwTtTV4AQRZOr12ZLB/Cde
         r78nAplcCf78p84VyXnf6VIw/9iOPwC5OFK9aT5WLq4PzIUc8x8aivbZMKLZ7Uj/sIQR
         ncQQDehhxTQ8a4QxpxmvqCwwUgC5wRkTB25JrtuW+iBPpz8ZR26oC6WbiMVvkKHpcF+d
         Bx5QNV/Uk/mQnAXcCWfwFpI90mQLRRkjJxNP2Yiba6bUZYms/AObzPTwOeixIzQqtSK2
         nAA7cIjI0RgQS15hUDhgyPC1QXTO/uCvyzNAF2ZEyUPoo1qwn0k4zB9hHp2Ig5EGLdqB
         aA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272471; x=1797877271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
        b=tz0vmaxb4z27wcbNsjPZhUyGXfNgxCUD8b/KPFRuNk+9izIkQyajVzXn72Pf1wIebY
         DUHPNXaQLUTYGJjl6tNmb9qTusIGfIoDIYLj5C+8LAkOroKNx4bFbnBxHKnkJTR6sMQQ
         MBTvQaeKBzyhwQDfnDIPDezp4nvB5jUBCrwej0yEWzE1Ej+yiGArhBrnw08dEj1J9OtK
         hGKQiaMdkVaswEGOyOQjxTdZt7OBskAZPFn2AsaYUgdSoWCUbIPvkB1xHV+4nPKh1Gmx
         YMgag8X/H9x9U3EIceBpk1Uv5nYjAAgcDDWAI1q5gFOMnmzno1L45f+AoSygYBdEklnj
         QIrQ==
X-Gm-Message-State: APuU4Z8HeIWFR52AvBNSVmBk29WGBGO0YTzxgpbEpI5Z/Lm9etSeaXCO
	3/EQgnVJYNKFoTAkhZbxIfdB48BI0IXcqzzTLs6jynLH9jGqF8i9Ljib
X-Gm-Gg: AZFdTZc6CPnzUpY8r84H/10M4nuM2JUDj26o3vJQPmLDcBp3I0xvCT94A/cLfOuwZCi
	0CXL703qpHZY8sOhP/de2w2CTq06sswZvlALBoJnBG9oZmPuzrC7OOr+vmm9UfQLepq1IbLAX24
	w1wDyuVEolmuXxfqOVptTz0u/7kHuhcTllKk2w8GQC4Nf2D4J4x6TXMXfSax7Y+xUMsIVPwztMG
	ruph10cYo5KUNrguZryneE53pnZ1o8lMcdNYRfkTJ0TZeih6B+DgN0rSxryZtTwTCtOVnbYGn0v
	kbW4HLTlBz/U/XB5uiRBGisNoS4iJuR3qxDm56bzchuk6d3Dzo40LkKquw6ttt9c2LpdHt/Jy4z
	Nbbps9SGSSYl/ueTZoC0wC731O469q2vc2GDGDeLNMt0Ldx+pIfOB7Mav/AHhrB8N5SraX01pQ1
	RdS98/YNr3H2OWNaPsQDjkCXz1J3uZk547WlOfMLBm7AntZoO9JQMIgJhvtdvJOTUc+UhJGKDvY
	s8O9gkkwAwiSuPa6gQukm8bh5v/vsRZXRYQQkPbT+VCj2jKm09r70RZumjzWJvmACtK1Hq9pkHQ
	w9o4ZUmsSsboPUGs7hBESykioFLTx7D6UMAu/ApC4MQWl7DWi3rv3YIbUeXWDM8oIw==
X-Received: by 2002:a05:600c:4e09:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bd8a8020a6mr5721455e9.13.1797272470919;
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:09 +0000
Subject: [PATCH v6 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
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
Message-Id: <20261214-sdhi_hs400-v6-2-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=5405;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=QsBiW4oOauq78FdFfXI/XrFS/9ylhzuw3rKcAUAVQtI=;
 b=SHKBtCRFhvjJUmDXMIMWMwHz5Tz+oyX2tDO6ehy6eyVzv1tS/F7Hep5wWMEVGtLHdFWECRr2l
 JXSohfPClJzCXctyd4vHLQkl3FqwT5RHuBUljL/+RzlH/aVVdlhMbau
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v5->v6:
- Moved the TMPPORT2 HS400EN/HS400OSEL macros to renesas_sdhi.h and
  dropped the OSEL comment from renesas_sdhi_core.c.
v4->v5:
- For easy maintenance, started using tmpport2 rather than using
  OSEL bit
- Restored the macro SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL and
  added a comment.
v3->v4:
- No change.
v2->v3:
- No change.
v1->v2:
- No change.
---
 drivers/mmc/host/renesas_sdhi.h               |  3 +++
 drivers/mmc/host/renesas_sdhi_core.c          | 14 +++++---------
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |  4 ++++
 include/linux/platform_data/tmio.h            |  1 +
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index 4f8ed1d8efee..a1e79cc847a3 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -25,6 +25,8 @@ struct renesas_sdhi_scc {
 #define SDHI_CLK_MASK_DEFAULT		0x80000080ULL
 #define SDHI_MAX_DIVIDER_DEFAULT	512
 #define SDHI_SD_CLK_CTL_DIV1		0xff
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
 struct renesas_sdhi_of_data {
 	unsigned long tmio_flags;
@@ -42,6 +44,7 @@ struct renesas_sdhi_of_data {
 	unsigned long sdhi_flags;
 	u64 clk_mask;
 	unsigned int max_divider;
+	u32 tmpport2;
 	u16 clk_div_mask;
 };
 
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 17ac01ff5e82..0e105512baba 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -333,9 +333,6 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
 
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
-
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
 
@@ -488,9 +485,8 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 			       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_RVSCNTL));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       host->pdata->tmpport2 |
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
@@ -625,9 +621,8 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DT2FF, priv->scc_tappos);
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       ~(SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			 SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) &
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       ~host->pdata->tmpport2 &
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
@@ -1238,6 +1233,7 @@ int renesas_sdhi_probe(struct platform_device *pdev,
 		mmc_data->clk_mask = of_data->clk_mask;
 		mmc_data->max_divider = of_data->max_divider;
 		mmc_data->clk_div_mask = of_data->clk_div_mask;
+		mmc_data->tmpport2 = of_data->tmpport2;
 		dma_priv->dma_buswidth = of_data->dma_buswidth;
 		host->bus_shift = of_data->bus_shift;
 		/* Fallback for old DTs */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index eaf21f93f5d3..8d50b652de9d 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -124,6 +124,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3 = {
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
 	.sdhi_flags	= SDHI_FLAG_NEED_CLKH_FALLBACK,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
@@ -140,6 +142,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
 	/* DMAC can handle 32bit blk count but only 1 segment */
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rz_g2l = {
diff --git a/include/linux/platform_data/tmio.h b/include/linux/platform_data/tmio.h
index 99b05c8c840a..274288a327aa 100644
--- a/include/linux/platform_data/tmio.h
+++ b/include/linux/platform_data/tmio.h
@@ -72,6 +72,7 @@ struct tmio_mmc_data {
 	unsigned short			max_segs;
 	u64				clk_mask;
 	unsigned int			max_divider;
+	u32				tmpport2;
 	u16				clk_div_mask;
 };
 #endif

-- 
2.43.0

