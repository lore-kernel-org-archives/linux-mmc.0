Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797737151;
	b=KUVQXDts3Tri+hmmFaVIXEJiIoAKZGSxi46kfGI8TI33z/RZHr6FeIZ8uxU+s32p3ePf
	 dpwjGEWw22+RFqIdcyY1fVc138PQjXZqaV+C2uBviS5sW0ThgUdELrQuhYyCjaA4eSZkG
	 KtHiusabTNQMADqE0e4w7lFSZOdE5qnLxzSW7pgfNkeh18MeDcbN6o6BahEQhxoefo4zg
	 I4cLiMnwanOWRUR0aU/1VpiqsaNCVbZwKg0zP7g7ihM0UOSoUw4jQoOIchFA6uMOvX9aP
	 qaHMo62Zoyb4kX6bvQMlfnM18Ixw+L796zxL5xqvUg+A7aXTT5Es/dzzwdG0cwsCcuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737151;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q6VLA/XYrDE0owRG8WgHVMs393Gdx0T2m6y8QEcGgR4=;
	b=fMd2wmbtla1TXSRERSSVcK8ys7UHSiZS1Suazr5EIwJzrs7MXlzFNuuevghow7K1kwr7
	 pCyj19h34fLWDsp7c+tKKWQ9jBZRyU1dZde4IiG42U64NLE5hxFKi9WRnmDyomTQKqUaK
	 0noMAgvkItAenPJUwqCPNHXfcLeAczV1y25fm5sFy9yfzHRVNZIWafhjvZJo3Npcs5eht
	 7NjKnPDOdUA7NR7S/IMrDKItm/zJE5o4yNNYd5VfmnOkhctu/t1zYH2ZbiGmnKXJ1FDKn
	 TJn5jLbfXI8okbfyqGP/MrvpNwyygAMOW5mbWkRmFvPT+oYXShNqTiMjz7VEKFDd+TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unoqd2x0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D40606A686;
	Sun, 20 Dec 2026 03:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unoqd2x0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797737151;
	b=kPVmk5VzvCag8066JzPLGQC1eYY/r9iJO+Wo/941LRzshSNOKTGZoHxoK7k0iY7XwGjB
	 G8eg326Xledsp8NEs+S6u3rUXFK2j2LcgiZWqGRE6c574RXHkf56ll78PA+si3ftMRt6a
	 oXUxAJxHKnzMJtUM7W6QouoKI+xn76qs9khj2Pi7ouDTvV1ftt80mtY8Z8EerIuhEvQcl
	 ZAzDg5xskZOvbZu281Wob5/b4YumkI19Zx1HoNTabXedSLRPPbtEv3laGdEt3RxaGFgQG
	 WN8NYVsGmZIwHzsML5tGOYvvpeIPI6OPtiMPX+1Q9J3RbslJOoiMxbgCnJW3mBZujow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797737151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q6VLA/XYrDE0owRG8WgHVMs393Gdx0T2m6y8QEcGgR4=;
	b=HO4mzbWb17WFTTAio5nho3td/xiSf0Ur+Xkf9l4l8nL+I3+7WS+QU42QUDJw9ka9Rf/R
	 M7ynJoZPNf3+dNPyeVWo8AitcEZiWVE8+j+11Ow+/JEUDfw52axBVVhcebRDmhnevJi2/
	 kJPH/5Lk0PBE8tsxniPmZBSEQOc+Gf0EM1L20AjDzZ3FzpvoNal+Do9WO1miPAZF/BPYm
	 wrVWWwfo5xaPqFxz5Ki7J58nHa2k/x2f3LJW22P9fIX2v4JIjmW1BvKF54rvYn4QvYcDB
	 dEa/txBHXSTja7LeTlQ6SRmze6TPTYIyqCfawo1aBHqLd+SpEWB8/mTIttrVczB/w6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFACB1F000DE;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737151;
	bh=Q6VLA/XYrDE0owRG8WgHVMs393Gdx0T2m6y8QEcGgR4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Unoqd2x0hLeUheZOllPozab4htpqXvDrcDETgIpRzPSOupz19+waoaeBvXChz41qU
	 2UdllN77v0UiFgcencudF8gdLksKCHzakExszhIpX3NGw3bA+jz4SiHbEmskBv2kLx
	 CQGVcgvLVdJWKylqPOMAtr3XXH0qK3RsU95/l/3I9SLLevisMfLbfA6LidXPGxCQex
	 HRzP2FzOEkfm/WxNzD1aydvqAEpjJTwEs2B11B88oHABHT1cwE+2dSJTGagA9C+EC4
	 jXBnJJ5RwSxU3PfBkRr5+FDyqJv6EOB99h2qv5k8JkPN5g0CaogchaQkam1VoclkKx
	 JpvecYj79R1sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6892155AD4;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Sun, 20 Dec 2026 03:25:46 +0000
Subject: [PATCH v4 4/4] mmc: block: Reset card before final CQE recovery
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
Message-Id: <20261220-cqe-recovery-fix-v4-4-2515595659a4@chromium.org>
References: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
In-Reply-To: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797737146; l=6973;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=SPDfguvt1EVY7qsV7KdyP2IdZjIDdCBEMT++DqiXkak=;
 b=grPdMZBafnRHwuNRLNav+r5o/PtDRtpzDuwgJyMCwblNSvJh7qvq7dBRK5dBSRjnh0PDm6i3b
 YvqsYAMe+W8Dy3pdJVVZ0w183e8qvUXi+4B3nm8T6zqGJ8FC+zIz/UN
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
CQE data request (mrq->data != NULL) is requeued for its final retry
during recovery, so mmc_blk_cqe_recovery() executes mmc_blk_reset()
before dispatching the last attempt.

To preserve flush durability, exclude DCMD requests (mrq->data == NULL)
and skip the speculative retry reset whenever mq->in_flight[MMC_ISSUE_DCMD]
was non-zero at recovery entry; otherwise resetting the card (where
_mmc_hw_reset() ignores _mmc_flush_cache() errors) could discard the
volatile write cache and allow a requeued REQ_OP_FLUSH to complete with
BLK_STS_OK.

Pass an explicit in_recovery flag to mmc_blk_cqe_complete_rq() so
softirq completions via mmc_blk_mq_complete() do not race with
mq->in_recovery or mq->cqe_reset_needed toggled by recovery work.

Keep mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY) after
mmc_blk_reset() so mandatory resets on mmc_cqe_recovery() errors are
never blocked with -EEXIST and softirq completions never race with
synchronous erase paths on md->reset_done. Throttle speculative retry
resets separately via mq->cqe_reset_done and a generation counter
(cqe_reset_gen, stamped onto each mmc_queue_req under mq->lock at
dispatch) so reset throttling is preserved until a post-reset CQE
request succeeds, without stale pre-recovery softirq completions
clearing it or normal completions dirtying md's read-mostly cacheline.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/block.c | 37 ++++++++++++++++++++++++++++++-------
 drivers/mmc/core/queue.c |  1 +
 drivers/mmc/core/queue.h |  4 ++++
 3 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index a02bb2fee..310265914 100644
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
+			if (in_recovery && !host->hsq_enabled && mrq->data &&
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
@@ -1562,6 +1566,11 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 
 	spin_lock_irqsave(&mq->lock, flags);
 
+	if (unlikely(mq->cqe_reset_done) && !in_recovery && !err &&
+	    !mq->recovery_needed && !host->hsq_enabled &&
+	    mqrq->cqe_reset_gen == mq->cqe_reset_gen)
+		mq->cqe_reset_done = false;
+
 	mq->in_flight[issue_type] -= 1;
 
 	put_card = (mmc_tot_in_flight(mq) == 0);
@@ -1581,14 +1590,28 @@ void mmc_blk_cqe_recovery(struct mmc_queue *mq)
 {
 	struct mmc_card *card = mq->card;
 	struct mmc_host *host = card->host;
+	bool dcmd_in_flight, retry_reset, reset_done;
 	int err;
 
 	pr_debug("%s: CQE recovery start\n", mmc_hostname(host));
 
+	spin_lock_irq(&mq->lock);
+	dcmd_in_flight = mq->in_flight[MMC_ISSUE_DCMD];
+	reset_done = mq->cqe_reset_done;
+	spin_unlock_irq(&mq->lock);
+
 	err = mmc_cqe_recovery(host);
-	if (err)
+	retry_reset = mq->cqe_reset_needed && !dcmd_in_flight && !reset_done;
+	mq->cqe_reset_needed = false;
+
+	if (err || retry_reset) {
 		mmc_blk_reset(mq->blkdata, host, MMC_BLK_CQE_RECOVERY);
-	mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY);
+		mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY);
+		spin_lock_irq(&mq->lock);
+		mq->cqe_reset_done = true;
+		mq->cqe_reset_gen++;
+		spin_unlock_irq(&mq->lock);
+	}
 
 	pr_debug("%s: CQE recovery done\n", mmc_hostname(host));
 }
@@ -1606,7 +1629,7 @@ static void mmc_blk_cqe_req_done(struct mmc_request *mrq)
 	 * completion path cannot be used during recovery.
 	 */
 	if (mq->in_recovery)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, true);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		blk_mq_complete_request(req);
 }
@@ -2080,7 +2103,7 @@ static void mmc_blk_hsq_req_done(struct mmc_request *mrq)
 	 * completion path cannot be used during recovery.
 	 */
 	if (mq->in_recovery)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, true);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		blk_mq_complete_request(req);
 }
@@ -2091,7 +2114,7 @@ void mmc_blk_mq_complete(struct request *req)
 	struct mmc_host *host = mq->card->host;
 
 	if (host->cqe_enabled)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, false);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		mmc_blk_mq_complete_rq(mq, req);
 }
diff --git a/drivers/mmc/core/queue.c b/drivers/mmc/core/queue.c
index 451e1c701..2b00f8e8d 100644
--- a/drivers/mmc/core/queue.c
+++ b/drivers/mmc/core/queue.c
@@ -303,6 +303,7 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 	WRITE_ONCE(mq->busy, true);
 
 	mq->in_flight[issue_type] += 1;
+	req_to_mmc_queue_req(req)->cqe_reset_gen = mq->cqe_reset_gen;
 	get_card = (mmc_tot_in_flight(mq) == 1);
 	cqe_retune_ok = (mmc_cqe_qcnt(mq) == 1);
 
diff --git a/drivers/mmc/core/queue.h b/drivers/mmc/core/queue.h
index dd7211e3a..790a8123a 100644
--- a/drivers/mmc/core/queue.h
+++ b/drivers/mmc/core/queue.h
@@ -72,6 +72,7 @@ struct mmc_queue_req {
 	u8			ioc_count;
 	u8			retries;
 	u8			flags;
+	u32			cqe_reset_gen;
 };
 
 struct mmc_queue {
@@ -84,9 +85,12 @@ struct mmc_queue {
 	int			in_flight[MMC_ISSUE_MAX];
 	unsigned int		cqe_busy;
 #define MMC_CQE_DCMD_BUSY	BIT(0)
+	u32			cqe_reset_gen;
 	bool			busy;
 	bool			recovery_needed;
 	bool			in_recovery;
+	bool			cqe_reset_needed;
+	bool			cqe_reset_done;
 	bool			rw_wait;
 	bool			waiting;
 	struct work_struct	recovery_work;

-- 
2.98.0.rc2.307.g244b56dba8-goog


