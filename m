Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739748;
	b=mA3T4SHZeghI9O4FKNgb9jJzN29u20Ym7s/XrnW1sbhdQPMQASE6LHchy0DfSY2dbrmi
	 sW9lcamxC7AyP0v+qN4CiUFSmYpKkrsVCuQYHfCf2evI6FR5jR0vBA/Tu5QVjHrBV+1sC
	 VNxiGvuUUXfLqyJmzIG7z970v03/Unx6SEVKj3iOnflm6EhYhEVdvLioglf40bNdDDNNE
	 giW40y+BXjrhODsQIYV3oCCGwBOpZuQvMho/uPJC/n6HUEDV5IclbMRFRagW0zlA7xXh1
	 O4WI674s9avRBoEWm9VxjsBi2BT/MXFEke9vwNHdJVBlI3syYyu5WVItigA1pfvQmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739748;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TqC4raoTMunBh2qmbjIF0zipJQTgAINXCiVhe2s+FIc=;
	b=YXC9NXhDi0W5HqPxxz79IRo4QHW+SPxKcC7JWLMoynfSQ2rdmxPtyTSrPaUbXtOSQUUi
	 XbnnaZg8StCVF5Z1Je5TYKkT/mhR5HJovDtrPsFF0gLj0ndHUlQytQcqAgAbuNb3lIgPy
	 VQ7WkgoCjTsOHwAo0InEhQbZMOwpEt1RlZ0fDCGsSreXyo7qX8yXYsy/idp9qHwnf+Gpl
	 9TRg5dzVTbrFQXrVgOoU/SwBzDi+H+IcYhWkFLPk0zfyESqFwiZQvkqurlA4NmPyU4T/b
	 K43Qm9WJA/zIpMdYESN+Nco/pUyQ/Fw3vostnTWZbZOoq+F20aZZ7u7RWbseZ5L4opg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=EGvV6nJk;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E79606A31D;
	Tue,  8 Dec 2026 14:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E79606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=EGvV6nJk
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id B7A2920EA7;
	Tue,  8 Dec 2026 15:22:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796739738;
	bh=TqC4raoTMunBh2qmbjIF0zipJQTgAINXCiVhe2s+FIc=; h=From:To:Subject;
	b=EGvV6nJkZohWFhvlYwSG+rIu0CZkr6Hc4w8UzErfK18sgJcwpE9FuluzkanxJFpYX
	 CKFCuXFOou/P5uRaWBmIUmMmji77WvSrWFwVbVNE2+5joCeGu/yjyAAPMDyOTu33xn
	 +LBdkCSZouTVCNfqoRDjo49QEbERtAJIbQHJlicCUSg84gHWmP5fUT8Q7Cd7yYRE8s
	 yJDO6vaVPcciRT+rzK8URo9MOPz0bk4rHpuJEmQ783OJmCjkhkV2RcIqA6z/hbwSHU
	 gVjVvBHDG7mFp9ZjAR2zuBRGpkV7ryVfMIjpMVlGgb0wvvZK6NtIulyepJauKfRU5n
	 NbQdMnfSQKZVQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-mmc@vger.kernel.org,
	imx@lists.linux.dev,
	s32@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation"
Date: Tue,  8 Dec 2026 15:21:57 +0100
Message-ID: <20261208142201.19467-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.

The removed check was not a duplicate of mmc_validate_host_caps(). The
driver sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
every usdhc instance, and the check silently dropped them when the board
has no 8-bit bus. Without it, every 4-bit host that does not set no-mmc,
SD card slots included, now logs:

  sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus

Fixes: 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation")
Cc: stable@vger.kernel.org
Cc: Luke Wang <ziniu.wang_1@nxp.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 drivers/mmc/host/sdhci-esdhc-imx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mmc/host/sdhci-esdhc-imx.c b/drivers/mmc/host/sdhci-esdhc-imx.c
index e972de42b444..a2bc22a7eb23 100644
--- a/drivers/mmc/host/sdhci-esdhc-imx.c
+++ b/drivers/mmc/host/sdhci-esdhc-imx.c
@@ -1866,6 +1866,10 @@ sdhci_esdhc_imx_probe_dt(struct platform_device *pdev,
 
 	sdhci_get_property(pdev);
 
+	/* HS400/HS400ES require 8 bit bus */
+	if (!(host->mmc->caps & MMC_CAP_8_BIT_DATA))
+		host->mmc->caps2 &= ~(MMC_CAP2_HS400 | MMC_CAP2_HS400_ES);
+
 	if (mmc_gpio_get_cd(host->mmc) >= 0)
 		host->quirks &= ~SDHCI_QUIRK_BROKEN_CARD_DETECTION;
 
-- 
2.47.3

