Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051213;
	b=nyjwptKtv+6DWNocl54XOySAE5D4Q26TuU4CKD9+Gwyy2obgNkJn0uA4AY4CvaSIPchE
	 ryVTarS5AYFKZ8lrgqkVf7aGDQ0YN78WJGSIGl8x7m6mFqsTHJHdx6hjOpkUcV492jTRv
	 pAfGZtEGN4YYBNe/FMn28p6B+Phoei70S1yfbKS6dAWVXz8+MELwHbjvPl+hJ879ODpfP
	 5qzz5xqysRY6WY1f9Fh9XDjV/EgqJoXRs/GsHcnTCnN6kiNYKm8xOf1aZC5iGBrUm9VYv
	 cFnjanMLDepmZ6SrqTrZwx2Y8QV4AG/njtCXbcXHin0sNYfJcoIBbZbf+GHwsoTu4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051213;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=lJFdCdrzSVNOo3/gBQFN7vLRJ9C2/eCQOlIOmm2m+fM=;
	b=OeuggQG1ggp3orcEqzVXAvX0OExGmKkYZRYScvwQ0kOqRFvG+R6OWkJsEUoEHkHoHUfb
	 dW8dwR1zkf4fAlM85f7cXdckB4FDtsqx2bqzLAoHYCKZ/sE+/5Z5BKh5sNHtmvkebSder
	 AkJW+meKFPsSQHoGbNRVGsZyIEw1mu8d9tOAnizMOGTyoeHz2PoCTEqALTmQ92YwcwA3d
	 WlEtLM7aReyaYDoElAZZK7iEEPEz7CkGFii6ySWep2M4/wA1atRbCptYwa4cxOh9mA9JY
	 9RjgF4VugDq28PN5UrloSWFQ2bZGcCIk8q6jKOACxMskgvoeNzNjK8fGoNe+l2K+YNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pAypDIPa;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3DF606A689;
	Wed, 23 Dec 2026 18:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3DF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pAypDIPa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798051212; x=1829587212;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=zrCxTRoeYYOC5u4yIFSGFav8477Y0807C86xnVO6YYE=;
  b=pAypDIPabT8YV62Db5A+2o+jzfFKIQqSTR1m5kCo6tIJwk+WFJH2MeFP
   rZBrqZnRVo9AzC7ag6giQBiV/zeXvmeYf018FBF/yF44hSDjqht191jr+
   WzxI1j0fth2jMz0fPEZpD5FWUCOKUSvimuJ/6iqHCDCozu0EZQjN4qMYz
   /UYfWyDqS6Y0pTB5pIUiQ7MU6KwxApOaZi0ewAETs1G9FMBeyyv+TXSzi
   IUH5nwOJTRACzAZotEU9HFR+yKqjInSfdYWows/DFPuqjsyktOS5xXL+5
   XUyi2jxo4Hc8LKLknhlMeqNzJ5ed7cTn9jgOLWfFF7oR2s5fqNK6WuA86
   g==;
X-CSE-ConnectionGUID: nGsVssOwQGa99FJRR+Ywnw==
X-CSE-MsgGUID: pIpxKgD8ROChXUXmpjvbdQ==
X-IronPort-AV: E=Sophos;i="6.29,123,1794898800"; 
   d="scan'208";a="68503753"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 11:40:12 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 11:40:11 -0700
Received: from ROU-LL-M51280.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 11:40:08 -0700
From: Aubin Constans <aubin.constans@microchip.com>
To: Robert Marko <robert.marko@sartura.hr>, Adrian Hunter
	<adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Claudiu Beznea
	<claudiu.beznea@tuxon.dev>
CC: Eugen Hristev <ehristev@kernel.org>, Romain Sioen
	<romain.sioen@microchip.com>, Nicolas Ferre <nicolas.ferre@microchip.com>,
	Ludovic Desroches <ludovic.desroches@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, Ryan Wanner <ryan.wanner@microchip.com>,
	<linux-mmc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, Aubin Constans <aubin.constans@microchip.com>
Subject: [PATCH v3 1/1] mmc: sdhci-of-at91: disable selectively clocks on pm runtime
Date: Wed, 23 Dec 2026 19:39:19 +0100
Message-ID: <20261223183920.421213-2-aubin.constans@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223183920.421213-1-aubin.constans@microchip.com>
References: <20261223183920.421213-1-aubin.constans@microchip.com>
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

From: Claudiu Beznea <claudiu.beznea@microchip.com>

SDMMC run-time clock disabling is not supported in newer SoCs, including
SAMA7G54, SAMA7D65 and LAN969x.
Disabling the SDMMC input clocks in sdhci_at91_runtime_suspend() starts by
disabling "multclk", also referred to as gck, and that may trigger the
"GCLK cannot be stopped" silicon erratum [1] which leads to unpredictable
behavior.

Make the clock disabling scenario conditional:
- still enabled for the sama5d2 and sam9x60 compatibles (which are all
  those implemented at present),
- otherwise avoided by default, for subsequent SoC families.

[1] Microchip document DS80001016:
https://onlinedocs.microchip.com/oxy/GUID-CFE060D6-6076-46C0-B8FD-60B6DA382A42-en-US-11/GUID-3205B886-CA92-4E43-9495-A4B882B5DBE0.html

Signed-off-by: Claudiu Beznea <claudiu.beznea@microchip.com>
[Romain: Fix unbalanced clock activation/deactivation]
Co-developed-by: Romain Sioen <romain.sioen@microchip.com>
Signed-off-by: Romain Sioen <romain.sioen@microchip.com>
[Aubin: Rebase before sama7g5 support and edit the commit msg]
Signed-off-by: Aubin Constans <aubin.constans@microchip.com>
Tested-by: Robert Marko <robert.marko@sartura.hr>
---
 drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 15 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index 8acf2ddf5885..c0e73deed3d9 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -39,6 +39,7 @@ struct sdhci_at91_soc_data {
 	const struct sdhci_pltfm_data *pdata;
 	bool baseclk_is_generated_internally;
 	unsigned int divider_for_baseclk;
+	bool pm_runtime_disable_clks;
 };
 
 struct sdhci_at91_priv {
@@ -149,12 +150,14 @@ static const struct sdhci_pltfm_data sdhci_sama5d2_pdata = {
 static const struct sdhci_at91_soc_data soc_data_sama5d2 = {
 	.pdata = &sdhci_sama5d2_pdata,
 	.baseclk_is_generated_internally = false,
+	.pm_runtime_disable_clks = true,
 };
 
 static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.pdata = &sdhci_sama5d2_pdata,
 	.baseclk_is_generated_internally = true,
 	.divider_for_baseclk = 2,
+	.pm_runtime_disable_clks = true,
 };
 
 static const struct of_device_id sdhci_at91_dt_match[] = {
@@ -164,7 +167,7 @@ static const struct of_device_id sdhci_at91_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
 
-static int sdhci_at91_set_clks_presets(struct device *dev)
+static int sdhci_at91_set_clks_presets(struct device *dev, bool start_clks)
 {
 	struct sdhci_host *host = dev_get_drvdata(dev);
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -175,9 +178,16 @@ static int sdhci_at91_set_clks_presets(struct device *dev)
 	unsigned int			preset_div;
 	int				ret;
 
-	ret = clk_prepare_enable(priv->hclock);
-	if (ret)
-		return ret;
+	/*
+	 * Manage clock prepare/enable procedure depending on if the board
+	 * support runtime clock disabling and if we come from the probing
+	 * or restoring procedure (for backup+self refresh).
+	 */
+	if (start_clks) {
+		ret = clk_prepare_enable(priv->hclock);
+		if (ret)
+			return ret;
+	}
 
 	caps0 = readl(host->ioaddr + SDHCI_CAPABILITIES);
 	caps1 = readl(host->ioaddr + SDHCI_CAPABILITIES_1);
@@ -227,13 +237,16 @@ static int sdhci_at91_set_clks_presets(struct device *dev)
 	writew(SDHCI_AT91_PRESET_COMMON_CONF | preset_div,
 	       host->ioaddr + SDHCI_PRESET_FOR_DDR50);
 
-	ret = clk_prepare_enable(priv->mainck);
-	if (ret)
-		goto err_hclock;
+	/* Same clock management as for hclock */
+	if (start_clks) {
+		ret = clk_prepare_enable(priv->mainck);
+		if (ret)
+			goto err_hclock;
 
-	ret = clk_prepare_enable(priv->gck);
-	if (ret)
-		goto err_mainck;
+		ret = clk_prepare_enable(priv->gck);
+		if (ret)
+			goto err_mainck;
+	}
 
 	return 0;
 
@@ -269,9 +282,11 @@ static int sdhci_at91_runtime_suspend(struct device *dev)
 	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
 		mmc_retune_needed(host->mmc);
 
-	clk_disable_unprepare(priv->gck);
-	clk_disable_unprepare(priv->hclock);
-	clk_disable_unprepare(priv->mainck);
+	if (priv->soc_data->pm_runtime_disable_clks) {
+		clk_disable_unprepare(priv->gck);
+		clk_disable_unprepare(priv->hclock);
+		clk_disable_unprepare(priv->mainck);
+	}
 
 	return 0;
 }
@@ -284,7 +299,7 @@ static int sdhci_at91_runtime_resume(struct device *dev)
 	int ret;
 
 	if (priv->restore_needed) {
-		ret = sdhci_at91_set_clks_presets(dev);
+		ret = sdhci_at91_set_clks_presets(dev, priv->soc_data->pm_runtime_disable_clks);
 		if (ret)
 			return ret;
 
@@ -292,6 +307,9 @@ static int sdhci_at91_runtime_resume(struct device *dev)
 		goto out;
 	}
 
+	if (!priv->soc_data->pm_runtime_disable_clks)
+		goto out;
+
 	ret = clk_prepare_enable(priv->mainck);
 	if (ret) {
 		dev_err(dev, "can't enable mainck\n");
@@ -359,7 +377,7 @@ static int sdhci_at91_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(priv->gck),
 				     "failed to get multclk\n");
 
-	ret = sdhci_at91_set_clks_presets(&pdev->dev);
+	ret = sdhci_at91_set_clks_presets(&pdev->dev, true);
 	if (ret)
 		return ret;
 
-- 
2.43.0

