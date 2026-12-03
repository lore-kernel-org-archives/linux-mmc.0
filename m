Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299042;
	b=fbSeOKUyX4vdJ5R55WBvwjC91ouoqieUFNvVfHeRqtap/gUJBZ+NmsXoZBcyZaO5OzIi
	 MvUdJzqMtZUS7eWEvzrzJI5vRtw7gPgq89kTGLnASk2awpELaDDoD4/mtelp24t2ooKl2
	 G1fRpim3kDk5SvtvN49258zNOXfSsHbwDLMFCREpvU26IL1B8b9IHphZAU9bMeuBI4shs
	 IF5PqrJwTrewy/vrWHcxGLOEdY4WUq/lyVwZ0WIpvoQ+KMiaoZV8+UtiE4ZKaiAkhLZeD
	 U1qtr39IuxEGfeF8E4pBAMVeWaxLeUZ4ctp6x61FQQOkRxdYYEbLusALDU0sy++y4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299042;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=jsEwM+E2B/zWKjlD3FajHh4ugyo8AIBeui1gKe8a0OQ=;
	b=rDjvynhEmmWfQl/6d721WDm7VKJX8VDWDwUuMdIJD3qhd/qgCzmGq080u5v/LLVPdujy
	 1Wj3QpuoApRTlCZSTa1NEx7Z9d5ErqgrkIR0Cp8p9VqFcahbrsHNuWR9yjbVU3iQdH8aA
	 9ti+Vbnx61CdZr055qOtampEwqlsXmMNnROjZlPnB5ljN1izjpxiPgNmz/xC5Zy8BGjCI
	 0cdAgBI7T03q3J5V9SuBcXLSJjFD4ud2Bfk7L6eXoq3QKb9KX+CTa+y8Ezu9g/HmLTJdt
	 F+6Yfqzt1Mw3UfNLUei+EDmvl62OetixiGhFMG9Pq1nxNFgXvsc+wq5MHT85j84e6Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GBSK1TvG;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A5B606A32C
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 11:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A5B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GBSK1TvG
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe4159;
	Thu, 3 Dec 2026 19:57:16 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ulfh@kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com
Cc: jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	zhoubinbin@loongson.cn,
	carlo@endlessm.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH] mmc: meson-mx-sdio: Fix potential host use-after-free during teardown
Date: Thu,  3 Dec 2026 19:57:15 +0800
Message-ID: <20261203115715.2319149-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa23bc415c803a1kunmdf26fb5b5cf739
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk8eVhpLQx9JTU5KSUxNQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GBSK1TvGjFbvdGfe9CWfdbZ5STgzQG3mModOXiYJevfkPadA8UkE/KxUw5I+Ol2CBXclFS2e4Ytr/S5Dn+Y//1ggYTensuA0cbAA0Tq0b3kJXrIWjNtgtymlb3yIMZecLx52HPcqQsLW5Eal1WVCFOI/Fvkmgd7I19NH+ZR8azY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=jsEwM+E2B/zWKjlD3FajHh4ugyo8AIBeui1gKe8a0OQ=;
	h=date:mime-version:subject:message-id:from;

The MMC host is managed by the slot device, but its IRQ is managed by
the controller. Destroying the slot can therefore free the host while
the IRQ still uses it. Removal also reads host->cfg_div_clk afterwards.

Release the IRQ before destroying the slot on removal and probe failure.
Stop requests before draining the timer, and disable the divider clock
while the host is still alive.

Fixes: baa74c214427 ("mmc: meson-mx-sdio: Use devm_mmc_alloc_host() helper")
Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mmc/host/meson-mx-sdio.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..6969fb93d792 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -679,6 +679,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		goto error_unregister_slot_pdev;
 	}
 
+	host->irq = irq;
 	ret = devm_request_threaded_irq(host->controller_dev, irq,
 					meson_mx_mmc_irq,
 					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
@@ -690,20 +691,20 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	if (IS_ERR(core_clk)) {
 		ret = dev_err_probe(host->controller_dev, PTR_ERR(core_clk),
 				    "Failed to get and enable 'core' clock\n");
-		goto error_unregister_slot_pdev;
+		goto error_free_irq;
 	}
 
 	host->cfg_div_clk = meson_mx_mmc_register_clk(&pdev->dev, base);
 	if (IS_ERR(host->cfg_div_clk)) {
 		ret = PTR_ERR(host->cfg_div_clk);
-		goto error_unregister_slot_pdev;
+		goto error_free_irq;
 	}
 
 	ret = clk_prepare_enable(host->cfg_div_clk);
 	if (ret) {
 		dev_err_probe(host->controller_dev, ret,
 			      "Failed to enable MMC (cfg div) clock\n");
-		goto error_unregister_slot_pdev;
+		goto error_free_irq;
 	}
 
 	conf = 0;
@@ -722,7 +723,12 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	return 0;
 
 error_disable_div_clk:
+	devm_free_irq(host->controller_dev, irq, host);
+	timer_shutdown_sync(&host->cmd_timeout);
 	clk_disable_unprepare(host->cfg_div_clk);
+	goto error_unregister_slot_pdev;
+error_free_irq:
+	devm_free_irq(host->controller_dev, irq, host);
 error_unregister_slot_pdev:
 	of_platform_device_destroy(&slot_pdev->dev, NULL);
 	return ret;
@@ -733,13 +739,12 @@ static void meson_mx_mmc_remove(struct platform_device *pdev)
 	struct meson_mx_mmc_host *host = platform_get_drvdata(pdev);
 	struct device *slot_dev = mmc_dev(host->mmc);
 
-	timer_delete_sync(&host->cmd_timeout);
-
 	mmc_remove_host(host->mmc);
+	devm_free_irq(host->controller_dev, host->irq, host);
+	timer_shutdown_sync(&host->cmd_timeout);
+	clk_disable_unprepare(host->cfg_div_clk);
 
 	of_platform_device_destroy(slot_dev, NULL);
-
-	clk_disable_unprepare(host->cfg_div_clk);
 }
 
 static const struct of_device_id meson_mx_mmc_of_match[] = {

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

