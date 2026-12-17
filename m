Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514337;
	b=5pkd5RTsXbn3zIvsQzy0MhNcL0EDGRaRvl2gxQsBhxRzx9w5GjHEcLWLf6kCTajN1yCs
	 ELrStcL678ZWyMGB/O8O9n4rfz7t4lDGtzbVL5FbE6aiXz8Qpvl0O5fkrB1O9l8ihffGO
	 t8Ao1YqEYd4Fdc+HWoOJVl/5jqylSPdxIqlbKKxLzkosQToHU0oHrquezU77YclkeMcgn
	 HFyUMgbZxv/p9UlI7TVJEHlPUtpT0sHArSvapeY0gjwLOI9zEvx23bKKe1EGPgIDR0frF
	 V6RaE83xiF/CliB9PsD5ZrFPc7P4kr3FZTa55JozfSe3GNlHPhqcjiJVgmfU874rDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514337;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=782ZuIytROG4m0wAuba0QcCYpxnTiso5wnrpTn/yqp0=;
	b=z7VGjE5j9u/o057PvAUusnJFmfUg3rcioRXi1C6/XlsYIGmXdLMKfj3qD52zMd5OLkmK
	 LqP+2Eukqyxk5zl4rXxmbvQYHWA5qLvnf1SBBuIW+moC6cm/oqvsfawu6Bn9m4rNbw50g
	 PND+SyMITa3Hem2vcDUhlurlUlsL2xV69N9Gw+jAe1NjmvqcE+pjo8avllMWy5aRoSTaU
	 +C0RyFZDQPQvvH0XpUERoo+kOe1Q7cyD8lxSaCY5KFstk3vD1WGx0YuJJu17nVn4H8vCo
	 5NIx65qYNOUemOm2XcvLTmVhIhfKpwZk4VCuo9LxqrPMiPR9v0zpkEESUCSQG5OwxaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=QLBD7MYp;
	arc=none smtp.remote-ip=103.126.93.20
Received: from mail-m9320.xmail.ntesmail.com (mail-m9320.xmail.ntesmail.com [103.126.93.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D2A606A32C
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 13:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D2A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=QLBD7MYp
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715030892;
	Thu, 17 Dec 2026 21:32:04 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH] mmc: sdhci-of-dwcmshc: Move Rockchip CIT setup to CQHCI core
Date: Thu, 17 Dec 2026 21:31:57 +0800
Message-Id: <20261217133157.2861182-1-shawn.lin@rock-chips.com>
X-Mailer: git-send-email 2.25.1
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
X-HM-Tid: 0aa28433e8de03a4kunm0f25bfeec89bc
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRpOVklNSkxCGR0ZSEJKSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=QLBD7MYp54WlJQOyCBkn+2bQwIimxY+muOcYNjzhAGZ51cQ0idd1K+s+ERksyVvuHSj1QJ/xmtlxJ6Sg3c36c/J4BBdCTltiKwS1BMSVd0RTKDV/vRdHpghsBzoaef+UCOKsDz1FsbzDwJaMEHjDvnEAJKKft8lqM0JhVMSnzjc=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=782ZuIytROG4m0wAuba0QcCYpxnTiso5wnrpTn/yqp0=;
	h=date:mime-version:subject:message-id:from;

The Rockchip CQE implementation programs CQHCI_SSC1.CIT in
->pre_enable(), but that callback is only invoked from cqhci_request()
when !mmc->cqe_on.  It is not called when CQE is enabled during card
initialization, on the first request after resume (after
cqhci_deactivate()), or after SDHCI_RESET_ALL.  The reduced CIT is
therefore only applied after the first cqe_off()/cqe_on() transition.

Use the generic cqhci_host::cit field instead, which the CQHCI core
programs every time CQE is enabled in __cqhci_enable().  Set it in the
common Rockchip postinit callback once cqhci_init() has allocated
cq_host, and drop the SSC1 write from ->pre_enable().

Setting cit from ->postinit() happens after cqhci_init(), which is fine
because Rockchip does not set cqhci_cit_ns: cqhci_init_cit() returns
early when cit_ns is zero and leaves cit untouched, and the CQHCI core
only consumes cit later in __cqhci_enable().

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

No Fixes tag is added because, although the original commit failed to
update CIT on some paths, it did not cause any actual problem or
regression in practice.  This change also depends on the new
cqhci_host::cit support in the CQHCI core.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 5ec02b250de5..e7af02538102 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -288,6 +288,9 @@
 /* CIT_NS for the JHB100 SoC */
 #define JHB100_CQHCI_CIT_NS		320
 
+/* CIT in timer cycles for Rockchip SoCs: 256 cycles at 24 MHz = ~10.66 us */
+#define RK35XX_CQHCI_CIT		0x0100
+
 struct rk35xx_priv {
 	struct reset_control *reset;
 	u8 txclk_tapnum;
@@ -705,11 +708,6 @@ static void rk35xx_sdhci_cqe_pre_enable(struct mmc_host *mmc)
 	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
 	u32 reg;
 
-	/* Set Send Status Command Idle Timer to 10.66us (256 * 1 / 24) */
-	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
-	reg = (reg & ~CQHCI_SSC1_CIT_MASK) | 0x0100;
-	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
-
 	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
 	reg |= CQHCI_ENABLE;
 	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
@@ -971,6 +969,14 @@ static int dwcmshc_rk35xx_init(struct device *dev, struct sdhci_host *host,
 
 static void dwcmshc_rk35xx_postinit(struct sdhci_host *host, struct dwcmshc_priv *dwc_priv)
 {
+	struct cqhci_host *cq_host;
+
+	if (host->mmc->caps2 & MMC_CAP2_CQE) {
+		cq_host = host->mmc->cqe_private;
+		/* Tune CQE Send Status Command Idle Timer for better performance */
+		cq_host->cit = RK35XX_CQHCI_CIT;
+	}
+
 	/*
 	 * Don't support highspeed bus mode with low clk speed as we
 	 * cannot use DLL for this condition.
-- 
2.25.1

