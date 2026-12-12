Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067929;
	b=xf+H00z6cC/k0b0lTB54U9BEhI+PF0Q3oMHPs+BIxpE3yTQW8oGVrmWasDjrt+cazhJS
	 Nj2FZh38f0HV2FYYdAqd4avk2JQn3/2dgIQ27aX9gEy/1deCZrzenVgqYq5awCzwUqCQv
	 9AWeLz/qQ5TLpCYxfDSG6fkbH85qGle5qzdLVcU6KcFgNsfxBrPDU7X8w6lPxcNOeIILU
	 SvGC2df/BCX+u1OsUR5xH+9DxKaJtmuSAnvvmLiLqeIFBypDnQU48NdcbuuZIQMgCb2eH
	 ByWj90VteK8qXrO28w08fdI/NTr4Uq3n5v/AcfPBs/iq72tubfJwLDRE7O35XCNgWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067929;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=muKW0NqtL81JwdXtzbB4wX0tH0zC1xHnD+EA4NOpb34=;
	b=sK9rjtNKa62sw2UIfh5KmPKjspPJp0eqMwr3e1jzqS28J1uvTKwNNQUu9fDF62P8A7I8
	 3TGupyQYU+dM8ZGntktDmgW6O+EFgd7FtBOuYyEp8Jnm/1juNgMpi9Jf4RFAI9uBqPWnt
	 u26n4+KrSpX1j8UqcuI7SihI6C0LGWGwvEpkU76MnfHkUEVQHLmtSpTxpScGXVzKnkGFM
	 ZUrv+1H3uGPs/ITdJIKhUCvyZUnn2mk3dZrDTppimsXSWsaVPRAskrmJCi9JzD6tx55dE
	 qLxUAeU3vEE/7BRa75p4qDNA8Zl2Ev77lS3Iy9yzespkcSfzvICHIQiizzbQaZqtHhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vwd6SoOb;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820BE606A31A;
	Sat, 12 Dec 2026 09:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vwd6SoOb
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9c273;
	Sat, 12 Dec 2026 17:32:04 +0800 (GMT+08:00)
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
Subject: [PATCH] mmc: meson-mx-sdhc: disable the IRQ before disabling the clocks
Date: Sat, 12 Dec 2026 17:32:03 +0800
Message-Id: <20261212093203.2754918-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2699864ec03a1kunm2aff96c41113ae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk9IVh9PSx5PHx9OTRhNSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Vwd6SoObtOE54kGci7QHjldkTIDj5MkWCzj0Pz90w4Oj9aqOfotpwnlpZFStGCQYycptURXhDDi3vD6mlQtwmijBApYf2q756s23oCBWfVIl/DlKiDXXkn6xT7m2MjFDyYFiylVrsfpCGawq9CfZAEj2cZuMatZ6KymrI780SeM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=muKW0NqtL81JwdXtzbB4wX0tH0zC1xHnD+EA4NOpb34=;
	h=date:mime-version:subject:message-id:from;

meson_mx_sdhc_remove() turns the controller clock off and returns before the
interrupt handler can no longer run.  The IRQ is requested with
devm_request_threaded_irq() in meson_mx_sdhc_probe(), so it is released by
devres_release_all() only after .remove() has returned.  Between
clk_disable_unprepare(host->pclk) and that later free_irq() the handler stays
installed, and nothing waits for a handler that is already running on another
CPU.  An interrupt that arrives in this window, or a handler that was already
entered, runs meson_mx_sdhc_irq(), which reads the controller registers ICTL
and ISTA with regmap_read() while the module clock is off.  The comment above
clk_prepare_enable(host->pclk) in probe says that accessing any register
requires the module clock to be enabled, so these are register accesses to a
clock-gated block.

We observed this on 7.4-rc6 in QEMU with a stub platform device that provides
a fake MMIO window, clocks and an IRQ; the driver module was unmodified.  A
kprobe on meson_mx_sdhc_irq shows the handler entering 209-214 ms after
clk_disable_unprepare(host->pclk), with the IRQ action still installed (the
devres IRQ has not been freed yet).  In that run the register read returns all
ones, the handler takes the RXFIFO_FULL/TXFIFO_EMPTY branch, and dereferences
the command pointer at meson_mx_sdhc_irq+0xc7 (cmd->error = -EIO with
cmd == NULL); the report is below.  The all-ones value is how the stub models
the gated bus - the register access that happens after the clock was disabled
is the defect this change prevents.

Stop the interrupt before the clocks are turned off: in
meson_mx_sdhc_remove(), after mmc_remove_host() has returned and before
meson_mx_sdhc_disable_clks() and clk_disable_unprepare(host->pclk),
disable the IRQ returned by platform_get_irq().  The handler stays
registered with devm_request_threaded_irq(), so devres_release_all()
still releases it after remove() returns; disable_irq() keeps
meson_mx_sdhc_irq() from being invoked while the clocks are turned off
and waits for both the hardirq and the threaded handler to finish.  The
disable is deliberately after mmc_remove_host(): that function may
issue commands and wait for their completion, which needs the
interrupt, so the IRQ has to stay enabled while the host is removed.
The clocks are still on during mmc_remove_host(), so the handler can
run safely until then.  No handler is running when the clock is
disabled and no later interrupt can enter it, and no explicit free_irq()
is needed.


Fixes: 8f4ab5abbbb6 ("mmc: meson-mx-sdhc: Use devm_mmc_alloc_host() helper")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y and CONFIG_DEBUG_OBJECTS=y. With the unmodified module
the handler was entered 209-214 ms after the module clock was disabled in 3
of 3 runs. With disable_irq() after mmc_remove_host() and before the clocks
are disabled the handler is never entered; no crash
report appears in 1 of 1 run, although the fake interrupt is still
delivered inside the same teardown window (it is discarded because the IRQ
is disabled). A reproducer is available privately on request.


[   12.189964] BUG: KASAN: null-ptr-deref in meson_mx_sdhc_irq+0xc7/0x1a0 [meson_mx_sdhc]
[   12.189989] Write of size 4 at addr 0000000000000020 by task reproducer/84
[   12.190144]  meson_mx_sdhc_irq+0xc7/0x1a0 [meson_mx_sdhc]
[   12.190238]  __handle_irq_event_percpu+0x110/0x430
[   12.190496] BUG: kernel NULL pointer dereference, address: 0000000000000020
[   12.245725] RIP: 0010:meson_mx_sdhc_irq+0xc7/0x1a0 [meson_mx_sdhc]

 drivers/mmc/host/meson-mx-sdhc-mmc.c |    5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea712..68a0cc924 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -853,9 +853,14 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 static void meson_mx_sdhc_remove(struct platform_device *pdev)
 {
 	struct meson_mx_sdhc_host *host = platform_get_drvdata(pdev);
+	int irq;
 
 	mmc_remove_host(host->mmc);
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
+
 	meson_mx_sdhc_disable_clks(host->mmc);
 
 	clk_disable_unprepare(host->pclk);
-- 
2.34.1
