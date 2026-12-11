Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002601;
	b=gmsbEkB4oUB9lCBfxk+7uq61uNiDQaK8LVrM+w1TjvIm7furvlc3f5Ancjx8mInXFmwA
	 1UYbO3BWnKcqH4QbGqZEuISEDFKlR/DicwgsKIw29L+BRs2570ciF4SU275ozDzQRrZpk
	 aqt/vcBTyX55vgyDdIiGZRhcixFN3ORT7+hRmdC9BCPtCPjEATOvMkZHF4VnyWnSegJbY
	 yQNm1HlK2D5wxcfXrNWvEGwpW1NYkDkh7VY31qRkug36wTNsNNvBHRf0wuv9fINplq9of
	 iwFCmxwFytcozpmWB5usOWuBnTIr/vhpG21kjbXswpFbF08RZHg2QPvORS/0FIHgLuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=m4JmyBCs98mG71e8rqKY0x/eVRXZW6FZHWm1YMeeTIE=;
	b=ZT17aDrhyHxWXEpE9EdM026G4YR9Ue0zLAJnFELHcRkRSMgyvJLXXyIcWtgYFc48/rvK
	 BnsN1lXiTWLT5ZGD7P0FNzovIlU2bGk59gaJp9rWtCWqpR8JmNOxyYa1D6z0hXgdg9zBs
	 +XfeLg7NcR0+fYOCDvsnTahdRUuabyBuneO/cfWa14/XufZdGOm7rGAjea0l5RtRNs5Bx
	 CIhl+AGpm/FvZhogN9D4mpJc0nFneUemkNm8nmLSxZ8zgzLFDckpowMiobuIhMYlex8qr
	 I/I7R6yJrL+tphDJF1GtNL/ti0Obdg1Oz+oSGpzoBU/o8ACImGlvBCKW41yvZ70VccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xtTvh0h;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AA3606A684
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 15:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AA3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xtTvh0h
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so9337615e9.2
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 07:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002599; x=1797607399; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4JmyBCs98mG71e8rqKY0x/eVRXZW6FZHWm1YMeeTIE=;
        b=0xtTvh0h2Jd6xCELKG1RnSyS62aHmjceIbKVThP3M7V74Cg1b5bxhEC0I4yADmxq5Q
         WXBkZAMOuF2xp/6ZjX+N7w39XJRoeGTgga/6RgOccOq4r1WyTLGS+M1G1MZ17WLX8UHj
         LG9O9kjCayt/xjuqeXvEZPP81jcNvzhBlxAhiSkRuYT0JUqFlF7qkk/5iE+fVjbe0sbs
         Xgm32e6kmIEwRASsM378+KH9cbHH6dkKM4+F+j+6OtMxucUxkZwHpAfHEliLKf+26QQl
         pzAAXxvy00aBPetXvtyEmF9iVobqh/PRYtlDsDeIOJMYXH1yE0j3bfkXVPmPuj8/dbir
         an/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002599; x=1797607399;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4JmyBCs98mG71e8rqKY0x/eVRXZW6FZHWm1YMeeTIE=;
        b=Q/YceJyfM4LboZb+n+zb6mV2/2lilcZ5rJfLsjpaEGzWjXFAdznpCfwUPg9T2jJP9X
         UxJipnXz95A6IWcuGO3R9u7AQLMG41PJNBUhFISX2HYQtF/r0OYOJVyu5Mtj58fdAG/6
         1eua19OMaa/Z/WkRJTFsCjtAYtAOFIq5T4h+bOzft3+nqYgNipRoE6y+ndVAxtTkREOw
         D0VDMocyzN/BAPwasgIDjkqyIwVyb2qOFiwGaKeuOVCf0HDu3ICv5ZppOzqtmOLGM6s1
         uuCEYdHIlT3cu8csl2eOJJlgG09MoMt6+V8q0/KrxHxEaCn1ZPjmOH9qqX43/toIbWGm
         dUmA==
X-Gm-Message-State: APuU4Z+GaagiPZWOzPxiy7Slzmvazu4/aCzW4Dg/UWO9kuboO8omTc/p
	tCOJkhli4oGHKblPvGjbU/VoWridihGnzziXLvUj21ES6r4yNZDN9s4DQ5x3UA==
X-Gm-Gg: AZFdTZfY4nB+NvbuACfTTbZLTLeXiIcipZOsYf49JH+hUcOuw+Wnk3ZzoN07iwVqB8G
	vBLmqiwINizV8N52/f5z3qR9DwtJ0IZEBSfSu9RdgkEgbFDvOr/kt5YUOBYEMq3E3jgmMyMFdpb
	rB/bns/afjYFAQDiRP+IeqtiP9zJ6UqqwA204SjA0l0sD8kRhUyrrl5fp4mbQHf5wWuRNmbVeya
	WixvD7hHrts+9JYkwdUBsTvwlt41KWVTuOv6ygOuijyItZg2eu4qZTIuS9jcjBpVRxz7RY+knwp
	N3vGouiWcwiBD5cBuvPSbciHmM4h35MYpNk5sAVwYWhxHHmUI9FRUffZBohNd3WbWOBLH8vmDOr
	Z5d9aZVqdRTubQIoJ1wCixF4akcETQ9tLS1Xgk2Auc65MeOt4nxqGLDLWQePbCkNfZwkEJ3kjVb
	0dARAnmnPSkc+UUDJyONnVDk5e59xDawAGGfF3KoICyB2pL/miXbO6OgOtKNeR5iDTx8Ld9nwHg
	jKMjUoGGYS5vMEwz5+NnA2Q+RqBQk2XFO3eF03/s8AGgHAvPwTgkJ7woLmZYQsZJ6tokSF561yE
	kBr21TUkzaog5haQf47K1xMBzvdaSkNIdX+p4WKIaqlHG0lnEzxEMs4jCtkwrqalfFzhllfrVLp
	8ZJWr8bYlrP0=
X-Received: by 2002:a05:600c:4e16:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bc279f7f38mr55051075e9.7.1797002598998;
        Fri, 11 Dec 2026 07:23:18 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:18 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 11 Dec 2026 15:23:15 +0000
Subject: [PATCH v5 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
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
Message-Id: <20261211-sdhi_hs400-v5-3-d885ad14bdf6@bp.renesas.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
In-Reply-To: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=12975;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wFeKLYSxljejpBsUlOoyOsGYuLR8U2lqzVhgRMfcUfs=;
 b=H8VqwIKISnhSH81CtYQc2hN0cuFntp2IbTtjJh3Z6ACFNI4hjkac7IeeIUcjHkeMjwmy9DHdi
 GmfVPcgTaRpC7ZqTzIsh3BC4a/VraCYQtMUykm3rC1mZSyeO1TeMWcf
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add HS400 support for the RZ/G3L SoC.

RZ/G3L needs a second HS400 enable register, SDm_SCC_HS400MODE2
(offset 0x020), alongside the existing TMPPORT2 path. Add a
TMIO_MMC_HS400MODE2 flag (bit 16) for controllers that need it.

RZ/G3L HS400 mode does not use internal divider and supports
only one divider value "0" in the SD_CLK_CTRL register.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v4->v5:
- Added renesas_sdhi_set_tmpport2() to preserve the upper TMPPORT2
  bits (HS400EN) when writing the TMPOUT value on RZ/G3L.
- Using the per-SoC tmpport2 value from of_data for RZ/G3L (HS400EN only).
v3->v4:
- Fixed ios.timing check in renesas_sdhi_set_clock() halves clock
- Fixed premature SCLKEN enable in renesas_sdhi_hs400_complete()
- Fixed overclock in renesas_sdhi_clk_update() for HS400MODE2
v2->v3:
- Clear hs400_active/hs400_clk in renesas_sdhi_reset() after a HW reset.
- Disable SCLKEN before leaving HS400 in renesas_sdhi_set_clock() to
  avoid transiently enabling the clock with stale divider settings.
- Drop the ios.timing check, which bypassed the divider before HS400
  was enabled in hardware and halved the clock; hs400_clk now follows
  hs400_active and the clock is reprogrammed in hs400_complete().
v1->v2:
- Using ios.timing to decide whether the HS400 divider restriction applies
  is wrong: mmc_hs400_to_hs200() lowers the clock while ios.timing is still
  HS400 and then walks through DDR52/HS/HS200 before prepare_hs400_tuning()
  clears the HS400 bits, so the divider could stay at 200 MHz or prohibited
  non-zero dividers could be programmed while HS400 is still enabled. So
  tracking HS400 hardware state for RZ/G3L clock programming using 2
  variables hs400_active and hs400_clk in struct renesas_sdhi.
---
 drivers/mmc/host/renesas_sdhi.h               |  2 +
 drivers/mmc/host/renesas_sdhi_core.c          | 99 +++++++++++++++++++++++----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |  4 +-
 include/linux/platform_data/tmio.h            |  3 +
 4 files changed, 94 insertions(+), 14 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index a1e79cc847a3..7b63a5d9e725 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -96,6 +96,8 @@ struct renesas_sdhi {
 	const u8 *adjust_hs400_calib_table;
 	bool needs_adjust_hs400;
 	bool card_is_sdio;
+	bool hs400_active;	/* HS400 enabled in hardware */
+	bool hs400_clk;		/* divider bypassed for HS400 clock */
 
 	/* Tuning values: 1 for success, 0 for failure */
 	DECLARE_BITMAP(taps, BITS_PER_LONG);
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 05ea1bb0dc6d..c11be11baf29 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -133,9 +133,10 @@ static int renesas_sdhi_clk_enable(struct tmio_mmc_host *host)
 static unsigned int renesas_sdhi_clk_get_rate(struct tmio_mmc_host *host,
 					      struct clk *clk)
 {
+	struct renesas_sdhi *priv = host_to_priv(host);
 	unsigned int freq = clk_get_rate(clk);
 
-	if (host->pdata->flags & TMIO_MMC_INTERNAL_DIVIDER)
+	if ((host->pdata->flags & TMIO_MMC_INTERNAL_DIVIDER) && !priv->hs400_clk)
 		freq /= 2;
 
 	return freq;
@@ -149,7 +150,7 @@ static unsigned int renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 	unsigned int freq, diff, best_freq = 0, diff_min = ~0;
 	unsigned int new_clock, clkh_shift = 0;
 	unsigned int new_upper_limit;
-	int i;
+	int i, max_shift;
 
 	/*
 	 * We simply return the current rate if a) we are not on a R-Car Gen2+
@@ -181,7 +182,13 @@ static unsigned int renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 	 * for 533.333333 MHz will selects a slower 400 MHz due to rounding
 	 * error (533333333 Hz / 4 * 4 = 533333332 Hz < 533333333 Hz)).
 	 */
-	for (i = min(ilog2(host->pdata->max_divider), ilog2(UINT_MAX / new_clock)); i >= 0; i--) {
+	/* RZ/G3L HS400 bypasses the SD_CLK divider, so only shift 0 is valid */
+	if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_clk)
+		max_shift = 0;
+	else
+		max_shift = ilog2(host->pdata->max_divider);
+
+	for (i = min(max_shift, ilog2(UINT_MAX / new_clock)); i >= 0; i--) {
 		freq = clk_round_rate(ref_clk, new_clock << i);
 		new_upper_limit = (new_clock << i) + ((new_clock << i) >> 10);
 		if (freq > new_upper_limit) {
@@ -226,14 +233,33 @@ static void renesas_sdhi_sclken(struct tmio_mmc_host *host, bool enable)
 	}
 }
 
+static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
+					    struct renesas_sdhi *priv);
+
 static void renesas_sdhi_set_clock(struct tmio_mmc_host *host,
 				   unsigned int new_clock)
 {
+	struct renesas_sdhi *priv = host_to_priv(host);
 	unsigned int clk_margin;
 	u64 clk = 0, clock;
 
 	renesas_sdhi_sclken(host, false);
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2) {
+		/*
+		 * While HS400 is enabled in hardware only divider 0 is allowed.
+		 * Leaving HS400 (e.g. mmc_hs400_to_hs200()) lowers the clock
+		 * before the core calls prepare_hs400_tuning(), so disable
+		 * HS400 here once a non-HS400 clock is requested.
+		 */
+		if (priv->hs400_active && new_clock &&
+		    new_clock <= MMC_HIGH_52_MAX_DTR)
+			__renesas_sdhi_reset_hs400_mode(host, priv);
+
+		if (new_clock)
+			priv->hs400_clk = priv->hs400_active;
+	}
+
 	if (new_clock == 0) {
 		host->mmc->actual_clock = 0;
 		goto out;
@@ -253,12 +279,23 @@ static void renesas_sdhi_set_clock(struct tmio_mmc_host *host,
 
 	/* 1/1 clock is option */
 	if ((host->pdata->flags & TMIO_MMC_CLK_ACTUAL) && ((clk >> 22) & 0x1)) {
-		if (!(host->mmc->ios.timing == MMC_TIMING_MMC_HS400))
+		bool hs400 = (host->pdata->flags & TMIO_MMC_HS400MODE2) ?
+			     priv->hs400_clk :
+			     host->mmc->ios.timing == MMC_TIMING_MMC_HS400;
+
+		if (!hs400)
 			clk |= SDHI_SD_CLK_CTL_DIV1;
 		else
 			clk &= ~SDHI_SD_CLK_CTL_DIV1;
 	}
 
+	/*
+	 * RZ/G3L SoC HS400 mode has only 1 divider value.
+	 * Other divider values are prohibited
+	 */
+	if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_clk)
+		clk = 0;
+
 	clock = clk & host->pdata->clk_div_mask;
 	if (clock != SDHI_SD_CLK_CTL_DIV1)
 		host->mmc->actual_clock /= (1 << (ffs(clock) + 1));
@@ -315,6 +352,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT5	0x018
 #define SH_MOBILE_SDHI_SCC_TMPPORT6	0x01A
 #define SH_MOBILE_SDHI_SCC_TMPPORT7	0x01C
+#define RZG3L_SDHI_SCC_HS400MODE2	0x020
 #define RZG3L_SDHI_SCC_HWADJ4		0x022
 
 #define SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN		BIT(0)
@@ -354,6 +392,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT_DISABLE_WP_CODE	0xa5000000
 #define SH_MOBILE_SDHI_SCC_TMPPORT_CALIB_CODE_MASK	0x1f
 #define SH_MOBILE_SDHI_SCC_TMPPORT_MANUAL_MODE		BIT(7)
+#define RZG3L_SDHI_SCC_HS400MODE2_HS400EN2		BIT(0)
+
+#define RZG2L_SDHI_SCC_TMPPORT2_TMPOUT		GENMASK(15, 0)
 
 static inline u32 sd_scc_read32(struct tmio_mmc_host *host,
 				struct renesas_sdhi *priv, int addr)
@@ -368,6 +409,18 @@ static inline void sd_scc_write32(struct tmio_mmc_host *host,
 	writel(val, priv->scc_ctl + (addr << host->bus_shift));
 }
 
+static void renesas_sdhi_set_tmpport2(struct tmio_mmc_host *host, u32 tmpport2)
+{
+	struct renesas_sdhi *priv = host_to_priv(host);
+	u32 val = tmpport2;
+
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		val |= sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2) &
+		       ~RZG2L_SDHI_SCC_TMPPORT2_TMPOUT;
+
+	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, val);
+}
+
 static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 						 bool force_clear)
 {
@@ -378,14 +431,12 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
+		renesas_sdhi_set_tmpport2(host, RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
+		renesas_sdhi_set_tmpport2(host, RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);
@@ -491,6 +542,12 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 		       host->pdata->tmpport2 |
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HS400MODE2,
+			       RZG3L_SDHI_SCC_HS400MODE2_HS400EN2);
+
+	priv->hs400_active = true;
+
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
 		       sd_scc_read32(host, priv,
@@ -518,7 +575,11 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 		       SH_MOBILE_SDHI_SCC_CKSEL_DTSEL |
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_CKSEL));
 
-	renesas_sdhi_sclken(host, true);
+	/* Reprogram the clock now that the HS400 divider bypass is active */
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		renesas_sdhi_set_clock(host, host->mmc->ios.clock);
+	else
+		renesas_sdhi_sclken(host, true);
 
 	if (priv->adjust_hs400_calib_table)
 		priv->needs_adjust_hs400 = true;
@@ -612,11 +673,9 @@ static void renesas_sdhi_adjust_hs400_mode_disable(struct tmio_mmc_host *host)
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT3, 0);
 }
 
-static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
-					  struct renesas_sdhi *priv)
+static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
+					    struct renesas_sdhi *priv)
 {
-	renesas_sdhi_sclken(host, false);
-
 	/* Reset HS400 mode */
 	sd_ctrl_write16(host, CTL_SDIF_MODE, ~SDIF_MODE_HS400 &
 			sd_ctrl_read16(host, CTL_SDIF_MODE));
@@ -627,9 +686,21 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 		       ~host->pdata->tmpport2 &
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HS400MODE2, 0x0);
+
+	priv->hs400_active = false;
+	priv->hs400_clk = false;
+
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
+}
 
+static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
+					  struct renesas_sdhi *priv)
+{
+	renesas_sdhi_sclken(host, false);
+	__renesas_sdhi_reset_hs400_mode(host, priv);
 	renesas_sdhi_sclken(host, true);
 }
 
@@ -682,6 +753,8 @@ static void renesas_sdhi_reset(struct tmio_mmc_host *host, bool preserve)
 				sd_ctrl_write32(host, CTL_SD_STATUS, sd_status);
 
 			priv->needs_adjust_hs400 = false;
+			priv->hs400_active = false;
+			priv->hs400_clk = false;
 			renesas_sdhi_set_clock(host, host->clk_cache);
 
 			/* Ensure default value for this driver. */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index 8d50b652de9d..6aab5b9c522b 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -167,7 +167,8 @@ static const struct renesas_sdhi_of_data of_data_rzg3l = {
 	.tmio_flags	= TMIO_MMC_HAS_IDLE_WAIT | TMIO_MMC_CLK_ACTUAL |
 			  TMIO_MMC_HAVE_CBSY | TMIO_MMC_MIN_RCAR2 |
 			  TMIO_MMC_64BIT_DATA_PORT | TMIO_MMC_TUNING_DELAY |
-			  TMIO_MMC_INTERNAL_DIVIDER | TMIO_MMC_HWADJ,
+			  TMIO_MMC_INTERNAL_DIVIDER | TMIO_MMC_HWADJ |
+			  TMIO_MMC_HS400MODE2,
 	.capabilities	= MMC_CAP_SD_HIGHSPEED | MMC_CAP_SDIO_IRQ |
 			  MMC_CAP_CMD23 | MMC_CAP_WAIT_WHILE_BUSY,
 	.capabilities2	= MMC_CAP2_NO_WRITE_PROTECT | MMC_CAP2_MERGE_CAPABLE,
@@ -182,6 +183,7 @@ static const struct renesas_sdhi_of_data of_data_rzg3l = {
 	.clk_mask	= 0x200000200,
 	.max_divider	= 2048,
 	.clk_div_mask	= GENMASK(9, 0),
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN,
 };
 
 static const u8 r8a7796_es13_calib_table[2][SDHI_CALIB_TABLE_MAX] = {
diff --git a/include/linux/platform_data/tmio.h b/include/linux/platform_data/tmio.h
index 274288a327aa..ce675324c975 100644
--- a/include/linux/platform_data/tmio.h
+++ b/include/linux/platform_data/tmio.h
@@ -59,6 +59,9 @@
 /* Some controllers have hw adjustment delay */
 #define TMIO_MMC_HWADJ			BIT(15)
 
+/* Some controllers have HS400MODE2 */
+#define TMIO_MMC_HS400MODE2		BIT(16)
+
 struct tmio_mmc_data {
 	void				*chan_priv_tx;
 	void				*chan_priv_rx;

-- 
2.43.0

