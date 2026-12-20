Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797737151;
	b=UhUVGJK+Qbxa9+bQiPygB22o96LzON6irdIwJuW60xuYRBhFpRXgRgAQBeZ5/vej2HKi
	 JxNXK5AHvD9XgU/iO6g0PLK/eueNmw02m+tGB3yfLBNHwlKuFR8Y+CPQWt6ck8lGk9880
	 EbLP2G7P3aeICV0kDc7OfzoSYxe5Q+ylROGTJ/ZIMmnA1MjdeLY7hvf89y92tPn/L6pj3
	 D65N7bP3C9V3RJDaW+hRYoWVslp1JFWLUzLtrTppSQkSJzwXLKazkXcpBl/OyI0gpJ/sj
	 1HyEW5qQayC8FYi89yc5ZWVDQqvoUX+Impwmc8ZZ5kVaSE5LEOtnAeV31WZaFbtrRYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737151;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ONDV866ZwmUbtWsAebkjcaFpFPMpSAGB3f1dPlNo+IM=;
	b=DxecncP5z3Pxnq59juNqwqCW95RjyqCISJLtj58n1KLjnLZvY/IBxYJDfNMcq346/kfg
	 GeeDF6zBvY7UgC/UbxmuJ1fqX1A4fI8eegyNUL4a3RZJU3rfZXQP73+3VnyVx1mgUIb91
	 NzNBcIRcRJjYQ4JYOX3AEHhXM9OaNogQckoZs++FfhOMp6h/nbj+ClMchepEWZBjKy8iq
	 6l7Fg+I5oNn62QpOiQxUVceCxBuUFWF764xmMVqfagAKTSfmYM2WdX+MzkInPxvn0XAQC
	 a65zMRcf9MQn8J2/YEa3w4yxXSAtNLTesakzJ5Xdftv655J1Ds+S4A7EJ6zf7sqVSMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpD4Bqm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E63C606A33E;
	Sun, 20 Dec 2026 03:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpD4Bqm8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797737151;
	b=t4xvC5awYOzfoLKQ21Cq9Qf1rP7TCfKfSpqeQM1MsfMTHcVKYLXVMbJC8So2aNM6rTJZ
	 SUNwBRsobnxZh7uax4ayrF5mAHB+Y5hZC/bQIdiqxxqgz7nDwXeVJK4h6BiOjQHvgUbQx
	 jwWvNQoC9WxRqhCCvPkztX3VuWaEQhALm9SRr2iVfNOqRhIoOBtOuKUD2VQIH2eteqfe1
	 kCvIdNOusnGaj2gs2kdUeRgn41pMgrVOKDH5xf+83QHmD8RRlMcbSPyjmGNpYD9seEN/y
	 lRrABggdPe13TkNk5URz+7aOUhUeT/bxzIHiaYC6H6Y8L8WJq36serErYnfB8rlJrOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797737151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ONDV866ZwmUbtWsAebkjcaFpFPMpSAGB3f1dPlNo+IM=;
	b=hKQo9qq9ydCppht6QAM67QvwYhSLJZYqO/+XL3eJ28atD1Waima9OCtzrMprlV5PToMm
	 JRLkCDL4rglv9hisIYppmQUr3aolBn9v5sBYxAroc9+H53/GVDkJ51YMJQPd56ArpenRm
	 dHju4nh2TCAwju57ETk4sJCsm3Mv/izqfgIY6EhYw5V5E6hag9cIEMnGFJoEYVPNJ4QX4
	 J9NN3pfUU7hjfgY4XOkQ9Z2FAoH12qFCsiInJGghOZu4GILEPaOlkrDcKhYPmcHPL7t2f
	 TzH7D+weZvhLg+1dp5ZgSMSeT0iMcd6ntHBOvIBmwa8QB7CLCBc6L7RHbXUDELfDymQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC5611F000DD;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737151;
	bh=ONDV866ZwmUbtWsAebkjcaFpFPMpSAGB3f1dPlNo+IM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gpD4Bqm8kRXpEm8EiZoIhPQ7Yq0imHVr2qaf+ZYZVjzBFg0cJC+kDxj4FUzkU/4iq
	 ZgPQeY4/T3S5mhc+y4tZDMEu2v9iA9zTTL2oqDa5i9E4rW4qTIYrTQS+kc0NLRWvST
	 JaO+o3kIbF2bFme8bchi6iv0M4NSShrIFfDUNHfn6JoU45nPgfci5gQnshDx81Kkth
	 EN4XAaBanhk+H+RBoicNxsshm9esFsjf9p4ixLPapOMukRSn23RTLrc5Cz2kcN+Sr4
	 ZYQbWluE6ShDt6fF1PH6MlmYgUVBsrFCkKPCql5kOJFmVANsqvLdZVyTNdlNYwh4yg
	 vkDu4E5RIOpVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 374F955AD0;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Sun, 20 Dec 2026 03:25:45 +0000
Subject: [PATCH v4 3/4] mmc: cqe: Propagate error from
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
Message-Id: <20261220-cqe-recovery-fix-v4-3-2515595659a4@chromium.org>
References: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
In-Reply-To: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797737146; l=5898;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=Q8zcmra50nrkvgrEqVXZIMgT6AzPUL+JN/YvZgQlMxI=;
 b=6PYFD3tF9Z0ECudX0cyC+Qct1z4pGcpBjcpqRW/fInqloeCMuY7/68a0pKLwA5ih2U05SeR+0
 GmYsW0qGZ8xCxKJdRD3ekZUXq9fWGc+WtYLxdo6eN15jEZmrBO5AWl7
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
keep CQHCI interrupts masked, and read back CQHCI_CFG to flush posted
MMIO writes before cqhci_recover_mrqs() unmaps DMA buffers. Otherwise,
legacy commands issued by _mmc_hw_reset() and mmc_init_card() would run
against an enabled, unhalted CQHCI (because mmc->cqe_on is false so
__mmc_start_request() skips cqe_off()), and on MMC_CAP_HW_RESET hosts
that pulse RST_n without MMC_POWER_OFF, cq_host->activated would remain
true and cqhci_request() would never re-enable CQHCI.

Fixes: a4080225f51d ("mmc: cqhci: support for command queue enabled host")
Fixes: 72a5af554df8 ("mmc: core: Add support for handling CQE requests")
Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/host/cqhci-core.c | 28 +++++++++++++++++++++-------
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 4 files changed, 29 insertions(+), 13 deletions(-)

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
index a5baee900..d71977b77 100644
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
 
@@ -1099,10 +1100,20 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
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
+		/* Flush posted MMIO writes before unmapping DMA */
+		cqhci_readl(cq_host, CQHCI_CFG);
+	}
 
 	cqhci_recover_mrqs(cq_host);
 
@@ -1117,11 +1128,14 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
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


