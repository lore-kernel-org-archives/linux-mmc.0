Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532782;
	b=rR+Y+zjIVBX5j9RUIyo6xAk8JqGRuiGRIc279YmJQhgbtE8LcLOF4qPQeKAI6H22a52X
	 BTg8K8jkNQz4irJea9XeIStzgYIf2LQM1z8hcIsiQfIn/VhpCIpmANK7hp/l1k1rm0w2V
	 VmeDtpmGw0wmR2ff6Qn8/vlpVZqOVFgIpbrx3kvkOKdyv8lvRNNItiv6xB+XRTJY9D/pE
	 hLyP+RjtRl10t2XCTcR52RTgCdZK63hV/uptdshCqMo4OKmJvPYtaI/tZbOQUE76VJhZU
	 ok+mZ9dH4aQ1vJLqlFEsc6Gtvt2wvou1/s+x/7HtZW15LMXhfkFwwcBbnRLngoaZKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
	b=W+STHutpxtL139HAboLlTYnHeEymTvlpPHnVCOS/nZ3gxDwdnNQocoTujsFocP/T2D+g
	 lWMV9mzHBLuN17CzLu2oxw7SJn0YTdF+V1V0y77LaDQSMoj2xNPWQk+o5JQw512SMpUAS
	 sqMyP6DC86CBOTVSk60O/mNSHvy8gw+gfvGjfr395roD3fIPuoeSHSmoizSmVl2jonkJU
	 WGJM6wmTaT11VFBZa9CFSzJj839YXl2yvRHe9OmAHVOkN7oApX3ZTYoqRg+IxmxmsANsM
	 HW3cqOHHXcwUaa+IKWsR2hZ3hvbzxUTk6Nv3YZduiMe706nsxBsT140k6kjidAKUBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPf43JBY;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858E1606A33E
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 18:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPf43JBY
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so874620f8f.1
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 10:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532780; x=1798137580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
        b=EPf43JBYmgod1Lx+VjVR2+cxtOLXEkNsBno9H2aHACCWiNOJhI2stxcEQFN7MjdHUp
         30JudsGyYKMpKFMH9+tQjzS7dZwRGkArhzldLOLutdRvGwL14+nBTY9VEXfmRh+8qJBv
         B1fM3hhxh+yRh3koEkBzqAkkiwerB4ubOqSXGxYYXaFa0at7yf5BZMPZEln4f+CcAGsC
         NrQT0IUBfVB7NzbYHQamxwVvK38m7BLT/Svi11wqN4ovFLGQrJVeZ99vq77/gIydNTKp
         A8MnO4aLtcuc2X2c1gBFLmtW6RNORFs9zm5V1cy8H8TWqo0SmJb9+v2nk6+35+X6mQHf
         ZXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532780; x=1798137580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
        b=LWeBj5mZpEYvWJ7nH3pK5v9JxROokhWwFJrI6RC0IFOFzrAfEYcs/OqkKRAWnEZLvB
         9HcL0jdCf78mujvtHPPpuP1U4P1Qhe9IJdELCyZFUNhEZDoxT45S2tLoeafJf+dHAJr7
         l6cp4MTLdDCUaE8x4VhSNNhnxjfxaaFb8R1Uv0HqMJCfIeRXfteFLgWvtO59HMo06uMT
         K5DEMchugImpQntMc35Nd2Xem5fNC0o21QdZTjP1jKDWOshm/u54EeDNWLhCStEK14WI
         S5Spth+qmUFdnbemOniCqqvXtmXJvnWSoUH22+4EEF84AKi2AVYXLKFCVG7l59qIJMKE
         eh4A==
X-Gm-Message-State: AB4q+uGSlkoH2IN8HC5FidcoBAlqerVkNpWm7STVQfKDmxbl4ZoLwn4J
	uZV+XlRhXRbo1Y/pYP7O1FTVxEIVMUXxHFRJGQJaPpJYMMKNHwGesTZC
X-Gm-Gg: AZFdTZdxDHIyQ9tD+tBO2TzTbXKkFPuWJ/hMwiDDJB4bZx9htBB+ZJBRZWLKnSqUmsf
	IBiUGMZehMfXg4kzl3Dlalgbfi0YoY9ij/R9tAj5ytYaH3Hi2SV6ekoZlVKTx8ZolA9WVAGM1US
	5Cd19aG4dzImWCBx3VRR14+FrSljSvu0Uz7WGseS/oC8mrz7JUkUogOxTYPiDSnK99Erj9tg7il
	MfPcUH6iiVZsKNBAI7Rlz1Ceev79pcjWvKTpO5yDrTC2al2vCddHy9KmCs5XX8IB1AYviUKJX6k
	OPRrcgsECKd8LQZvgynoqSViH6lRkdYbzp3qHAA45ngvFYTeYwHNx3qIfCzM/oXQCYRTq7llTeq
	uy/TV0jWJ4nKEVBAfwNert0WVsUl2BVSe/GTz3nDfQQDtNDXlNI3ZcWmOvJS6VN6Nl/WwTz/Dxf
	xdcx74JOaGgaq/Bp7WPbpjHL2h9k2TOxSjrpe+dDtZqKvguFtbFWm7mcZnfOHqKvjw9XOdY/GE2
	D4snzDPBhYDWZ/1mtwODN/4MZhkjkY8sOGqgLwFWFSrO33JYLkiM04UrBk0LHHqAXglb/o09ZS8
	dBRm+wuliMDnDPVfaJPPd1GdYX5Vf36q4V3BxFbWTnXCDQkoXg1ZTgWjRS8ljOkf+gMDNZMpWUq
	sJZw9LnfPZa+S
X-Received: by 2002:a5d:6f0b:0:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4ec1f58446dmr4851784f8f.19.1797532779940;
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:37 +0000
Subject: [PATCH v7 2/3] mmc: renesas_sdhi: Make tmpport2 register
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
Message-Id: <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=5428;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=9B2u5tUqaRhOlch1vYnvnnhu6DcFleZDBTKl3mvBVPI=;
 b=tAiR6RKAxqJMXrj8x8QNh3pF/RKkqiCn7HetKBc/WTY6tGIbYqhKrdVfdgWIkoVFk+pAmVRqU
 mFNk2LGl67kBuzncEsfu48eDXXH5Gf4z4LovLyGTz4zjzP5GPKYqp3Y
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- No change.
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
index 247577e6e8ec..41a5368fb385 100644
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

