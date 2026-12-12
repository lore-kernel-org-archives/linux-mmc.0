Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067935;
	b=WE74Uzd7HrVx+XVM4fU5pyFJC+eztcsZJi6t7FJN3rgMaslVcChuoxv6xUJ+7Ybzai1U
	 YlfOVlHflpkJRUxqH5eLspv5rAV15BNzjkeybaJJGSL23Yp08n517T20/fhdB7ojNC5TT
	 lJtEp4dRdf3+f+HnJzOPF8vBfwm5s71ygW7guGT5ojeduVLRfMOl6jmNkcu0JPhFLs/LY
	 44N9mcfleohyx7a0s+kvZt+romPx6rjIPfIu2T95aw79TCa/xVCWdg/z4PG7rvQHiTS3Y
	 0g7jEwLql1liF/OFUoIzJQEXoIpB22MLQY2HR6blN4WJkC8m1fl0pdjRHzFNTVXu14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067935;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RSIGZ3hPGbCzW/04YpW9+V12luaE3E+Gix1PQMgLRNA=;
	b=zaNb9YF3lRZJlQqbxl3TKml++wudO7CpTjKeklzroBvcHIKtYFNI1EZbu4xuOuI0g1aA
	 CebqtsySxt4Pg7Pz3kKFV405CpOeB9mocSH5+FP2ZQoytfOXSz+/QHNCg8rCgPxq1SW1X
	 F58Elmu9FemW1Z+I6Nf8g60vtDh3jCw8YyT6+lN53OajDt+LY6YkXJCtzj9VGTbZsYJcW
	 nfG3pxrcs9JTIbaNktgmoNgetYWb4fuu8rrjqREe4IGHwqXQJETFojr05BMQ3iXsbMlZ2
	 Zcojx0CpWJEUkVY3V+4b0FIbySFgyyPloZkQv51o3VPmZNl/VfgFMg65FcaRdGQYS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K0ei03cY;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C59606A31D;
	Sat, 12 Dec 2026 09:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K0ei03cY
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9c99b;
	Sat, 12 Dec 2026 17:32:10 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mmc: meson-mx-sdio: disable the IRQ before disabling the clocks
Date: Sat, 12 Dec 2026 17:32:09 +0800
Message-Id: <20261212093209.2754935-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa269987b9803a1kunmc40c27111113ba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkMfVhofHhlNTksZTUMZH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=K0ei03cYWPUHCTo7apWKkJnHbPzevJPBvuAAFaoYSpi9d37VufvORzDc/bBDZ6uHIDNKERAM4XCh/sMIS9V9oBdulV3HQMggFaUu1dsXrsCR1a8oyjw5kCNvOKV2vzckTTqBtxPZCfdQNZ+O2w4ip3XP0i7L2PDfD5f8c5aoCSM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=RSIGZ3hPGbCzW/04YpW9+V12luaE3E+Gix1PQMgLRNA=;
	h=date:mime-version:subject:message-id:from;

meson_mx_mmc_probe() registers the threaded interrupt with
devm_request_threaded_irq() and meson_mx_mmc_remove() only unregisters it
implicitly by devres_release_all() after ->remove() has returned.  Since
commit baa74c214427 ("mmc: meson-mx-sdio: Use devm_mmc_alloc_host()
helper") the mmc host is a devres allocation of the slot device, so
of_platform_device_destroy(slot_dev) in meson_mx_mmc_remove() frees the
host before the IRQ is released.  The following clk_disable_unprepare()
then reads host->cfg_div_clk from freed memory, and the interrupt handler
can still be invoked with the freed host as its dev_id.  A successful
probe followed by unbind therefore triggers a use-after-free every time;
without KASAN the stale read usually does not fault, which is why this
stayed unnoticed.  The failed-probe path has the same ordering problem:
error_disable_div_clk disables cfg_div_clk while the IRQ is still
registered, and of_platform_device_destroy(&slot_pdev->dev) frees the
host before devres_release_all() gets to free the IRQ.

A KASAN report from meson_mx_mmc_remove() is included below.  The same
ordering shows up as a use-after-free in meson_mx_mmc_irq() when probe
fails after the interrupt has been registered.

Stop the interrupt before the host can go away: in the probe error path,
disable the IRQ before clk_disable_unprepare(host->cfg_div_clk); in
remove(), disable the IRQ after mmc_remove_host() and before
clk_disable_unprepare(host->cfg_div_clk) and of_platform_device_destroy().
The IRQ stays registered with devm_request_threaded_irq() and is
released by devres_release_all() after the driver returns; disable_irq()
keeps meson_mx_mmc_irq() from being invoked in the meantime and waits for
a handler that is already running.  The disable in remove() is
deliberately after mmc_remove_host(): that function may issue commands
and wait for their completion, which needs the interrupt, so the IRQ has
to stay enabled while the host is removed; the host is still alive and
the clocks are still on at that point.  In remove(), disable cfg_div_clk
before of_platform_device_destroy() destroys the slot device that owns
the host, so the clk_disable_unprepare() no longer reads freed memory
either.  No explicit free_irq() is needed.


Fixes: baa74c214427 ("mmc: meson-mx-sdio: Use devm_mmc_alloc_host() helper")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
x86_64, 2 vCPUs). Without this patch both the failed-probe path and the
remove path trigger the KASAN reports (3/3 runs each); with disable_irq()
before the clock is disabled in the error path and after mmc_remove_host()
in remove(), neither path triggers any report (1/1 run each), while the
failed-probe window and the interrupt injection inside it are still present
(the handler is not entered because the IRQ is disabled). A reproducer is
available privately on request.


 [   64.148485] BUG: KASAN: slab-use-after-free in meson_mx_mmc_remove+0x70/0x90 [meson_mx_sdio]
 [   64.148494] Read of size 8 at addr ffff88800c28e908 by task sh/2104
 [   64.148516] Call Trace:
 [   64.148519]  <TASK>
 [   64.148569]  meson_mx_mmc_remove+0x70/0x90 [meson_mx_sdio]
 [   64.148574]  device_release_driver_internal+0x21b/0x2e0
 [   64.148583]  unbind_store+0xac/0xb0
 [   64.148696] Allocated by task 36:
 [   64.148715]  devm_mmc_alloc_host+0x55/0x540
 [   64.148722]  meson_mx_mmc_probe+0x17f/0x690 [meson_mx_sdio]
 [   64.148783] Freed by task 2104:
 [   64.148837]  of_platform_device_destroy+0x102/0x120
 [   64.148843]  meson_mx_mmc_remove+0x67/0x90 [meson_mx_sdio]
 [   64.148848]  device_release_driver_internal+0x21b/0x2e0

and from the failed-probe path:

 [   13.264241] BUG: KASAN: slab-use-after-free in do_raw_spin_lock+0x69/0x1a0
 [   13.264263] Read of size 4 at addr ffff88800c35a924 by task repro
 ...
 [   13.264518]  meson_mx_mmc_irq+0x7f/0x380 [meson_mx_sdio]
 ...
 [   13.265285]  of_platform_device_destroy+0x102/0x120
 [   13.265299]  meson_mx_mmc_probe+0x2b8/0x690 [meson_mx_sdio]

 drivers/mmc/host/meson-mx-sdio.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7f..e231348b4 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -722,6 +722,8 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	return 0;
 
 error_disable_div_clk:
+	if (irq > 0)
+		disable_irq(irq);
 	clk_disable_unprepare(host->cfg_div_clk);
 error_unregister_slot_pdev:
 	of_platform_device_destroy(&slot_pdev->dev, NULL);
@@ -732,14 +734,19 @@ static void meson_mx_mmc_remove(struct platform_device *pdev)
 {
 	struct meson_mx_mmc_host *host = platform_get_drvdata(pdev);
 	struct device *slot_dev = mmc_dev(host->mmc);
+	int irq;
 
 	timer_delete_sync(&host->cmd_timeout);
 
 	mmc_remove_host(host->mmc);
 
-	of_platform_device_destroy(slot_dev, NULL);
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
 
 	clk_disable_unprepare(host->cfg_div_clk);
+
+	of_platform_device_destroy(slot_dev, NULL);
 }
 
 static const struct of_device_id meson_mx_mmc_of_match[] = {
-- 
2.43.0
