Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750338;
	b=V/M9rZjQLWOVHAbUpLj8Bvg7YmQlfaC3MDSBXO3k6TDSDATzPTHZyVN29YKMEXXf9Tff
	 ZbMHBQLhjtB5VLLCbWQOctSBgiRNfPr/6TigE09jnlNRDmgr/mZpBasy65Ip8WcJat03V
	 x6setTruNsNIwdmmBp+SBE5EHvf/QoOed4OiP99dMouCP9cHSy0oC0bUszxSCfm+Wt3gb
	 4rZkmtPHdHo8qAJVqpz+tuenmeVEFYyCTVwqNV/OBlpo43GAntm+8sy8MJK8UjApl1a/4
	 VEjyFiGbD/58gc20Y4t1FyJ13zawfrrh0HV9ITqb7kJKK2Hjd6zFvJsxrhGfFr2wehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
	b=d1oZ2HKK/7c12BU2ioxi1oPINLGRDcDPnSmOXiyBFBJiYJIJUKbpRj0V69D7aJPazluI
	 LULPcaomOpcxs+eav9c8Ncl6kYrh/V0rM5Y9ByKhy4YCneuwQhImnopNj8QBO3KZ7LThA
	 3Z056JkPQxJDtDDwh0S83BDU4UbS+ldbDyceLueZgY9+QGO678q0rqcZ7FZISVuFi6eww
	 zYCSiHRCZWWKJ/qHaiIy9/57q0RvIif0A/5ud0R8djk3TFpqFjLtQl/9NWkQ44cALussB
	 Ae499MpB65VLhXZ+Pdzv3ADaHNi7U0pZcvxcYEYx+0LP1hjITMvMyxfYqoxIyOmRLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=PGnLwj1C;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F5C606A68E
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 20:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F5C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=PGnLwj1C
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4563935f8f.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750336; x=1799355136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
        b=PGnLwj1C3G6w7rNcZ7wHV4qSvAm1nYL5J4BYCWcYyAn6/GcmFqVssTI+7y3IcHBgV/
         JR+W7vt294KGQE1ZRJ8Vfqfe7vP9bFpEjZTVSoOFRGeYk8TmpklNdQuI2+AW80b2X9EN
         MZNGsmUlw8UXp3Py729HQUOD9qtuU5IFUNSuBE3w0yFA7URIXoz+irV9pgOkOGJ5N4XS
         CawkYdkt+Is9DyY7imfI0GgQrMOLifeztqcQc16UKHSWZKnjWxfM1FtQDFJkZ5t/JMhy
         jkk81vSOOIVJ1iPAQ0NYHzSOi2+sRFshNt6tBv5zxOe5aRb2u5avk0fIu1uQsmtfv/ci
         jclw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750336; x=1799355136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NlTjllVi1hbUuCQ7HSZWvrNKNSc+ab6dgUk2kAxqugg=;
        b=DKSVyrZlBdC7IOvTmpw8/dHbzKXFkanwmA6+MyEx2DjU+BLe3DeDdwMhDYW3fHVnk5
         gbI57xDvea14gn+4nWpK0VSibIqbM/YZhnCql71yCm31WXdG2fICKuRRg/4zLbwO1oIe
         GfNI8jkUY0vfjrQklFA9tKpgKS4MUOBnL3FQNpx0Ry1gq1nhlSYzVKRC2uMlrh77/3mY
         EbfkgbJxW97L7ICV3yaT3U0SDELnRLRMDa0IfJtzxpSe93xJCc5VSGTbtJGjJsKBZ00r
         rzO1J1Oif6iKpXaMtpR7GhVeqjN1XyuaynVzEiAokNALQ3lXSSoeHSi7UM8xojqpnuur
         YIeg==
X-Forwarded-Encrypted: i=1; AL+hErHlM8T1IBaN1fwmKb8pBzJvFIBYYR2xZ/HBDmmDlFIldHuEkKCJqBXrqZX5lazp8xUUXEk0tc0cKGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeRyJ80M0NwIIFTAorlQpZGAJX1+0oHYOB+6sCqdR0lw+RA6M8
	8CHsVGzQ4LiyeA66tWINDcmrJry8Q6at9Jqzcp8GpqmPtLD04agVOehHbRV9VZE8bGs=
X-Gm-Gg: AZFdTZdZBrxKpMjVhm9PW+8atugW+v92ptQuczROEY3bR12IZUQLkthpNayjd8FsSqv
	18M9AM21mqmL7y0007vW4npu0cD1iG7uVUDbJ7vGsG53C92IHBjB5e32kCKjw7l36I9WYDcG7WK
	Qu0uku6uxbb+RGn8hBCe5CfyjoSvHMrV4gcVJxuvDYgv9XE6pGWxeJ7kiKzULrywygcCm/xw/aA
	x7KAZDkoRlI15JXYVxgWmiB5ZVRISWWmpFpi8fzi84CRTM4OeeuWg6N1JQTMdHYWukgWG8bEcwG
	Dw4EiiQCGb4D6CMyE0z5QGNGLudrWykmp+ftGpkOoVoA12xgReQu3ncghctLexbHlp0Bfgl9drZ
	NBC1+ZvLTTNn9AiecJ67wtxywLT0hBPSmPG88WnEE+4bNup10cCa53GMWCgpPGqDvwc8RSpqdWs
	NyvDdNlehHxe9KPVqbBqQKpDMKP6z8w890wxLOuuUBs5etKNx+yaSN9YcGH5V4KtCgJgggr/zRn
	dwdZcsJpL9SGpY3rJuBdVCOXRuAqPbINZBm2BkZJ+otC+0WUSGORgKmGJk07Ao3dYrQMuMTfmGf
	UyNvHMPHKGNhtqLtYl2VnrfZZBrILvv7mECxcwAitW00RxC9d9H/YUbTHjPkRkoRy0veoWNpXYl
	OGsz9FEyLA7+hVZPRYMsOgQdfTuVu2YNAofsNL309T0x/fpveocsZO6MiLSX6vi0qCA5aVhbpw+
	TRBQrSXvsnxg73naajxCRMohieWFcr/WnD1mWyLME=
X-Received: by 2002:a05:6000:2287:b0:4f0:fb6f:b43e with SMTP id ffacd0b85a97d-4f0fb6fb91emr54155635f8f.3.1798750335709;
        Thu, 31 Dec 2026 12:52:15 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:15 -0800 (PST)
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
Subject: [PATCH v4 2/4] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 21:51:16 +0100
Message-ID: <20261231205203.1472700-3-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

Add support for the SDMMC controllers found on Microchip LAN969x SoCs.

Like SAM9X60, LAN969x generates the base clock internally by dividing
the generic clock (GCLK) by two.

However, LAN969x requires a full software reset before disabling GCLK
to allow the internal DLL to stop. Otherwise, subsequent software
resets and I/O requests may time out.

Stop SDCLK before performing a full software reset and reset the
controller before disabling its clocks during runtime suspend and
probe error handling.

This follows the workarounds documented for similar SAMA7G5 issues in
Microchip DS80001016K, sections 21.1 and 21.3.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v4:
* Use the existing clock gating and resume paths instead of keeping
  the input clocks enabled across runtime suspend.
* Reset the host before gating GCLK on runtime suspend and probe
  failure. Sashiko flagged the deferred probe case.
* Stop SDCLK before full resets on LAN969x and reference the related
  SAMA7G5 errata in DS80001016K, sections 21.1 and 21.3.

Changes in v3:
* Set pm_runtime_disable_clks to false instead of setting keep_clks_on
  to true.
* Explain why LAN969x must keep its clocks running during runtime suspend
  and reference the similar SAMA7G5 erratum (DS80001016).

Changes in v2:
* Add LAN969x match data to keep the SDMMC clocks enabled during runtime
  suspend.

 drivers/mmc/host/sdhci-of-at91.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index 8acf2ddf5885f..29b3ef152cad7 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -38,6 +38,7 @@
 struct sdhci_at91_soc_data {
 	const struct sdhci_pltfm_data *pdata;
 	bool baseclk_is_generated_internally;
+	bool reset_before_clk_disable;
 	unsigned int divider_for_baseclk;
 };
 
@@ -116,6 +117,16 @@ static void sdhci_at91_reset(struct sdhci_host *host, u8 mask)
 	struct sdhci_at91_priv *priv = sdhci_pltfm_priv(pltfm_host);
 	unsigned int tmp;
 
+	/*
+	 * Stop SDCLK before a full reset, as for the SAMA7G5 SDMMC
+	 * erratum in DS80001016K, section 21.1.
+	 */
+	if (priv->soc_data->reset_before_clk_disable && (mask & SDHCI_RESET_ALL)) {
+		u16 clk = sdhci_readw(host, SDHCI_CLOCK_CONTROL);
+
+		sdhci_writew(host, clk & ~SDHCI_CLOCK_CARD_EN, SDHCI_CLOCK_CONTROL);
+	}
+
 	sdhci_reset(host, mask);
 
 	if ((host->mmc->caps & MMC_CAP_NONREMOVABLE)
@@ -157,9 +168,17 @@ static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.divider_for_baseclk = 2,
 };
 
+static const struct sdhci_at91_soc_data soc_data_lan969x = {
+	.pdata = &sdhci_sama5d2_pdata,
+	.baseclk_is_generated_internally = true,
+	.reset_before_clk_disable = true,
+	.divider_for_baseclk = 2,
+};
+
 static const struct of_device_id sdhci_at91_dt_match[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = &soc_data_sama5d2 },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = &soc_data_sam9x60 },
+	{ .compatible = "microchip,lan9691-sdhci", .data = &soc_data_lan969x },
 	{}
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
@@ -269,6 +288,13 @@ static int sdhci_at91_runtime_suspend(struct device *dev)
 	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
 		mmc_retune_needed(host->mmc);
 
+	/*
+	 * Reset the controller so the internal DLL can stop when GCLK
+	 * is gated, as described for SAMA7G5 in DS80001016K, section 21.3.
+	 */
+	if (priv->soc_data->reset_before_clk_disable)
+		sdhci_do_reset(host, SDHCI_RESET_ALL);
+
 	clk_disable_unprepare(priv->gck);
 	clk_disable_unprepare(priv->hclock);
 	clk_disable_unprepare(priv->mainck);
@@ -438,6 +464,9 @@ static int sdhci_at91_probe(struct platform_device *pdev)
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 clocks_disable_unprepare:
+	if (soc_data->reset_before_clk_disable)
+		sdhci_do_reset(host, SDHCI_RESET_ALL);
+
 	clk_disable_unprepare(priv->gck);
 	clk_disable_unprepare(priv->mainck);
 	clk_disable_unprepare(priv->hclock);
-- 
2.98.0

