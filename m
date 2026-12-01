Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128308;
	b=eavFGl8R7W2pOWHNahhEPbXSecMcxOkXRnld2qCX/lfp4Cks62Hk2oQhNwxyyQAowUWi
	 N21WyS0C4duGwUMRo2YWkfclgF578aBIW+FFhUKTfw4t0nnymEHCy9RQUTJf2d91EaY+3
	 9H3XQNwSrscUC6z2pZp5/paTmeiZBA/STwEztloZ1uxQStfF/yN1BKIB1Kjikf1mjf5T9
	 x/OZcktozgLa19ohnIxAThLriqCnNlZT6fP0nnGAiyMAUQmRC8igJlqkaRk8/tjXc7lt7
	 gkTBi3USNY+ZwgCirCMxO9JDyaa6aq5I9lTFRiiTRnlSbd/eLC8YTldTvvUc+U3rGew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
	b=sWG1FesSRbzRwiWA5EF5u2v0OR4Qz0EopZX/bZoSN537tS/XVrvJKuxPdHrataeCIWFY
	 IakK0KHusJ+KgYmp1GkSZXD+s5TAzGHkIwlUzZH5PDWRAqmLg6dZX925cu4azaUhzaoq7
	 QJ35lZGCYa2V+bqHGVGbrVSttGDFpzyzRYhwPVuRJ2hv+d1bbgbH/tcGDpHTOh2sM2YzW
	 sMxUB0xX3aNkuiKXRz9U5rO4xHemKZoi898G1JWLiptQXy0cbwCa6VK/XDPjXHw9FVON6
	 QLYEOn6kJfnI0TcoJ0t/TVLC7elnKyVBR6VniDu2B9neUSqopsyASpg3rxZYM6LkROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLrYpAti;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59B2606A31A
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 12:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eLrYpAti
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04b676219so63022795ad.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 04:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128307; x=1796733107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
        b=eLrYpAtibZnB3CzaYTW0K8UaLy5bot3EiRTgt2KOjndnsbX7DeCiH/oxB3WWeNdtf1
         JLWIJNJBtOl7Xvm2QZfTUK+JwlZ4oN8Tv8TVPYrICxUEvQhrVwFoAHSSab2/ulANnDFQ
         RDIsv6PJILVWp8Ml1mzorimchAvUEOxEKjjAdGqFtTSLHLgRsuCP9Bj94IaZsdFe3ihv
         FL6YFlXus12D/Qcvketnq+aCBenBGi2knAFoMF6M19Z3+osucOX3rD7l6FtgrkP0sLJl
         jaEJXYWut6YYrPeNI/Vw2zOq9Fq1W2T54TkdVIRAtq8w9pRVGXy8pZYZxXsxKLavWbiq
         XVEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128307; x=1796733107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gn0mOi1hJ2BBNyUhg6taxG60B0Csz6vzkqF3FGsVl5g=;
        b=LP2dtW/d8EsY6oIt6ZQB+sxbE2v4bOXAM4meNfg3vKF8YS6yCD/NnEaA8gtBfuGgWo
         fk68fBenjO+RzEqyma2+gNvtTQXI4g93PawZwLULMsLRWjD51wN0xsX10aTAHTGMxkD7
         0us9Pe8e4hvMhMC+yN9OnJYrDBOKanlO7NJH9pdpjLRlmqE2JUkSMh7QozYt0+l/p6ED
         Z6GA0TsU4hDPsTOURZ1qyOONMkHGqbEPPOJuHduh5CmboZV+ovDIheonJdbZPs//mXPy
         9AD7/3J3A8seP+3i6lkxG2sXceeKZ8iqpc0KxapR4TsVk/eGEZ2beFU7pPtqBnPeE98x
         sUYA==
X-Forwarded-Encrypted: i=1; AL+hErGV1nsCwbaWgxWEdhz5Yg9WEL6bdTOOaW6bRlS/yyDCHyzLJdyCa0BB51uKQmBceFD+l2lTt0GbzIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M9H6rtnm65Aji/6WjPC7RKjnbhokrp8MQLDGeDisssFhZTT0r
	eK45apfsto+2pbJsLknwf+po71D5Flr2JT8mZmcjnlFMYlTVjTkp/iRs
X-Gm-Gg: AZFdTZf0BtodDEGtEt4OituIQj38l6PZWaD++arbyTIGRYXx54egcK0NyedUGCLzuS9
	ueT7VoaBsG8d6SAv2k1GJujr58UZsLq3dMFqXfOcKiSxNIbI9a32Pk/oQaY6kHai3lsz3HiDiZ9
	LMGak16s8WX3WtXPERXbowkqsQKhD7h6jUfycw22y6GbFUiL7eyxbt79XZhnwXO0R1ieVKIipAT
	E8UrwNOK6vzIVyQCYMCu+Fk+ZEeMjJFaGMN8b3BTAYGw48ouhHR6kf1I27YEVdjbi1e0wQ1Y2p3
	qfq+wscVgpU9SAS0UAuhGHAVgBavSsRh1x9gJzKGihaDaMeygF4psUCVRvVjiEjWaE5/wndUbqx
	eJKq+YyFHmjxJA+jdvn/lcJO+p4SUltX8C5qDHngzW+g7AFNRViaZEVC5TSoKMkCMYQwp06lEls
	R2EeWo+CRTdlFCHDGW2JlRDbrIZ7sEJsIfS0rGDF6wonXnoDtn7521XHZQpGDB20syiatchjS4o
	2+hOHgmEreKNcgtBJ/EGmnkWy8pVb7iG9md6wsRcH/cO/2+f6yMkqut4VaP0REBcnZU1U4gf0K5
	SsZ8aJwVRacNjBCTDMejhEqSBU6gKyk51ahTNIbqPPJUr75hg6w=
X-Received: by 2002:a17:902:e80b:b0:2eb:1dd7:3aa4 with SMTP id d9443c01a7336-2f03f181759mr406064065ad.34.1796128306828;
        Tue, 01 Dec 2026 04:31:46 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:46 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] mmc: meson-mx-sdhc: bounce multi-segment DMA requests
Date: Tue,  1 Dec 2026 20:31:30 +0800
Message-ID: <20261201123130.814-3-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
References: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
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

The Meson MX SDHC controller takes one DMA address per transfer. With
the default single-segment limit, a sequential read on a Xunlei OneCloud
(Meson8b) typically reaches the device as a series of 4 KiB requests.

Allow up to 64 scatterlist entries when a contiguous 128 KiB buffer is
available. Copy fragmented writes into that buffer before DMA and copy
fragmented reads out after a successful transfer. Keep direct DMA for
single entries, including when the optional allocation fails. Bound the
block count so block-mode SDIO requests also fit the transfer limit.

In the previously reported OneCloud comparison, 1 MiB sequential reads
averaged 13.11 MiB/s with the original driver, 13.05 MiB/s with DMA
merging enabled and 69.43 MiB/s with the 128 KiB bounce buffer. The
platform reports a DMA merge boundary of zero, so MMC_CAP2_MERGE_CAPABLE
alone leaves the queue limited to a single segment.

Link: https://lore.kernel.org/r/CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com
Signed-off-by: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
---

Notes (meson-v2):
    Changes since the RFC:
    - Use the scatterlist entry count to select the DMA path.
    - Use a managed page allocation for the buffer and keep the existing
      single-segment limit if allocation fails.
    - Keep the buffer at the tested 128 KiB request size. The merge-only
      comparison is linked above.
    
    RFC: https://lore.kernel.org/r/20261031200925.3364-1-yuanzhenpeng210@gmail.com
    Codex assisted with the implementation and changelog for this revision.

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 86 +++++++++++++++++++++-------
 1 file changed, 65 insertions(+), 21 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index 1f8f8f0fbdb6..c32564d20659 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -8,6 +8,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/gfp.h>
 #include <linux/interrupt.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
@@ -16,6 +17,7 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/scatterlist.h>
 #include <linux/types.h>
 
 #include <linux/mmc/host.h>
@@ -27,6 +29,7 @@
 
 #define MESON_SDHC_NUM_BULK_CLKS				4
 #define MESON_SDHC_MAX_BLK_SIZE					512
+#define MESON_SDHC_MAX_SEGS					64
 #define MESON_SDHC_NUM_TUNING_TRIES				10
 
 #define MESON_SDHC_WAIT_CMD_READY_SLEEP_US			1
@@ -48,6 +51,9 @@ struct meson_mx_sdhc_host {
 	struct mmc_command		*cmd;
 	int				error;
 
+	void				*bounce_buf;
+	dma_addr_t			dma_addr;
+
 	struct regmap			*regmap;
 
 	struct clk			*pclk;
@@ -223,8 +229,7 @@ static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
 			   FIELD_PREP(MESON_SDHC_CTRL_PACK_LEN, pack_len));
 
 	if (cmd->data)
-		regmap_write(host->regmap, MESON_SDHC_ADDR,
-			     sg_dma_address(cmd->data->sg));
+		regmap_write(host->regmap, MESON_SDHC_ADDR, host->dma_addr);
 
 	if (cmd->data)
 		host->platform->set_pdma(mmc);
@@ -361,24 +366,59 @@ static void meson_mx_sdhc_set_ios(struct mmc_host *mmc, struct mmc_ios *ios)
 	}
 }
 
-static int meson_mx_sdhc_map_dma(struct mmc_host *mmc, struct mmc_request *mrq)
+static int meson_mx_sdhc_map_dma(struct meson_mx_sdhc_host *host,
+				 struct mmc_data *data)
 {
-	struct mmc_data *data = mrq->data;
-	unsigned int dma_len;
-
-	if (!data)
+	enum dma_data_direction dir = mmc_get_dma_dir(data);
+	size_t len = data->blksz * data->blocks;
+	struct device *dev = mmc_dev(host->mmc);
+
+	if (data->sg_len == 1) {
+		if (!dma_map_sg(dev, data->sg, 1, dir))
+			return -ENOMEM;
+		host->dma_addr = sg_dma_address(data->sg);
 		return 0;
+	}
+
+	if (!host->bounce_buf || len > host->mmc->max_req_size)
+		return -EINVAL;
+
+	if (dir == DMA_TO_DEVICE &&
+	    sg_copy_to_buffer(data->sg, data->sg_len, host->bounce_buf, len) != len)
+		return -EIO;
 
-	dma_len = dma_map_sg(mmc_dev(mmc), data->sg, data->sg_len,
-			     mmc_get_dma_dir(data));
-	if (!dma_len) {
-		dev_err(mmc_dev(mmc), "dma_map_sg failed\n");
+	host->dma_addr = dma_map_single(dev, host->bounce_buf, len, dir);
+	if (dma_mapping_error(dev, host->dma_addr))
 		return -ENOMEM;
-	}
 
 	return 0;
 }
 
+static void meson_mx_sdhc_finish_dma(struct meson_mx_sdhc_host *host,
+				     struct mmc_command *cmd)
+{
+	struct mmc_data *data = cmd->data;
+	enum dma_data_direction dir = mmc_get_dma_dir(data);
+	struct device *dev = mmc_dev(host->mmc);
+	size_t len = data->blksz * data->blocks;
+
+	if (data->sg_len == 1)
+		dma_unmap_sg(dev, data->sg, 1, dir);
+	else
+		dma_unmap_single(dev, host->dma_addr, len, dir);
+
+	if (cmd->error || data->error)
+		return;
+
+	if (data->sg_len > 1 && dir == DMA_FROM_DEVICE &&
+	    sg_copy_from_buffer(data->sg, data->sg_len, host->bounce_buf, len) != len) {
+		data->error = -EIO;
+		return;
+	}
+
+	data->bytes_xfered = len;
+}
+
 static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 {
 	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
@@ -392,8 +432,8 @@ static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 
 	if (!ret)
 		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
-	if (!ret)
-		ret = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (!ret && mrq->data)
+		ret = meson_mx_sdhc_map_dma(host, mrq->data);
 	if (ret) {
 		cmd->error = ret;
 		mmc_request_done(mmc, mrq);
@@ -633,12 +673,8 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 done:
 	if (ret && !cmd->error)
 		cmd->error = ret;
-	if (data) {
-		dma_unmap_sg(mmc_dev(host->mmc), data->sg, data->sg_len,
-			     mmc_get_dma_dir(data));
-		if (!cmd->error && !data->error)
-			data->bytes_xfered = data->blksz * data->blocks;
-	}
+	if (data)
+		meson_mx_sdhc_finish_dma(host, cmd);
 
 	meson_mx_sdhc_request_done(host);
 
@@ -828,8 +864,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 
 	mmc->max_req_size = SZ_128K;
 	mmc->max_seg_size = mmc->max_req_size;
-	mmc->max_blk_count = FIELD_GET(MESON_SDHC_SEND_TOTAL_PACK, ~0);
 	mmc->max_blk_size = MESON_SDHC_MAX_BLK_SIZE;
+	/* SDIO uses max_blk_count to split block-mode CMD53 transfers. */
+	mmc->max_blk_count = mmc->max_req_size / mmc->max_blk_size;
 	mmc->max_busy_timeout = 30 * MSEC_PER_SEC;
 	mmc->f_min = clk_round_rate(host->sd_clk, 1);
 	mmc->f_max = clk_round_rate(host->sd_clk, ULONG_MAX);
@@ -838,6 +875,13 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 	mmc->caps |= MMC_CAP_WAIT_WHILE_BUSY | MMC_CAP_HW_RESET;
 	mmc->ops = &meson_mx_sdhc_ops;
 
+	host->bounce_buf = (void *)devm_get_free_pages(dev, GFP_KERNEL | __GFP_NOWARN,
+						      get_order(mmc->max_req_size));
+	if (host->bounce_buf)
+		mmc->max_segs = MESON_SDHC_MAX_SEGS;
+	else
+		dev_warn(dev, "no DMA bounce buffer, using single-segment requests\n");
+
 	ret = mmc_of_parse(mmc);
 	if (ret)
 		goto err_disable_pclk;
-- 
2.54.0.windows.1

