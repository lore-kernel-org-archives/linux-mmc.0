Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532783;
	b=aBpC+nLsMaELDuv4basQqISO/nMpcu088Du7aq9amPFREwkz+//kP7wNr5S3qAXPbJWm
	 n2OTdMBvqNsb28KSWqjmI8y06wqoGYi9vdhyg/mySqqkn7wTo27jbE9TfpemaLSbVT/QM
	 Wo+P9CdpAmjLEQkV1oThv859rB+WxMou/Zd6t/qRMas5zfGTaTGnuzc4KU1jzMD7JYYfy
	 usmm32Qq7LEvu3fM4GI26IVBEbpC/YrQYntvLZmT74JUmasyaYQ7nL3PjgBhqDElJ/UzG
	 vg9hNj6YKro6ygPTtFm/GJc8pYNmyK08c6Ft8TQhOY/xxmSgSyzHiAiZQrJhM0bzoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=KfFo4LSo8uuElTyNrmPR3VyFZ+GidU+0wQhc/18n+WM=;
	b=HBJ08rj4lIk1p3AKy8fERXRL49dsWrbLNIBlpUJc7mlH2HtRVpHPo+M9Huws+JhSDZ1H
	 h3HmkK7PBqYo1R+IzNPaW4vFIXied/EStqCZ+qJIl1oHz4QLFcLsqifx1lUzU79IkHr+K
	 NgaSqP7vCSb0wZkjnZpxlPhd3rldUF5hTjd+znS5LmM1WytLk7MJ9+oqnO682LOQxnEza
	 /ytkbm3RzH3OZgsaff0IXcx1C/9in229D+0HIuxW6ILYpLuxIuqBMFtAt7Li4M+OgiM1e
	 4FdFARrN8lDLMGoYFOtdkOl8N/R8h3EKgeXJ7/XX0JsGDDezsWZhtSljOCoyaGF7JrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTh39G0V;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77396606A691
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 18:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77396606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTh39G0V
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so879771f8f.2
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532782; x=1798137582; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KfFo4LSo8uuElTyNrmPR3VyFZ+GidU+0wQhc/18n+WM=;
        b=aTh39G0VVrlhsFI+eznlPx0S3HWZeV3kYmDC8ElfxcC3t1xl4kfywQ5n0Js71e65Qz
         QmoiToDanwSTsy17PXSU4qOE3Q2DpncKyaKq79J71UXag0KJaEZvbW/FBmUWiKr0eriA
         jlGVZYZAk3rEOTQZ38bpIOht4X/vOZcrUHnSb4zwZOOvyvNu5BMWFW5nSq/2XHSPRWPM
         R6U6AF0IRhgJoHhjK4/QLQHfTnMMnhJYepGSqOR2FIVKXwcbnJMLuLwA6CistrKu+NdU
         AYM5TrsD+Zc7rq3UKISZoRIr6R+U3SNmLOCGui3MWY+fBnMuHWuRSgOdRDIViCJGJjUy
         rarg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532782; x=1798137582;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfFo4LSo8uuElTyNrmPR3VyFZ+GidU+0wQhc/18n+WM=;
        b=YUnwZpVACqf6hzT8yA/aHAyp6LuagIj8MUrVvnmtlZXgBn+1fJ9zcTUaOjJXl8OzfP
         MmidK6UQrrjULBf/tm5ildaQxwY/ta+VWVV/bAbEJ9M1WW9tmetO4Jmg9QC32odvGujB
         /sV/IFnESqO9/0f0hrsyiMs2JQmLhYd8lOEh9bvvwFrjQU2irwh0hqWkswC7f/DYqWzC
         SUKFWmDC+YMDBpveDnPnFuEhIW4m9rzHQZRq2h9jdtueDbwixBdlsJvn6mfIXJZuLt2i
         kjidWAgvBukdHE41rhJJGTyeOR6PaVHnIpmoofdOm10ir5j2Gj6L0exh0SSurBxpe2+P
         TIYw==
X-Gm-Message-State: AB4q+uFA5rvvedR18AKY2sEESI6Rwfv8U4QIpZQFPJPddUkoiaTXfliK
	/WaVgqDvzeygrKNTugbjCjiQrdSzCGFVziR2vC++OEoq3Vyd7mmGDsiUGs1lwA==
X-Gm-Gg: AZFdTZdxm1UoAeSQAIkkUs0wtRBiAlkRvKq/mbifK5iRznaRbc1dvQwykxNxnzHrVtX
	rop50CceSBCdRuj1AMk2TlrgEt10neQHpD31fH+nKtwEdb38DPe0LaDCvzdbdYOzHVfFYAXyN/H
	yuol0T3R7mPL7nuC+lsC0UQSI8WP9rmJyn99y3ej6O5FMdN6PIXKcHxh51Q7gIe7H6AMlMUPhuy
	7w6qN/DPAFudm7bYIWj4LLVgxVjpGegR8Rt5YfZBfH7ZPds3qaURyjMqYbVHrMXGaqGH+ZxHulW
	3eBdzafdNM0L4noZOBndQes+KswOW4rO1kASmAChmpXIOlwpYOge3GT2zhChqSIG6NPpq+xlRjO
	95V/Kmz3ckiZ4sH4IzvviPunSXs+MrQ5pjzrUaGOQ6NN8sxCYQc239ooU/KXQcm20/8dTJvJBIi
	UEW+O6VB4AYy++pbByd0qvP4sOldVhAgqz0tiXuqwlps8qc8l3rGvNzu8Qn45H5H9qkftEDpd0e
	wfGj6WLN78Xa9XLfMmagM37McqD0Vx2Yk0QjZTcHM4VXYilIcJ78RZOOD7GN2oriiDAzgf5JTAL
	iTpIKt6sPQEIltRZRyvBWUdAte2kQTtAYiBmrqspI4E2mARBAJgMJmChA4FQkgBnK8DMYNGeZtv
	Iqq4T4tU+SD+NCLNP7wrnzDR0WFHHN8xPaQ==
X-Received: by 2002:a5d:5f49:0:b0:4a2:6542:989a with SMTP id ffacd0b85a97d-4ec207d0a64mr5538650f8f.52.1797532781685;
        Thu, 17 Dec 2026 10:39:41 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:41 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:38 +0000
Subject: [PATCH v7 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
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
Message-Id: <20261217-sdhi_hs400-v7-3-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=14633;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=ooiWmRux701louS0sanKdUrZV7tUazLrYS0EwLFDju0=;
 b=ZdLG+TEm8y9DbyenhHil0OzcBBzxDkZerQcP/3ebWbeAFDuW0xt4ipvBYUXYcbRPtSimUSDUP
 8Aep+iUGZkKBJte8LXjWDcXJixOZVyiA3L1a3GpSw06Tdj2uNjNX0y8
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add HS400 support for the RZ/G3L SoC.

RZ/G3L needs a second HS400 enable register, SDm_SCC_HS400MODE2
(offset 0x020), alongside the existing TMPPORT2 path. Add a
TMIO_MMC_HS400MODE2 flag (bit 16) for controllers that need it.

In RZ/G3L HS400 mode the extra internal /2 divider in front of the
SDHI core is not used, and only divider setting "0" (SD_CLK = input
clock / 2) is allowed in the SD_CLK_CTRL register.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- Always reselect the parent rate in renesas_sdhi_clk_update() during
  tuning for HS400MODE2 controllers, including during retune.
- Update max_busy_timeout in renesas_sdhi_hs400_complete() as
  set_ios() is bypassed there.
v5->v6:
- Dropped hs400_clk and use hs400_active only.
- Leave HS400 in renesas_sdhi_set_clock() when ios.timing is no longer
  HS400, instead of checking the clock against MMC_HIGH_52_MAX_DTR.
- Allow renesas_sdhi_clk_update() to reselect the parent rate during
  hs400_complete() on RZ/G3L even while mmc_doing_tune() is set.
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
 drivers/mmc/host/renesas_sdhi.h               |   1 +
 drivers/mmc/host/renesas_sdhi_core.c          | 106 ++++++++++++++++++++++----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   4 +-
 include/linux/platform_data/tmio.h            |   3 +
 4 files changed, 99 insertions(+), 15 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index a1e79cc847a3..636146e526b8 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -96,6 +96,7 @@ struct renesas_sdhi {
 	const u8 *adjust_hs400_calib_table;
 	bool needs_adjust_hs400;
 	bool card_is_sdio;
+	bool hs400_active;	/* HS400 enabled in hardware */
 
 	/* Tuning values: 1 for success, 0 for failure */
 	DECLARE_BITMAP(taps, BITS_PER_LONG);
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 0e105512baba..d84cc2c43fb1 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -133,9 +133,10 @@ static int renesas_sdhi_clk_enable(struct tmio_mmc_host *host)
 static unsigned int renesas_sdhi_clk_get_rate(struct tmio_mmc_host *host,
 					      struct clk *clk)
 {
+	struct renesas_sdhi *priv = host_to_priv(host);
 	unsigned int freq = clk_get_rate(clk);
 
-	if (host->pdata->flags & TMIO_MMC_INTERNAL_DIVIDER)
+	if ((host->pdata->flags & TMIO_MMC_INTERNAL_DIVIDER) && !priv->hs400_active)
 		freq /= 2;
 
 	return freq;
@@ -149,14 +150,21 @@ static unsigned int renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 	unsigned int freq, diff, best_freq = 0, diff_min = ~0;
 	unsigned int new_clock, clkh_shift = 0;
 	unsigned int new_upper_limit;
-	int i;
+	int i, max_shift;
 
 	/*
 	 * We simply return the current rate if a) we are not on a R-Car Gen2+
 	 * SoC (may work for others, but untested) or b) if the SCC needs its
 	 * clock during tuning, so we don't change the external clock setup.
 	 */
-	if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2) || mmc_doing_tune(host->mmc))
+	if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2))
+		return renesas_sdhi_clk_get_rate(host, priv->clk);
+
+	/*
+	 * HS400MODE2 changes the parent rate when entering and leaving HS400,
+	 * including during retune, so it must always be reselected.
+	 */
+	if (mmc_doing_tune(host->mmc) && !(host->pdata->flags & TMIO_MMC_HS400MODE2))
 		return renesas_sdhi_clk_get_rate(host, priv->clk);
 
 	if (priv->clkh) {
@@ -181,7 +189,12 @@ static unsigned int renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 	 * for 533.333333 MHz will selects a slower 400 MHz due to rounding
 	 * error (533333333 Hz / 4 * 4 = 533333332 Hz < 533333333 Hz)).
 	 */
-	for (i = min(ilog2(host->pdata->max_divider), ilog2(UINT_MAX / new_clock)); i >= 0; i--) {
+	if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_active)
+		max_shift = 0; /* RZ/G3L HS400 has only 1 divider */
+	else
+		max_shift = ilog2(host->pdata->max_divider);
+
+	for (i = min(max_shift, ilog2(UINT_MAX / new_clock)); i >= 0; i--) {
 		freq = clk_round_rate(ref_clk, new_clock << i);
 		new_upper_limit = (new_clock << i) + ((new_clock << i) >> 10);
 		if (freq > new_upper_limit) {
@@ -226,14 +239,30 @@ static void renesas_sdhi_sclken(struct tmio_mmc_host *host, bool enable)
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
+		 * HS400 here once the timing is no longer HS400.
+		 */
+		if (priv->hs400_active && new_clock &&
+		    host->mmc->ios.timing != MMC_TIMING_MMC_HS400)
+			__renesas_sdhi_reset_hs400_mode(host, priv);
+	}
+
 	if (new_clock == 0) {
 		host->mmc->actual_clock = 0;
 		goto out;
@@ -253,12 +282,23 @@ static void renesas_sdhi_set_clock(struct tmio_mmc_host *host,
 
 	/* 1/1 clock is option */
 	if ((host->pdata->flags & TMIO_MMC_CLK_ACTUAL) && ((clk >> 22) & 0x1)) {
-		if (!(host->mmc->ios.timing == MMC_TIMING_MMC_HS400))
+		bool hs400 = (host->pdata->flags & TMIO_MMC_HS400MODE2) ?
+			     priv->hs400_active :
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
+	if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_active)
+		clk = 0;
+
 	clock = clk & host->pdata->clk_div_mask;
 	if (clock != SDHI_SD_CLK_CTL_DIV1)
 		host->mmc->actual_clock /= (1 << (ffs(clock) + 1));
@@ -315,6 +355,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT5	0x018
 #define SH_MOBILE_SDHI_SCC_TMPPORT6	0x01A
 #define SH_MOBILE_SDHI_SCC_TMPPORT7	0x01C
+#define RZG3L_SDHI_SCC_HS400MODE2	0x020
 #define RZG3L_SDHI_SCC_HWADJ4		0x022
 
 #define SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN		BIT(0)
@@ -333,6 +374,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT	GENMASK(15, 0)
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
 
@@ -351,6 +393,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT_DISABLE_WP_CODE	0xa5000000
 #define SH_MOBILE_SDHI_SCC_TMPPORT_CALIB_CODE_MASK	0x1f
 #define SH_MOBILE_SDHI_SCC_TMPPORT_MANUAL_MODE		BIT(7)
+#define RZG3L_SDHI_SCC_HS400MODE2_HS400EN2		BIT(0)
 
 static inline u32 sd_scc_read32(struct tmio_mmc_host *host,
 				struct renesas_sdhi *priv, int addr)
@@ -365,6 +408,18 @@ static inline void sd_scc_write32(struct tmio_mmc_host *host,
 	writel(val, priv->scc_ctl + (addr << host->bus_shift));
 }
 
+static void renesas_sdhi_set_tmpport2(struct tmio_mmc_host *host, u32 tmpport2)
+{
+	struct renesas_sdhi *priv = host_to_priv(host);
+	u32 val = tmpport2;
+
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		val |= sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2) &
+		       ~RZG3L_SDHI_SCC_HS400MODE1_TMPOUT;
+
+	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, val);
+}
+
 static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 						 bool force_clear)
 {
@@ -375,14 +430,12 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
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
@@ -488,6 +541,12 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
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
@@ -515,7 +574,16 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 		       SH_MOBILE_SDHI_SCC_CKSEL_DTSEL |
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_CKSEL));
 
-	renesas_sdhi_sclken(host, true);
+	/* Reprogram the clock now that the HS400 divider bypass is active */
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2) {
+		renesas_sdhi_set_clock(host, host->mmc->ios.clock);
+		/* set_ios() is bypassed here, so update the busy timeout */
+		if (host->get_timeout_cycles && mmc->actual_clock >= MSEC_PER_SEC)
+			mmc->max_busy_timeout = host->get_timeout_cycles(host) /
+				(mmc->actual_clock / MSEC_PER_SEC);
+	} else {
+		renesas_sdhi_sclken(host, true);
+	}
 
 	if (priv->adjust_hs400_calib_table)
 		priv->needs_adjust_hs400 = true;
@@ -609,11 +677,9 @@ static void renesas_sdhi_adjust_hs400_mode_disable(struct tmio_mmc_host *host)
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
@@ -624,9 +690,20 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 		       ~host->pdata->tmpport2 &
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HS400MODE2, 0x0);
+
+	priv->hs400_active = false;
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
 
@@ -679,6 +756,7 @@ static void renesas_sdhi_reset(struct tmio_mmc_host *host, bool preserve)
 				sd_ctrl_write32(host, CTL_SD_STATUS, sd_status);
 
 			priv->needs_adjust_hs400 = false;
+			priv->hs400_active = false;
 			renesas_sdhi_set_clock(host, host->clk_cache);
 
 			/* Ensure default value for this driver. */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index 41a5368fb385..ad052e6ca93f 100644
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

