Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.251.158.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844252;
	b=CYVjYti7Rc26Z024b55Rh2ouWMG8pEw4QIcoamDsuzQ4ZO13kiyX+lbQWoe5ascMMUBs
	 NglUG7Z5TpS/s4JZI0qYhm+Gnpvadh2xu7LFhFbtBmRz4mmu3jkpVh+d8BwXcOCQLTHrd
	 12MG0q3M/sdqgf3H/PZnrrmW3Pjnt5SHd79oyGefTLfFvzl/icCUnfuL3tailC7cIeASj
	 d+P1YdOz0jbVAszE0ysZjOQozqz0KPIVPL6EInzaARcPDqVxliBG0jc0EatKCAM4g2p4r
	 yrqzS2251tLN03BpDua81h8TFXNVG7PzXeQoHnEeNQlD6blcgreN4qRuCqTXitbQLxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844252;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=v8lgP2egZzyjlki/wdL6Pt2Mo03U8E5bMA/YIj5LXaY=;
	b=UHlOeDYI9IiQMua/FNIfAm1ZKda596LokUC7P2yWdwDJcAvVUdVPHNLZ7HXzbDEam57O
	 3o8tQFmbMV6AeAxxHI+fmWgodxPrXkcDKhQevyE4XgntRBAzHXGYebI1jn4ZotlCqgKLC
	 q8JZ5Gh7HSqMfQrUYyhoczEPG8ism28M0YIXRYyxf1mI5voJnkiZcQb4DMB4ASt7o3w29
	 m2yJanOhK2rUGP3RX4FbxuUy/HGJ4TpMhXBENwBAQ+Rv1P2Xby9VSE4vZZQ+JyAnnQeyv
	 snBbm6eJv9tDzxUCt3HzUNiyNqeSckEOCbNfTXx/HJSz3sc2i/ycTXB3ViBCz3uvzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=O2dH+aGP;
	arc=none smtp.remote-ip=47.251.158.211
Received: from mail-m158211.netease.com (mail-m158211.netease.com [47.251.158.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13106606A31A
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 09:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13106606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=O2dH+aGP
Received: from localhost.localdomain (unknown [61.154.14.87])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71ac8376c;
	Mon, 21 Dec 2026 17:10:38 +0800 (GMT+08:00)
From: Shawn Lin <shawn.lin@rock-chips.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
	linux-rockchip@lists.infradead.org,
	Shawn Lin <shawn.lin@rock-chips.com>
Subject: [PATCH v2] mmc: sdhci-of-dwcmshc: Move Rockchip CIT setup to CQHCI core
Date: Mon, 21 Dec 2026 17:10:28 +0800
Message-Id: <20261221091029.3939905-1-shawn.lin@rock-chips.com>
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
X-HM-Tid: 0aa297ddfe4d03a4kunm79d6ebf528be44
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR8YVkpOGU0YQ0pJSh1LGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ0xZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=O2dH+aGP7pAT7vgjqE+/Av8nscDxmfLOlYhid/sPPLC7iEANfefT75ZHexbVcUUGC+QJ0SDsJJa5IB4qfN7jeIAfBRFB5ukVNgcHOFk4ZkHV2H7epXlu6QyAqwNCuya4/7KvBDwjFOHKviAJnJCIueuI5ZVY85AYaf3i3vS5j9A=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=v8lgP2egZzyjlki/wdL6Pt2Mo03U8E5bMA/YIj5LXaY=;
	h=date:mime-version:subject:message-id:from;

The Rockchip CQE implementation programs CQHCI_SSC1.CIT in
->pre_enable(), but that callback is only invoked from cqhci_request()
when !mmc->cqe_on.  It is not called when CQE is enabled during card
initialization, on the first request after resume (after
cqhci_deactivate()), or after SDHCI_RESET_ALL.  The reduced CIT is
therefore only applied after the first cqe_off()/cqe_on() transition.

Use the generic cqhci_host::cit field instead, which the CQHCI core
programs every time CQE is enabled in __cqhci_enable().  Provide the
value in nanoseconds through cqhci_cit_ns in the Rockchip platform data
(10666 ns is 256 timer cycles at 24 MHz), so cqhci_init() converts it
to cit, and drop the SSC1 write from ->pre_enable().

Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
---

Changes in v2:
- Use cqhci_cit_ns directly(Adrian)

 drivers/mmc/host/sdhci-of-dwcmshc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 5ec02b250de5..022dd14a3e98 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -288,6 +288,9 @@
 /* CIT_NS for the JHB100 SoC */
 #define JHB100_CQHCI_CIT_NS		320
 
+/* CIT for Rockchip SoCs: 256 timer cycles at 24 MHz = ~10.66 us */
+#define RK35XX_CQHCI_CIT_NS		10666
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
@@ -2160,6 +2158,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3568_pdata = {
 				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
 		},
 		.cqhci_host_ops = &rk35xx_cqhci_ops,
+		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
 		.init = dwcmshc_rk35xx_init,
 		.postinit = dwcmshc_rk35xx_postinit,
 	},
@@ -2176,6 +2175,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3576_pdata = {
 				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
 		},
 		.cqhci_host_ops = &rk35xx_cqhci_ops,
+		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
 		.init = dwcmshc_rk35xx_init,
 		.postinit = dwcmshc_rk3576_postinit,
 	},
@@ -2192,6 +2192,7 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3588_pdata = {
 				   SDHCI_QUIRK2_CLOCK_DIV_ZERO_BROKEN,
 		},
 		.cqhci_host_ops = &rk35xx_cqhci_ops,
+		.cqhci_cit_ns = RK35XX_CQHCI_CIT_NS,
 		.init = dwcmshc_rk35xx_init,
 		.postinit = dwcmshc_rk35xx_postinit,
 	},
-- 
2.25.1

