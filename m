Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797662008;
	b=lhi8h5FxU8jvOSpz1gBEvIwQMik3B3auNL/flHNWau391SqD2gG9/c3EaAmmr3t2CC4G
	 Fo8jLLdWvP3tZEi/BPyl4qTeDKNwo5jjpfWHOueIKfU/l+XHH9BCvt85gzT2g4BTdTWhV
	 eCmumM/vGO8y9i5ZHWZzlBjLMAqD1jSk0P+bnunU8Z/13lxtxyuNUTgamhLUnyGMZ3QEU
	 1EzRJQqzeah8DsnhgQTWmqFhaBP6lobw0qh+LhFKmC7yqRBk3orQ6yyGXANETY9kTzAgE
	 tEeeGDwuGh3+r042rgIewXNE+GkyoxxA6JtIVcRg37bI4e5v5M4zlg7g5riRl4DYxtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K4VWEbpQIIG65X2U3jaT6IGrazMNCXicMIvezGOrv5Y=;
	b=Do7LxPc7oJF0prMguZyjD08zFAi9hf0M3prR3/h/dASn7NjUf1J/BqO2dIuDzegA2/Bg
	 it0pFtT5JsI/AHw6+9pdUeDvYc7j5XjHUpXcnYvi8P60OrXA2QPqt3+E0fN20P8sDoLX4
	 92m10xYxX3k6idPKXDcXF975MCg9PrEz38wk9lPPcZwj65lCzi7MPOrhVDt/iPor8GZTe
	 FwKQbZVGDkvFGFSjgooxvX3Q3RzRWB65paxdRa+1v+JQyEoZTZMTowGVmQQfPRD7UsX6f
	 bZisX1A9B1X+utqEsd82fHnlHL+nf4OLlUHwy5+wJxviZLE7+urlnJb826sg0nImxkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtB2n5RS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84F1606A338;
	Sat, 19 Dec 2026 06:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtB2n5RS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797662008;
	b=QfA9dGdXEuxFz2J1/4/hBaR1LTUkJO98+M0EKuTYY6QcRFMbcB9elEDbyqpogRsSpHmO
	 N873jXjvIa4jxL0ZYew0IwXfJarHNUoDnZY8TL3Sm+Z/E1v77ywXEWMc3GQM3qBt+oPxn
	 Oe8aH69DHF/PjkKsNkqz8AkzZmBj3d+I3pSciW3k//YPpEisoiJG473TtnBN4IEg49DZz
	 1z6/hUOqHXvF2MJoJQwTkm02DYuCS2lDZ7g0S0Q2h67mChYzthaFYrAhyzM99pz+OW9Rs
	 yeSNo8DC19mN/Rgn+9puc8blcX1t5KWz2hh+hiIVGkoIGycfYdsJYJ4a1P9HvT2r75g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797662008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K4VWEbpQIIG65X2U3jaT6IGrazMNCXicMIvezGOrv5Y=;
	b=sBFJEf/xjNEx0FaR0aZWYSau8BIZqsxk/YWbjP547YYobFd+9hwzNIlEfrc3tNeB1QT1
	 YfGQR23pE/q/wb6b/xZw/YVvaPDBFG20dXT+ZlGrXqmoaHMsIvLFAMPpo2T6pcX+/vcO6
	 /AbBebLTlrVneuE3Q0dGPyRTnI4KYZ1OiiF1cu3c96JBVeLqAbs8Q95QjU857mVdkMdYh
	 WBNpTOnIOJiLpGdjbOHmJCY22hs5vFGyy3k1Ndp8X5lB34lsdjEg5aEEh4uB+orCFhE8W
	 hpZA9Cx4dWkxINomSZwNz/0ZcHxgWA916+XnE7BhK1o171qmSCAsYWvROck0l7uq7ZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 985BB1F000DC;
	Sat, 19 Dec 2026 06:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662008;
	bh=K4VWEbpQIIG65X2U3jaT6IGrazMNCXicMIvezGOrv5Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HtB2n5RStnmWXIKfuV0R79hEn1fzI/bXJOpxIc4IxL90ANMkxxD+dGbaFIDwX5GMq
	 cZBfuzRQVU3MzxiQaaAMt4fO70qupq6sDLf+zSw97AF/jz+o07vDYN2vKH1Q0dSJN7
	 Ql34Xm6kCTP1krRg4wKpkeDvhsNrU+/g+nRKs5Dd+vt3U0l+h1xvGDjMESoVdiXYRC
	 C/68NdyzYy6Ebe/OPjdeJ+724NRI76uTNDqdUu2n6Fg2ZzHTXRMpPX0gJYDIW9Ait3
	 kQP7gN1rUQ6We27wKgkYZHTA93zOsDsjtif8p8ElTqMXJuX95qESJm3Q1FzW46M2RK
	 gYuOjJdLtmMaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FBDA55720;
	Sat, 19 Dec 2026 06:33:27 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Sat, 19 Dec 2026 06:33:20 +0000
Subject: [PATCH v3 3/3] mmc: block: Reset card before final CQE recovery
 retry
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
Message-Id: <20261219-cqe-recovery-fix-v3-3-936ad520277c@chromium.org>
References: <20261219-cqe-recovery-fix-v3-0-936ad520277c@chromium.org>
In-Reply-To: <20261219-cqe-recovery-fix-v3-0-936ad520277c@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797662005; l=5275;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=V7d6PHNwLj6DrJKvosICNi0oA7mDkhpRBCBqifgucJw=;
 b=KGN2fi7reU9E6Q+7apphzzsaOfvbcwpDxH0PqWpAKV7vQEvdtteCcxUtVC+mu+XFh28O3ZPlz
 H/C1dUX4ENTCOZ9xg+lzIQIfWjE/BLQ+RITurZNeqzF8XEPnuRamKAJ
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org
Content-Transfer-Encoding: 7bit

From: Athira Palliprath <palliprath@chromium.org>

Unlike non-CQE mmc_blk_mq_rw_recovery(), which explicitly performs
mmc_blk_reset() before the final retry, CQE recovery retries
MMC_CQE_RETRIES times and ends the request with BLK_STS_IOERR without
ever calling mmc_hw_reset() as long as CMD48 (which ignores CRC)
succeeds.

Mark mq->cqe_reset_needed in mmc_blk_cqe_complete_rq() when a failing
data request (mrq->data != NULL) is requeued for its final retry during
CQE recovery, so mmc_blk_cqe_recovery() executes mmc_blk_reset() before
dispatching the last attempt. Exclude DCMD requests (such as
REQ_OP_FLUSH, where mrq->data == NULL) so a failed cache flush cannot
trigger a reset that discards volatile write cache and lets the final
retry complete with BLK_STS_OK.

Pass an explicit in_recovery flag to mmc_blk_cqe_complete_rq() so
softirq completions via mmc_blk_mq_complete() do not race with
mq->in_recovery or mq->cqe_reset_needed toggled by recovery work.

Also move mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY) out
of mmc_blk_cqe_recovery() and into successful non-recovery CQE
completions (under mq->lock, gated on !mq->recovery_needed and
!host->hsq_enabled). Previously,
commit a051246b786a ("mmc: block: Fix CQE recovery reset success")
cleared MMC_BLK_CQE_RECOVERY unconditionally when resets only ran on
mmc_cqe_recovery() errors; clearing it only after a successful CQE
completion preserves reset throttling now that retry exhaustion can
trigger mmc_blk_reset().

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/block.c | 22 +++++++++++++++-------
 drivers/mmc/core/queue.h |  1 +
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index a02bb2fee..f2981f0fc 100644
--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1522,7 +1522,8 @@ static void mmc_blk_data_prep(struct mmc_queue *mq, struct mmc_queue_req *mqrq,
 
 #define MMC_CQE_RETRIES 2
 
-static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
+static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req,
+				    bool in_recovery)
 {
 	struct mmc_queue_req *mqrq = req_to_mmc_queue_req(req);
 	struct mmc_request *mrq = &mqrq->brq.mrq;
@@ -1545,6 +1546,9 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 	if (err) {
 		if (mqrq->retries++ < MMC_CQE_RETRIES) {
 			mqrq->flags |= MQRQ_XFER_SINGLE_BLOCK;
+			if (in_recovery && mrq->data &&
+			    mqrq->retries == MMC_CQE_RETRIES)
+				mq->cqe_reset_needed = true;
 			blk_mq_requeue_request(req, true);
 		} else {
 			blk_mq_end_request(req, BLK_STS_IOERR);
@@ -1554,7 +1558,7 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 			blk_mq_requeue_request(req, true);
 		else
 			__blk_mq_end_request(req, BLK_STS_OK);
-	} else if (mq->in_recovery) {
+	} else if (in_recovery) {
 		blk_mq_requeue_request(req, true);
 	} else {
 		blk_mq_end_request(req, BLK_STS_OK);
@@ -1562,6 +1566,9 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 
 	spin_lock_irqsave(&mq->lock, flags);
 
+	if (!in_recovery && !err && !mq->recovery_needed && !host->hsq_enabled)
+		mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY);
+
 	mq->in_flight[issue_type] -= 1;
 
 	put_card = (mmc_tot_in_flight(mq) == 0);
@@ -1586,9 +1593,10 @@ void mmc_blk_cqe_recovery(struct mmc_queue *mq)
 	pr_debug("%s: CQE recovery start\n", mmc_hostname(host));
 
 	err = mmc_cqe_recovery(host);
-	if (err)
+	if (err || mq->cqe_reset_needed) {
+		mq->cqe_reset_needed = false;
 		mmc_blk_reset(mq->blkdata, host, MMC_BLK_CQE_RECOVERY);
-	mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY);
+	}
 
 	pr_debug("%s: CQE recovery done\n", mmc_hostname(host));
 }
@@ -1606,7 +1614,7 @@ static void mmc_blk_cqe_req_done(struct mmc_request *mrq)
 	 * completion path cannot be used during recovery.
 	 */
 	if (mq->in_recovery)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, true);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		blk_mq_complete_request(req);
 }
@@ -2080,7 +2088,7 @@ static void mmc_blk_hsq_req_done(struct mmc_request *mrq)
 	 * completion path cannot be used during recovery.
 	 */
 	if (mq->in_recovery)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, true);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		blk_mq_complete_request(req);
 }
@@ -2091,7 +2099,7 @@ void mmc_blk_mq_complete(struct request *req)
 	struct mmc_host *host = mq->card->host;
 
 	if (host->cqe_enabled)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, false);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		mmc_blk_mq_complete_rq(mq, req);
 }
diff --git a/drivers/mmc/core/queue.h b/drivers/mmc/core/queue.h
index dd7211e3a..8745f5baf 100644
--- a/drivers/mmc/core/queue.h
+++ b/drivers/mmc/core/queue.h
@@ -87,6 +87,7 @@ struct mmc_queue {
 	bool			busy;
 	bool			recovery_needed;
 	bool			in_recovery;
+	bool			cqe_reset_needed;
 	bool			rw_wait;
 	bool			waiting;
 	struct work_struct	recovery_work;

-- 
2.98.0.rc2.307.g244b56dba8-goog


