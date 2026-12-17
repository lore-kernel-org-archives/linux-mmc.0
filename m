Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498210;
	b=kCvy0IDc0ih8r6tbRjnLlB8qW6VhCdbwfYXiRWO64wi//xj/tFzPdEp8zJkAZfBs9z1y
	 vkzmPyU6QKxn4vTTpIUiI8tLK3+ICR7FVqabw8EAw2U0Onsx8BXjAXZWfzeRA67iOO3oT
	 5kte0x5zVYHfXHWI+4xkn0LxZF/up/03833OTZlez1YgGgbf4YVRLAtGCXSh44+0UQwOi
	 4QGzjNEINkXowdtrvWQAmalxWpAiCLpHTRQp3jQfceAXhbTXIIuefPhiqR68SXkug7Mh0
	 NoDG28kFaKOdQDQyl/YZebIxVcBxSWhXWdBzJK5CAZJfs9q/udNuSvp/4ARBYkm/RBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
	b=RaOIQDyFBOmvIm0a2Wf/ZoS5iHHzZM45E5DAtHz71XxCe7v0Wbj6lquca5bt+Onm8lRj
	 GTZ7bmparlluAyaEIsDlOmQG3uEVDHDPquXjywuQo6wls6hu/9VQvikMs3FcDRYwXDoII
	 J2Q+39+jB09iZlw8BAc00tG4+wQrhjRd/t8FWIxHdt/YsPO5H7sZdA1X0jA1XdpNKSpqw
	 iH/3ga/3W7P3PbozWiQeNuRW3oqS0Gc0CplzQBsw6lJ6AFwrB8zbDQ9E3SFBFpMAR0Aki
	 3inEngx2aYawutIhwfgCPcknDl/NTPtxNYiXNOgoDesvChM8SBtUBplgYX4z+61e0UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFpp2kAS;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5E0606A329
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 09:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5E0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFpp2kAS
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso264302f8f.0
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 01:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498207; x=1798103007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=OFpp2kAS/FkJyLUExIVyeWoAw+m/YwWrHrfqt675k4Vrrpfgr4ahOk3ZL9qTw8lJqE
         ZUuNP82WzQ8EWZMtRUBJXeDjvEExzOYH4idARnm0asVL5rl+/ZG6gITjoXlHraj/WhG0
         9JbgsuS6gT+uOA8v5KXZU93jn/NjYO/vOIENVPf29wBUhvPZUX9PKjsyjEr5bL40Ej/m
         xFeHjr6lqTxamXy23zowpgXp4ttgI8jB4lFOVpcixZzMV1e4dvpfrHkfnIDXiU5J4Tj9
         vPhGJKFoBLuaeGwAxJ18e1W1cRIo/onckO+qH329+sISxSC1HlhOy4sqNX2rhRPrw3UO
         Z/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498207; x=1798103007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=ljvSTFGnBLq/Tj9ZPrda7RSOKIhhBaBx8U7lIB2u+syBbf1mNWsO1k5panur1YxFSo
         EWcwvmN08sk2yuGBohYN79456lpCOUMxxnIJlyyw8lDBTe2sU5CsgPw7DalL5AXVNIeN
         pVqiJ8OVA3qiESQ3t1pR5dITkRt/nogfO60IO5r60qJzRs/IklD6JrWb3H8KoCAhd8W2
         JkaIFqzSQMdjg4/dhGN5KVIZP4hh7R5J8KlzpUbvB7nbZ3YvDrkDpLv/jAz6A+xDWDwX
         kPeHYwvA1l2gYNCdGxK90BGljKMoAfWyDVeeN+a7cV8DuhKwmj3pJIwjD+9/nigHUCad
         LlQQ==
X-Forwarded-Encrypted: i=1; AL+hErG/xc99mwzE1szoo5qW/vvl3nyK9eKLfb6OBtgC0zaAzcsupfLZGnm+ggL0hlsUmWWmbTCqr2U7mIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZzPtMhsti/62ZiCY5OfouVyhcPEdicWd/5vRFFHlKkYUZT52W
	4iFA1MWi4dTJ5qwaFjMc58VuVCfZ8CuGsvfydmtP4i/Iz7XlJuVJVt68
X-Gm-Gg: AZFdTZcH8/mOXIPaJCbEcnr3jZ5dH31FVN37FmBcOTk198PqYWHTVOf0Doq0Qh9nkcr
	5q8ao5kUg593iZ8k/tT4JAahVJDHdIYQPhv/ggkt0zV+dpMPt9UOAjBkQ354nD7i64RHdyQ4H0/
	i4XXw6QhdAtldu3vt3h1RIhk+HA2pQZuZW7pBUXBDagmiWP2GWTzcHLGB9rjFilCKSCER2vqvYf
	odk2rao9BGqhfBFZQXXcow7atHX/DKOrz1EvyG/4pNqAny6V4Z+hHnggH6AFnaQ4uoglk4hRXU1
	J8aIIPgx6PocTvgWpGVS6Ls/CIepSTlhm7Vq9o4g9RHGOv4yyfjn6tHE+v+v3i6VTjTVAZNeTE1
	bZHDAreF2UUaYar8GzZVqWmPPHyJcsJfnai41SahaP53//TREcnhp67+3F20pc5KRnfvOK/EuHU
	8XnLQRDhC6KGfFO3LwHIsK5pTkplqHKU57mOKtDIByNltK5W1CJITWHjhw5XBuKIi7PimGnljao
	3AIK7ZcSDe/bVuItMh2KBwZ4IWe0xaJWxNqhifU3ZmnBszsimAFiu0a/IhVv6CrflCNuYDmtU+x
	iKXOWkh6NUjiyFxsS5cR/eYMXo0JaUXfMVsdM5d2ii913lZyu36D48oJfwWAnRE=
X-Received: by 2002:a05:6000:430d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4ec1de58259mr2141705f8f.24.1797498207459;
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm6809304f8f.47.2026.12.17.01.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: bigeasy@linutronix.de,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:03:18 +0800
Message-ID: <20261217090319.409380-1-shanshanzhang711@gmail.com>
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

The primary handler reads ICTL and ISTA through regmap. Since the
driver requests the IRQ with IRQF_ONESHOT, the primary handler still
runs in hard IRQ context on PREEMPT_RT. The MMIO regmap takes a
spinlock_t, which can sleep on PREEMPT_RT.

The IRQ is not shared and the primary handler does not need to mask
the interrupt source. Move the status check and error handling into
the IRQ thread and provide only a threaded handler. Keep IRQF_ONESHOT
so the interrupt line stays masked while the thread runs.

I found this by static analysis and have no runtime trace.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Keep the initialization of cmd at the declaration.
- Put the handler on the first line of devm_request_threaded_irq().
- Fix the IRQ context description and shorten the commit message.

Changes in v3:
- Drop the use_raw_spinlock change from v2.

Changes in v2:
- Merge the two handlers and provide only a threaded handler.

Previous version:
https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..424b8e51ca6c 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -538,7 +538,7 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 {
 	struct meson_mx_sdhc_host *host = data;
 	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,9 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +568,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +823,8 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL, meson_mx_sdhc_irq,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0

