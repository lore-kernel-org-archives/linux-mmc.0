Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087098;
	b=uyBFHHH5sKoTQJeYDYiWZoCllLbk0bvMta5DFUNw921XTf7bfNVa1R0BOQnXbauh2j65
	 LZilpriM/WallLPOpKE1ibP/SZGCb9+4ELL+qFu3Hj21waFv903njY4gpzD8SxnjsHN4g
	 nVOSWQEknrY6gaTFK1UGGp6ARa06yuJZNlCTtWMgnjXZTOXBMN+CcLobKPc0B2JPZfIZH
	 oe63yMzJMiLwxgo8NYH99Fl9RjzB4M2zvCMk0cYCvUzpl/RBmaXInQo+zzVN1TJgCttlt
	 uh7Cu8s0jPhEh2JWGi4lMDJc10lnjKto5bxQY/6eMPJbyeNyxRQIeY6stF6/viobZiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087098;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iKynoMzWNto1j1jl2nKetuMjx+/sfJmTR/v0C6qAwyE=;
	b=vvd2cav3K4tkTdbUiIhn7fMm1fvOiCodBVyTR46tMxPtTEkz/AU1v94hZb3+RIfvtDxe
	 qcpheIUHCvWBvC14WdsPXRwIFnUSkhlpDRHC2wvbWDgIxq0MGGNm4iAlnSkhjNft6SzaE
	 mxeFyseGLvJq7FzVmYsSJXo2RyioY+6B9D8uOKPGH1ML2eXWcutAt/2CCTg7Ro4rxOjUn
	 LYborYzFOqIoxkHCEKJVRXZxmfOjyFp0PguHlmBjz1hptEc/YHxgiwIETB2TNwGfYuu+x
	 eA7Fkj4Fk07siTkNY8+529p5j0YewrAmRxJ0V0Oud54JCWPbE4WaJ5ZrV4RXz/VDchw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqf8MDXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401B0606A689;
	Thu, 24 Dec 2026 04:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqf8MDXS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798087097;
	b=UjNJSDDUQaV5wWrDnOlubrKXMv1W3foEd9OLUYgQTIAW7hx2E9/sduKHWQZEyuaK8i6G
	 9aR32Dn8G2RRN5guBp6M5Mp76dUBB3uDx2+/ZvZeexlaPdu+oc/cIPwwNLi3C6YZSwWwZ
	 0xBFIl1WSDPjtYt0oUR0DtsCJXbRG7FpPJlLLwtxOznmiJofhVNxarcCcrNZwv08Z1ohY
	 H6T00waw2jBkt1PcmfmXXl/wV0oBzXkL99Gqw8hswxfZqBMvjxw3GXUWO0WeSGjw0PTFF
	 SFEzI9yzqW8YJtcpMWbOL4kVc2wwDpp/U0GW1OvhC3ruQqPjR4hpe3LrGGQezHw0dzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798087097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iKynoMzWNto1j1jl2nKetuMjx+/sfJmTR/v0C6qAwyE=;
	b=W0oCxj2Hms/hdyqN7aK2K0MGEs5kWAUNMVGMFIQBuQ2afNcQMiLDuffNIHVpJ5DruXhw
	 EpcPXOQs7vE5C7qGVSEIR8eEoZk5VspWsvksyOkoaYobhPXcuf5tmSKaTOz28MEklwO6i
	 NWeUC3lYOtm/ZPSG/Vh5cIyZ8J4F6pNx+rH34ZaOchg0CcXkTv0W10SF+zKfDZiRVKHmJ
	 bb1OaMKAOyly14QF1GMv5ht7fqOPePvqdXbcHxFvxGG7F5eZeO3z33hwEJ3hXUmCGTMlW
	 weDZO7kVlcEMztuk598K3dUXlcfFYaTfkIrbNzXCdYuAY7GbwrUIA6fOA74ASPinUbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D3BD1F000DC;
	Thu, 24 Dec 2026 04:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087097;
	bh=iKynoMzWNto1j1jl2nKetuMjx+/sfJmTR/v0C6qAwyE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jqf8MDXS2WeQ5wAUY/xkIkw0Fmm/ODQ7/p963Cwxhtf3v9hfq26s7ApdE6CJsGBFB
	 Pffat0YEyZKcplM6dXOOihao6qU8aD2KRdtrmSEN/67RevU1/8vwgi8WKCaPlmRWTr
	 n+V84BFHYHck4JgYPX8OkqA5/ZmHWhoXhTKwzUqrjpavjQlHPMs1K231KGBj5uJmwU
	 jvYxGsbtPi84CcS9AMhr4CcNJr4bMsnVBHQ1Mh05eHJ3LvBKRdiG2IdPJb5bDTHaCT
	 6HLk3SzaRTWfG7cpaNyOfFsdTxZMiKYPV1fsIe8nkETChit/YeHLdWwrr/oSeYTHbv
	 T5lPy8+QdOatg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9326557350;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Thu, 24 Dec 2026 04:38:03 +0000
Subject: [PATCH v5 3/4] mmc: cqe: Propagate error from
 cqe_recovery_finish()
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
Message-Id: <20261224-cqe-recovery-fix-v5-3-ff13d46fb4b3@chromium.org>
References: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
In-Reply-To: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798087094; l=6004;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=aJTrsUi1v8LzVmMuKVU12pyKLfX95C3lmJBI/T7zrug=;
 b=KtY1CoPOQUj8KfUgBR2Z2p18UhFtJkJlqrAkyyXnWOvauIcCZfioRvzK1x+HR4rljmEkL9omM
 44xKa0fGXWzALFu1HdzdUfSXo5Xeb6wId1PXOOp0M+gFQ9JcdYNX5NI
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org
Content-Transfer-Encoding: 7bit

From: Athira Palliprath <palliprath@chromium.org>

cqhci_recovery_finish() currently returns void and discards failures
from cqhci_halt() ("Failed to halt") and cqhci_clear_all_tasks()
("Failed to clear tasks") after CMD12/CMD48 and the CQHCI enable toggle.
If CMD48 succeeds, mmc_cqe_recovery() returns 0 and
mmc_blk_cqe_recovery() skips mmc_blk_reset(), leaving CQHCI wedged.

Change struct mmc_cqe_ops::cqe_recovery_finish() to return int so
cqhci_recovery_finish() propagates -EIO to mmc_cqe_recovery() when its
final halt or task-clear fails, triggering mmc_blk_reset() in
mmc_blk_cqe_recovery().

When returning -EIO, call __cqhci_disable() (clearing CQHCI_ENABLE and
cq_host->activated), clear all CQHCI_IS status bits including HAC/TCL,
keep CQHCI interrupts masked, and read back CQHCI_CFG followed by mb()
to flush posted MMIO writes and order the relaxed readback before
cqhci_recover_mrqs() unmaps DMA buffers. Otherwise, legacy commands
issued by _mmc_hw_reset() and mmc_init_card() would run against an
enabled, unhalted CQHCI (because mmc->cqe_on is false so
__mmc_start_request() skips cqe_off()), and on MMC_CAP_HW_RESET hosts
that pulse RST_n without MMC_POWER_OFF, cq_host->activated would remain
true and cqhci_request() would never re-enable CQHCI.

Fixes: a4080225f51d ("mmc: cqhci: support for command queue enabled host")
Fixes: 72a5af554df8 ("mmc: core: Add support for handling CQE requests")
Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/host/cqhci-core.c | 30 +++++++++++++++++++++++-------
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 4 files changed, 31 insertions(+), 13 deletions(-)

diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 677e445dc..af7a381f5 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -538,12 +538,12 @@ EXPORT_SYMBOL(mmc_cqe_post_req);
  * Recovery consists of stopping CQE, stopping eMMC, discarding the queue
  * in eMMC, and discarding the queue in CQE. CQE must call
  * mmc_cqe_request_done() on all requests. An error is returned if the eMMC
- * fails to discard its queue.
+ * fails to discard its queue or CQE fails to finish recovery.
  */
 int mmc_cqe_recovery(struct mmc_host *host)
 {
 	struct mmc_command cmd;
-	int err;
+	int err, finish_err;
 
 	mmc_retune_hold_now(host);
 
@@ -570,14 +570,14 @@ int mmc_cqe_recovery(struct mmc_host *host)
 	cmd.busy_timeout = MMC_CQE_RECOVERY_TIMEOUT;
 	err = mmc_wait_for_cmd(host, &cmd, MMC_CMD_RETRIES);
 
-	host->cqe_ops->cqe_recovery_finish(host);
+	finish_err = host->cqe_ops->cqe_recovery_finish(host);
 
 	if (err)
 		err = mmc_wait_for_cmd(host, &cmd, MMC_CMD_RETRIES);
 
 	mmc_retune_release(host);
 
-	return err;
+	return err ?: finish_err;
 }
 EXPORT_SYMBOL(mmc_cqe_recovery);
 
diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a5baee900..27b8397d4 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -1068,10 +1068,11 @@ static void cqhci_recover_mrqs(struct cqhci_host *cq_host)
 /* CQHCI could be expected to clear it's internal state pretty quickly */
 #define CQHCI_CLEAR_TIMEOUT		20
 
-static void cqhci_recovery_finish(struct mmc_host *mmc)
+static int cqhci_recovery_finish(struct mmc_host *mmc)
 {
 	struct cqhci_host *cq_host = mmc->cqe_private;
 	unsigned long flags;
+	int ret = 0;
 	u32 cqcfg;
 	bool ok;
 
@@ -1099,10 +1100,22 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
 	cqcfg |= CQHCI_ENABLE;
 	cqhci_writel(cq_host, cqcfg, CQHCI_CFG);
 
-	cqhci_halt(mmc, CQHCI_FINISH_HALT_TIMEOUT);
+	if (!cqhci_halt(mmc, CQHCI_FINISH_HALT_TIMEOUT))
+		ret = -EIO;
 
-	if (!ok)
-		cqhci_clear_all_tasks(mmc, CQHCI_CLEAR_TIMEOUT);
+	if (!ok && !cqhci_clear_all_tasks(mmc, CQHCI_CLEAR_TIMEOUT))
+		ret = -EIO;
+
+	if (ret) {
+		__cqhci_disable(cq_host);
+		cqhci_writel(cq_host,
+			     CQHCI_IS_MASK | CQHCI_IS_HAC | CQHCI_IS_TCL,
+			     CQHCI_IS);
+		/* Flush posted MMIO writes */
+		cqhci_readl(cq_host, CQHCI_CFG);
+		/* Order relaxed readback before DMA unmap in recover_mrqs */
+		mb();
+	}
 
 	cqhci_recover_mrqs(cq_host);
 
@@ -1117,11 +1130,14 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
 	/* Ensure all writes are done before interrupts are re-enabled */
 	wmb();
 
-	cqhci_writel(cq_host, CQHCI_IS_HAC | CQHCI_IS_TCL, CQHCI_IS);
-
-	cqhci_set_irqs(cq_host, CQHCI_IS_MASK);
+	if (!ret) {
+		cqhci_writel(cq_host, CQHCI_IS_HAC | CQHCI_IS_TCL, CQHCI_IS);
+		cqhci_set_irqs(cq_host, CQHCI_IS_MASK);
+	}
 
 	pr_debug("%s: cqhci: recovery done\n", mmc_hostname(mmc));
+
+	return ret;
 }
 
 static const struct mmc_cqe_ops cqhci_cqe_ops = {
diff --git a/drivers/mmc/host/mmc_hsq.c b/drivers/mmc/host/mmc_hsq.c
index 57e172bd3..3e99317f7 100644
--- a/drivers/mmc/host/mmc_hsq.c
+++ b/drivers/mmc/host/mmc_hsq.c
@@ -190,7 +190,7 @@ static void mmc_hsq_recovery_start(struct mmc_host *mmc)
 	spin_unlock_irqrestore(&hsq->lock, flags);
 }
 
-static void mmc_hsq_recovery_finish(struct mmc_host *mmc)
+static int mmc_hsq_recovery_finish(struct mmc_host *mmc)
 {
 	struct mmc_hsq *hsq = mmc->cqe_private;
 	int remains;
@@ -208,6 +208,8 @@ static void mmc_hsq_recovery_finish(struct mmc_host *mmc)
 	 */
 	if (remains > 0)
 		mmc_hsq_pump_requests(hsq);
+
+	return 0;
 }
 
 static int mmc_hsq_request(struct mmc_host *mmc, struct mmc_request *mrq)
diff --git a/include/linux/mmc/host.h b/include/linux/mmc/host.h
index 032c01865..a744aa237 100644
--- a/include/linux/mmc/host.h
+++ b/include/linux/mmc/host.h
@@ -316,7 +316,7 @@ struct mmc_cqe_ops {
 	 * (data->error or cmd->error for DCMD).  Requests that did not error
 	 * will have zero data bytes transferred.
 	 */
-	void	(*cqe_recovery_finish)(struct mmc_host *host);
+	int	(*cqe_recovery_finish)(struct mmc_host *host);
 };
 
 /**

-- 
2.98.0.rc2.307.g244b56dba8-goog


