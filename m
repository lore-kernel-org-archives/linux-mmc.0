Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374441;
	b=QtzOrQpvacxm9c0Sbl2BngKm9970OpIVcKABIMhLocUSK/sOImb3+O3qd7g6wJPJ2ey0
	 Y3yw58NdA59OU15UGh5dI4PmVN1KkYxQe1cwkUrURL3NwuO/d8sfKrmah+AXMKbE//fic
	 JKSgZdhOhICD13LQr7JH3QcGaY81u67lDH+s81MvrXQCBpevfWB9vToQhFBwIiVd5syxE
	 RqFANHeKuO/O7eG8NFvmTu2BKLs53SOfMkDM/sDMoCzdGOle5usdFJDO5QwApxdoqumH2
	 v6yOWIz+08Ub/nqy+j/C/8e9hDP45io0feXjChOV4RAeyEHUHfZLRzpJAxyqXvPpMXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374441;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NhjFujnAAeyOEis4+hCiVUDQ66AkhQYrbCpv8jPhvJw=;
	b=ke52THUmwD6zcYkjamAVOd/weYKdcBMkul6keRLnxwExmWekPR1Ziu/UcN3BE1aqeXkv
	 Sc6CWbkap7icYFP/yJSzA9BgcmsDP1VXg9JxHhMhNZjWbtbNg2bc46xMNyShBWA77FObc
	 XSES7Wf5eiBdgInaVWLiMjWaXabQQpEsiGHCIi9vPm0N7mAS+SRPIL0yNnixRR6Lb6ZNl
	 rzPuzn/sQV2qrE8AjyaX36uG435WixcunvYuXxqORu9Y/6puIVyg295nqMpsKW4TBOf9R
	 dRnoJ+sJqLY+slyUqFxNdriy6Uo3B5wV9asfuIHFmGe5OFaiMYGeYWd7OClwrz3+rLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62B8606A33E
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C62B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so930628f8f.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374439; x=1797979239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NhjFujnAAeyOEis4+hCiVUDQ66AkhQYrbCpv8jPhvJw=;
        b=0zCtCjY5qz+AV8dZ1YMGKDUn7/INh5EDDpLp6JUu+aaYgVTU0Cb+haHPiSZ5CxgnRW
         7iheiStIXjam6xKBwob2xXMUMMaqGXebmesKJKUm/ZqiJYEfFsYXSJ3+ZcKQgubvdK3T
         1TAlbzGDuYb72BTDEmIIQkcAtcKD0pssIqh1mPsEjZUlHGcRDPcHmyBYJTaLRTivjeMk
         5n7Q7hflj61lyrnCe8NTmjdCiX2mZhbtzVXKbaG7aUUThuUcsmY5dq2/SBnqITDL56Kh
         FjyloN06SCWBi3E69jIPPLQDpDHxWdWly8l2qXywsbqK9m13jkxeG1uhkgV02qy+Q4Zp
         Xd9A==
X-Forwarded-Encrypted: i=1; AL+hErGLOVqTbFSQD9sMH+leYpj1VcYwDyvf5RY3mznMRs5nUenna2Cadp7vryTrSJ34nsPt/avAyyLB/WI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkm+hkzvohQvz3zs0Mp8kbdjS6pV8K3fkLizZWqo4cBMcySzd7
	gvyY5enondC6iNCetXoWp8udhpo3SAP9f5v21q/TMV1E3hMJtPhSTi41
X-Gm-Gg: AZFdTZeLSHU/0vNY3fsnsmgM811VlNsJ7bJI4y+HXhmcxIJEYa76K6iaM4cjZ0HbrJ4
	C/Wl/H2NW07Vsz/SRcpWTcWfmDVVtLWO29fOQGk4rbofSMtYQimZ0vaGc+n0c61y56b1QCs4F7Z
	k4DJn3umFs9julZ+sIB6OToDgWIFP+Vn6Z1S/99dJ+i9/uDwCzrhT3Og/zp6wMhSFjRcJp1ag6p
	hskdsYAVjSQym36ScJQbvM+RvTxXJ2FbQLWn21maMtH5JIkn1fhkTWZ+dUIxvYys0qQzVHwhIBs
	mAJK4FKLAY1LlqrrwUUAn9HBnmT8qrCuu7dCA23FMgwj+7GFx+cykgEMv4K6m7VVjX8m/vKt6xa
	ayZGeRVLTeD6DphaIhis6Dn2IOhLn23mpzJCa1j9CVJfnqgFmXYIsMm4ab1YGaWEge3v6kKlsMc
	0dpEY/ngIUuNAeRjfl/d+q5U/wpuUuYBvVnDn/OvJIjNbED56vBVSrDkF401ZHdK1DQD8+Fgshc
	U/XU9Q/rL9/cjm6tPD7Q3QhS0yt5/Z6LBhcEmVtXUy067i8txf9z0Vz3bpQn4EGWpfdV4pObPbx
	NQHDyjE7pIIMUEEOO/yRChJrPBBPM/EYbe1IfXhims0S7z5VSAAnhTjhI6wYIZpacXmTeX8rxP8
	1sMURBpdkMIuGheInXw7/sHD6
X-Received: by 2002:a05:6000:25c2:b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4ea7f94d1f2mr501176f8f.23.1797374439145;
        Tue, 15 Dec 2026 14:40:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:38 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 2/5] mmc: meson-gx: support HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:28 +0000
Message-ID: <20261215224031.292008-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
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

The driver turns HS400 off on every Amlogic SoC, so eMMC cards stay
at HS200. The T7 vendor tree shows how to set up the data strobe.
Enable HS400 on the T7 and tune the strobe shift, which depends on the
board.

On the Khadas VIM4 reads go from 146 MB/s to 172 MB/s.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 110 ++++++++++++++++++++++++++++++--
 1 file changed, 104 insertions(+), 6 deletions(-)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index d2b9b5df9596..9c5ace847586 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -48,6 +48,8 @@
 #define   CLK_V3_ALWAYS_ON BIT(28)
 #define   CLK_V3_IRQ_SDIO_SLEEP BIT(29)
 
+#define   CLK_HS400_TX_DELAY 16
+
 #define   CLK_TX_DELAY_MASK(h)		(h->data->tx_delay_mask)
 #define   CLK_RX_DELAY_MASK(h)		(h->data->rx_delay_mask)
 #define   CLK_ALWAYS_ON(h)		(h->data->always_on)
@@ -64,6 +66,9 @@
 #define SD_EMMC_V3_ADJUST 0xc
 
 #define SD_EMMC_CALOUT 0x10
+#define SD_EMMC_INTF3 0x38
+#define   INTF3_DS_SHT_M_MASK GENMASK(17, 12)
+#define   INTF3_SD_INTF3 BIT(22)
 #define SD_EMMC_START 0x40
 #define   START_DESC_INIT BIT(0)
 #define   START_DESC_BUSY BIT(1)
@@ -103,6 +108,7 @@
 #define   IRQ_END_OF_CHAIN BIT(13)
 #define   IRQ_RESP_STATUS BIT(14)
 #define   IRQ_SDIO BIT(15)
+#define   IRQ_EN_CMD_SETUP BIT(17)
 #define   IRQ_EN_MASK \
 	(IRQ_CRC_ERR | IRQ_TIMEOUTS | IRQ_END_OF_CHAIN)
 
@@ -141,6 +147,7 @@ struct meson_mmc_data {
 	unsigned int adjust;
 	unsigned int irq_sdio_sleep;
 	bool has_pipeline_clk;
+	bool has_hs400;
 };
 
 struct sd_emmc_desc {
@@ -161,6 +168,7 @@ struct meson_host {
 	struct clk *mmc_clk;
 	unsigned long req_rate;
 	bool ddr;
+	bool hs400;
 
 	bool dram_access_quirk;
 
@@ -575,6 +583,89 @@ static int meson_mmc_resampling_tuning(struct mmc_host *mmc, u32 opcode)
 	return -EIO;
 }
 
+static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
+{
+	u32 val;
+
+	val = readl(host->regs + host->data->adjust);
+	if (enable)
+		val |= ADJUST_DS_EN;
+	else
+		val &= ~ADJUST_DS_EN;
+	writel(val, host->regs + host->data->adjust);
+
+	val = readl(host->regs + SD_EMMC_IRQ_EN);
+	if (enable)
+		val |= IRQ_EN_CMD_SETUP;
+	else
+		val &= ~IRQ_EN_CMD_SETUP;
+	writel(val, host->regs + SD_EMMC_IRQ_EN);
+
+	val = readl(host->regs + SD_EMMC_INTF3);
+	if (enable)
+		val |= INTF3_SD_INTF3;
+	else
+		val &= ~INTF3_SD_INTF3;
+	writel(val, host->regs + SD_EMMC_INTF3);
+
+	val = readl(host->regs + SD_EMMC_CLOCK);
+	val &= ~(CLK_CORE_PHASE_MASK | CLK_TX_DELAY_MASK(host));
+	if (enable) {
+		val |= FIELD_PREP(CLK_CORE_PHASE_MASK, CLK_PHASE_0);
+		val |= CLK_HS400_TX_DELAY << __ffs(CLK_TX_DELAY_MASK(host));
+	} else {
+		val |= FIELD_PREP(CLK_CORE_PHASE_MASK, CLK_PHASE_180);
+	}
+	writel(val, host->regs + SD_EMMC_CLOCK);
+
+	host->hs400 = enable;
+}
+
+static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
+					  struct mmc_card *card)
+{
+	struct meson_host *host = mmc_priv(mmc);
+	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
+	u8 *ext_csd;
+	u32 val;
+
+	for (i = 0; i <= FIELD_MAX(INTF3_DS_SHT_M_MASK); i++) {
+		val = readl(host->regs + SD_EMMC_INTF3);
+		val &= ~INTF3_DS_SHT_M_MASK;
+		val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, i);
+		writel(val, host->regs + SD_EMMC_INTF3);
+
+		if (mmc_get_ext_csd(card, &ext_csd)) {
+			len = 0;
+			continue;
+		}
+		kfree(ext_csd);
+
+		if (!len)
+			start = i;
+		len++;
+		if (len > best_len) {
+			best_len = len;
+			best_start = start;
+		}
+	}
+
+	if (!best_len) {
+		dev_err(host->dev, "HS400: no data strobe shift gives good reads\n");
+		return -EIO;
+	}
+
+	val = readl(host->regs + SD_EMMC_INTF3);
+	val &= ~INTF3_DS_SHT_M_MASK;
+	val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, best_start + best_len / 2);
+	writel(val, host->regs + SD_EMMC_INTF3);
+
+	dev_dbg(host->dev, "HS400 data strobe shift %u, window %u to %u\n",
+		best_start + best_len / 2, best_start, best_start + best_len - 1);
+
+	return 0;
+}
+
 static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
@@ -583,6 +674,7 @@ static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 	switch (ios->timing) {
 	case MMC_TIMING_MMC_DDR52:
 	case MMC_TIMING_UHS_DDR50:
+	case MMC_TIMING_MMC_HS400:
 		ddr = true;
 		break;
 
@@ -597,6 +689,14 @@ static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 static void meson_mmc_check_resampling(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
+	bool hs400 = ios->timing == MMC_TIMING_MMC_HS400;
+
+	if (hs400 != host->hs400) {
+		if (hs400)
+			meson_mmc_reset_resampling(host);
+		meson_mmc_set_hs400(host, hs400);
+	}
+
 	switch (ios->timing) {
 	case MMC_TIMING_LEGACY:
 	case MMC_TIMING_MMC_HS:
@@ -1145,6 +1245,7 @@ static const struct mmc_host_ops meson_mmc_ops = {
 	.pre_req	= meson_mmc_pre_req,
 	.post_req	= meson_mmc_post_req,
 	.execute_tuning = meson_mmc_resampling_tuning,
+	.execute_hs400_tuning = meson_mmc_execute_hs400_tuning,
 	.card_busy	= meson_mmc_card_busy,
 	.start_signal_voltage_switch = meson_mmc_voltage_switch,
 	.enable_sdio_irq = meson_mmc_enable_sdio_irq,
@@ -1274,12 +1375,8 @@ static int meson_mmc_probe(struct platform_device *pdev)
 	mmc->max_req_size = mmc->max_blk_count * mmc->max_blk_size;
 	mmc->max_seg_size = mmc->max_req_size;
 
-	/*
-	 * At the moment, we don't know how to reliably enable HS400.
-	 * From the different datasheets, it is not even clear if this mode
-	 * is officially supported by any of the SoCs
-	 */
-	mmc->caps2 &= ~MMC_CAP2_HS400;
+	if (!host->data->has_hs400)
+		mmc->caps2 &= ~MMC_CAP2_HS400;
 
 	if (host->dram_access_quirk) {
 		/*
@@ -1362,6 +1459,7 @@ static const struct meson_mmc_data meson_t7_data = {
 	.adjust		= SD_EMMC_V3_ADJUST,
 	.irq_sdio_sleep	= CLK_V3_IRQ_SDIO_SLEEP,
 	.has_pipeline_clk = true,
+	.has_hs400	= true,
 };
 
 static const struct of_device_id meson_mmc_of_match[] = {
-- 
2.56.1

