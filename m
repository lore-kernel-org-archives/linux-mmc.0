Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797520475;
	b=Oj2phYtyJ//TUEnCDtAI3Ybsptf+UOu/8N4kDV9Sw+GnXJ2nniJe++D5WeG0t/97ZjQX
	 jN9bI17IX6nFTrPmudkHa7rKiU+CSKc6mnrAtU/AzkW9cmprd7t9priK3SfzKXTxN9G2a
	 wXzHZt4/XyNuuOKbTAwSoFCdQiAE96tqCrDaszql4x717RfzKJYDASsB91FPFdNHYpASK
	 uFoMN221MnvcR7PFLaa1XieBhSuNKqlDIN3aHY3NCM+R4176Nl1CUHzihw0LqDRfwEqC9
	 +p4f7XIqFEmru5SULqZ8HpvlGwPuX65grf8ZnBDDHKullhKRHwJ9wcz09JsLb5Gpnqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zHUvhM0j45qD/MAf7D5neIKvD+1Jw5hcL80irUKAJfw=;
	b=bJQcNnaGCtd60W23/VzSvTpkGcyQv2AVjz62P5YHGlFRQy+3GxNsSBS+WjyZ+eahDC5l
	 U1vXVPLKmZSp/Zy/4QwpWFc2T0cN/KWPt+5Idcl+qS40ypOHaXgQvfNO8sRG7zJHVpRqT
	 Fh2xEZRIAOSfH1DYWMEijZ0babEV2xrsdtk/W6CDi6oQ8RXUAC5LuDBZkNXyz1YCKu8d8
	 CIYBOlZs8zeTzsOh0Ile0QXOHYBkIW20CBqAbzyrkPM+XLvJZSeG2vU9tCu1J1ZVqdUQ1
	 xxBlmFz/y6PMkZ6FKxhEjY4vrVNflcgb4/VLGuDKY7gsxsidEHKnQnyWJs/xhYC16Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6mmRUXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30D5606A323;
	Thu, 17 Dec 2026 15:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6mmRUXb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797520475;
	b=a76r73Tg9w5HJ8/b6RwEGQvuBHvhgTNYkQvIDtahkMg384xm1NSTZy7dkVGSI+bps/7C
	 CD1Pq63TiSeYrW4Vr3WonV57AMvBRrb2AXgdA0zdc9r+aJ5ILWIhecEq5K8AWIPR/p3dG
	 nyWgUonr1lSwCYS8IBIr1AT8fdBlqIrTz4ZFxjI0gLY7MBErNzH3OHEuomzL5QxRglNRd
	 SJ1VoKvPvT+w7Rtw/gotOAIhSKg6Mvr8zB71NxHH4b+zckpIK4TgbDKLlRq/pDk2e/AIz
	 3DD7m4ISrD70+maUIATopF4RwVHC7CRCBAnmOmcURoZ2pcM+PQlCSHXz+bj7TvLQNMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797520475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zHUvhM0j45qD/MAf7D5neIKvD+1Jw5hcL80irUKAJfw=;
	b=VaxH0kDNl5aBsuvPDRs7Hh5HMZowzQwggatci+uWjv53aHFlqIw5Dg1GbqSvoIMVT/9V
	 j6Ji6ZPtliAvUrSEtPB+UXHDUwL5DBG7j81h607t2IsCloJdaqaqx1CaAYlT/aQKJLg86
	 TBnbd51GLu1VnO8S552PeWlxg/MLupnGYEOkdbVqjIBiZI4Y91Nrdvu3fCV6mRSrpRDuN
	 poj8THOdgMHp8YRGHZXqD6HTZuJLXK6dzS0ysvfEWTcrl/NXfBQ/tJUgzD92PYT7b2gdH
	 uzo+ZyQuIYxvKgCgipTQiI5I/qMH5Q6BwAly3WXCt+qakadGUcPy57Ee/llYUz7BfOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCCF41F000DD;
	Thu, 17 Dec 2026 15:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520475;
	bh=zHUvhM0j45qD/MAf7D5neIKvD+1Jw5hcL80irUKAJfw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h6mmRUXbcwtcV+OpcotL+DiC0EGWBESNllVc7u2fq/ugtRzr8hyu9a/FbCjhb+RI7
	 C+mmCpk01o2qDuqed0e8KUNF/nGSr4v37h72Oa+5EZgPb2FXN8R82L82JwDz096KKx
	 oqB0tOeqT9N4JwjROBVoIfCSOt4jyKv3mRTxZH9OPuVDibnpApg9yoFB5l/0yFGEcw
	 ODU3Pc2+zF1j5ImIKuGhOohisB3PQlIIHqVnggAfhSK2x7C9O+5hbkS5fB6wgq540P
	 Vg0g5B2OZcny8vFdHNmqGOOD26dTZL6LrCGWN6NK2rMlrr/hP20jWwUTf6mSMl6hOO
	 DSth9eeq+TL7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F25454CE5;
	Thu, 17 Dec 2026 15:14:34 +0000 (UTC)
From: Alexandre Rapaille via B4 Relay <devnull+arapaille.atlr-engineering.com@kernel.org>
Date: Thu, 17 Dec 2026 16:14:35 +0100
Subject: [PATCH v2] mmc: sdhci-msm: resume the controller before removing
 the host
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
Message-Id: <20261217-sdhci-msm-remove-rpm-v2-1-518fcda59245@atlr-engineering.com>
X-B4-Tracking: v=1; b=H4sIAFr8I2sC/22PQQ6CMBBFr2K6dgytUNCV9zAsSjtADW1Ji42Gc
 HdbjDuXb/L/y5+VBPQaA7keVuIx6qCdTcCOByJHYQcErRITVjBOGa0gqFFqMMGAR+Migp8NNGd
 eU46yxEaSVJ099vq1a+/tl8Oze6BcsisnOhEQOi+sHPOpn1kyw8QoTE6onBh1WJx/78sizabfC
 P5/RKRAoapVU/BLVZeivIll8oB20BbTl3Y4SWdIu23bB6/m4IL3AAAA
X-Change-ID: 20261215-sdhci-msm-remove-rpm-836716ec4e8c
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Pramod Gurav <pramod.gurav@linaro.org>, 
 Georgi Djakov <djakov@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-mmc@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Alexandre Rapaille <arapaille@atlr-engineering.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797520474; l=2427;
 i=arapaille@atlr-engineering.com; s=20261118; h=from:subject:message-id;
 bh=wUB12oKMh4ntNcj8oOtVA5kMjNoGJb0QkCqoB4/wzhw=;
 b=JpgKY2/AZwOVI5pFQmriZdqxLKoKdYifatBmsip0lAHQSVLJgMg6F0+JGIuewJkT2tsgMxOif
 VFx4kQY3XRWAI8RZjfFg6MNfncRPxK3xUMGGMaDmznWHfwdpu2ytcza
X-Developer-Key: i=arapaille@atlr-engineering.com; a=ed25519;
 pk=xskH/sIiNU/aZCeGeBB1TK/AuiG3MXlX0m2wMlbMl08=
X-Endpoint-Received: by B4 Relay for
 arapaille@atlr-engineering.com/20261118 with auth_id=1560
X-Original-From: Alexandre Rapaille <arapaille@atlr-engineering.com>
Reply-To: arapaille@atlr-engineering.com
Content-Transfer-Encoding: 7bit

From: Alexandre Rapaille <arapaille@atlr-engineering.com>

The driver core drops its runtime PM reference before ->remove(), so an
idle host can be suspended, clocks off, when sdhci_msm_remove() reads
SDHCI_INT_STATUS and resets the controller. On msm8974 this unclocked
access warm-resets the SoC.

Take the runtime PM reference first. If the resume fails, treat the host
as dead so that neither the read nor the reset touches it.

Fixes: 67e6db113c90 ("mmc: sdhci-msm: Add pm_runtime and system PM support")
Cc: stable@vger.kernel.org
Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
---
Tested on a Fairphone 2 (msm8974) with next-20261127, whose sdhci-msm.c
is identical to next-20261214. The test unbinds and rebinds the driver
of the empty, polled SD slot every 0.5 s: without the patch the board
reset within 5 s in 3 runs out of 3; with v1, 3 runs of 10 minutes
(1574 cycles) completed with no reset and no warning. v2 passed the same
test: 2 runs of 10 minutes (1033 cycles), no reset.
---
Changes in v2:
- Skip the register read when pm_runtime_get_sync() fails (Konrad).
  sdhci_remove_host() still writes a few interrupt-enable registers on
  a dead host; that path is best effort.
- Link to v1: https://patch.msgid.link/20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com
---
 drivers/mmc/host/sdhci-msm.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 32b1bcba47d6..31b1e83bf101 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2925,12 +2925,14 @@ static void sdhci_msm_remove(struct platform_device *pdev)
 	struct sdhci_host *host = platform_get_drvdata(pdev);
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
 	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
-	int dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) ==
-		    0xffffffff);
+	int dead, ret;
 
+	ret = pm_runtime_get_sync(&pdev->dev);
+
+	dead = ret < 0 ||
+	       readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) == 0xffffffff;
 	sdhci_remove_host(host, dead);
 
-	pm_runtime_get_sync(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-sdhci-msm-remove-rpm-836716ec4e8c

Best regards,
--  
Alexandre Rapaille <arapaille@atlr-engineering.com>


