Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637335;
	b=5oh9z566ApKIVxhy6N0czDUiMc/qkAp6Cu0tqXjv1n9uhUPHcPzlRryrm/kUlERtN79d
	 TRKctlLYaG1LEib+0csz3cUFxXZIY0Vnnjk5THlyD5ZOnMEmgV4SzXHzzIgIMYCDXJ2Ml
	 KWL2iTBuP1k2crDrqELlSxmuxGgO1KcYWvV0lNIwUIhEc0cc8ijPzTIkp8JD+2AldYMo3
	 8qZaacDpyCcmywgQdd/wRhE5uTmjVh2V8eXfo+x0/5lO70az0EXMSZtAEnEY7dko/Ehsj
	 3NmsiQtX+AJH+t6a1L1CkvweN0gLKy5UtObkmjRaU15VnRbvVSVKJ1NO8ghrBhQxCbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QZDJFZbRiwwKmPkc0LeJpJSZpBJhCu6BvupE5w4wmd4=;
	b=AChVvDXo5wGjni58U2VnJHqGhUfjCCUMRA1DSLHiaMMvPtEIpisuggAjGlHP3+2/AawR
	 bv4Uo9i2A9vUKFKjKaPD303xUUxRKGuyVMFv7PIebP8tELTegNuL++93Ul6S3pqI5HQxM
	 2HfL9dsywD1nOcqXTHxYy3ZK/FO0HEKwP1NxoWTcwoKs5ruZis4KxTQpWwHYb0IMk6vKf
	 QezJsCPIVNgQPGPMEVxjdQc6W60Pxi8xtHHVERUzXPPAyqAABtqFmkX2wAiM0MmcPSw4t
	 OA7NEQ0ekZTUhXS835M1mUSjdoj7fubP3ASPcqzzIGCInbDnbeUx8iCa0riowry53pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWwCp9Ne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E88606A334;
	Mon,  7 Dec 2026 09:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWwCp9Ne
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637335;
	b=TJNtQiso3FHIm6NwgkEfSLs7DUqQjAW7t/OjHxeUOyio47W2TNTSDPD7NRMF8ckAPd4/
	 /H1Mkk5tU2uDlJq1HG42MQVeiYhb744DvooWuWKpwxXI6I3pkelaZUsIHY2BJn0Q+4GCT
	 +MDInzzG8E7ovEnCn1JNzyrpG28vSTfmWjgDlyw57dCH9i3/XFcP2eRvClkiJoSqw51s6
	 HghDinM05Xz8zRyAdPomMZl23BNL3fpj+L3u14SrFr24m4aIsaIoWgg/6ug7SE9DVUDIw
	 nLa47cEZmrPh/8vkAj3/TmcgvXiGLc03NaR9cDBUR6IimZsk5Ud8blKRW+64tK2dGRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QZDJFZbRiwwKmPkc0LeJpJSZpBJhCu6BvupE5w4wmd4=;
	b=B0N3o/Udl+6wpIqGWoWkiKPH4JRnhAa61hafqyVh6Pdl9ScEkKl1Jz3TAbm1i6WNDtIX
	 7jYtc1HeQYKLb5p8OMzDanxygXAEBHRFwCgw0vGO/Q+3zcddlsuWMpDtJENVofBF2xi6o
	 iVwT92UXzt8rhU4466BkAdYrAc9WkPRDlUtPLnPkYajvuGRAZD7jh2UwW9SdM3TfDMc+t
	 usms3+goqHXD2gihcyAq0dJV8G/oxA/w4qubdxiI9QuH6uTTPhpPHkQS0W+pxzXIMAb7C
	 YjBvcHP9Ubu4ZbE9ChnPca16AYnG0vcV11edR3CMgJrV5/3cR/PhLXWe702j+LKVJ3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 887B61F00A10;
	Mon,  7 Dec 2026 09:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637335;
	bh=QZDJFZbRiwwKmPkc0LeJpJSZpBJhCu6BvupE5w4wmd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UWwCp9NeWogfWLMN9vgMQXpKS+wVKJo9+qG/i0LJfZwSG+l1T7snhHU/5MwQSIP1Y
	 SLAP+wEudjv50FtwZzUi5td94XjYvTHWpm+EB6eRS4M2lVrQiT61EDQu2Yj1+s490k
	 1poGlHwDteBdQWA+cv0kYWk5CKbHl2YkLPo2uHG++WwV/KIro5j1HQ9+7ZO/5FZd7o
	 QbXKskazXO22+x3MP5Wqler3YHcut1O6Ozu3oARexLgiBN72gbuV8lhcJ+IZx6G1R6
	 Uie/ZiqdUUnbim3yZzJtdZBi9cAafLcWQ9GVfy0p2KW01kjUH7vGu9bzXifbkUoVH8
	 YquxVyztN7cPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1563D50C35;
	Mon,  7 Dec 2026 09:55:34 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Mon, 07 Dec 2026 09:55:30 +0000
Subject: [PATCH v2 2/3] mmc: cqe: Propagate error from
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
Message-Id: <20261207-cqe-recovery-fix-v2-2-e5fe843058aa@chromium.org>
References: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
In-Reply-To: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637331; l=4569;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=OhlbWpOdlWZaloC+meEqQLKi1ZQWL+vegcsQj9w0Izg=;
 b=dXWEewKaaDV5nZ47movuWEgWB7CdCjfil5jb1uzgAC0aqvOxv9f89L6AidZUcaZEJaOq0kOGO
 bq4WBE0TtAeDZ5G+qodAWb7mEmYhMTZLQmTES1tOE7Crh7vA+e1QTVY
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

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/core.c       |  8 ++++----
 drivers/mmc/host/cqhci-core.c | 12 ++++++++----
 drivers/mmc/host/mmc_hsq.c    |  4 +++-
 include/linux/mmc/host.h      |  2 +-
 4 files changed, 16 insertions(+), 10 deletions(-)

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
index a5baee900..8c8512b18 100644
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
 
@@ -1099,10 +1100,11 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
 	cqcfg |= CQHCI_ENABLE;
 	cqhci_writel(cq_host, cqcfg, CQHCI_CFG);
 
-	cqhci_halt(mmc, CQHCI_FINISH_HALT_TIMEOUT);
+	if (!cqhci_halt(mmc, CQHCI_FINISH_HALT_TIMEOUT))
+		ret = -EIO;
 
-	if (!ok)
-		cqhci_clear_all_tasks(mmc, CQHCI_CLEAR_TIMEOUT);
+	if (!ok && !cqhci_clear_all_tasks(mmc, CQHCI_CLEAR_TIMEOUT))
+		ret = -EIO;
 
 	cqhci_recover_mrqs(cq_host);
 
@@ -1122,6 +1124,8 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
 	cqhci_set_irqs(cq_host, CQHCI_IS_MASK);
 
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
2.56.1.915.g69d5ec7298-goog


