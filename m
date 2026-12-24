Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087098;
	b=o3Rc4rnx+2o23CHTPxY4WK+XhCsFGTdIKfP6a7+sTOURPZShysPjHvkWf1Hp3Xuiisv4
	 eJxYwXKVhTsAu0dKR/TU0iwas7eZTAF1fvOQ7MvCgsPDBnsMAEm9pr3Fnfd3Rp1Mt5OIl
	 oQxaRCpC+fXpmNUNneZ2fjVRpX7gyHaD3OZGzzEyNmPcaneDhxKVC4jiHxjD6YJjQZfO2
	 rgc28ZG4IjwvLKRpznEEtS8P4n5jTt7qw53ds7BCMS+5RPUH0G17gBUaXU8/ll5CxW7kZ
	 WMLwuX7E3sAgyXVEIqHwo9ywBqeoEke0eBCoGkrsv5MS1yQ89tUdelR9h9QsG1LsI4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087098;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q0p0A8K83afelJ/RD0yX50pZMPXM52YZKhEKca9tfSs=;
	b=H5KYGbD+EQ4OkIKKNwiRbTF/fRSUXWwfgw0I3RdQzUYF8qV1i2cKoyA1pZaQXnMfmSXT
	 OhySMfKJm63biRb6k0q1heXy4QtzDUJxcnKtLLVGifTI11MtpIXMsimIYoNAybaJOa++C
	 vay03SpDzgP+T3QO6ZNzT7mztzWyIGvilGdQe4PoLc1rGPJm64Q0wDvmvxkvZoossnPDJ
	 uyQnVtalnZLC2XqV6qw4CtQwoa6/dEW9d//XJLjWQzyh4RyfhL7L45BERSbJjsk6nxnIB
	 rMxcsUXrR/JhWCaYLibW+Kkhylg61/REiIuNMHapQNlIVS9bbiKvJ+tr2zOY8vqixQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMI2OHU+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26886606A686;
	Thu, 24 Dec 2026 04:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMI2OHU+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798087098;
	b=FHG24eCLuZptdvuQQxJWd1Zgw37q+Kfi6F3igVceC0IMCf66eHs8S7Su/EqmcAH+wUa2
	 o926tqcJgveAzP1lx9M9z1ZzOJgCnfwQX3fofgb9/qR3eu1LnGv2HhyuJc0Z99Tu853Yx
	 Pqx38cm7+MkwckMIKdfLXKEvXBNcj3rjhU4B9XOpcu9OzYmk2N8ohR5kvapmksmXcAWda
	 SGs5kSNBkUYgjmCg2XVF2Xpre+jyUSENnz11BpMuIJ7UvNvqkg+0YuErvoKgQJwFJsFRS
	 bZGMrkqzJIYXPrKjMPS6OodWuwzT43N45Mb1kEW0XzQRji8kJP+weus24DMIllTV0ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798087098;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q0p0A8K83afelJ/RD0yX50pZMPXM52YZKhEKca9tfSs=;
	b=gLdev6bUwKF3YJjsxIezupfb4K90oiGQ0B7rH5oCipqyNYK6lKqCPV1xfe65AcGauqGw
	 9l8DCF3eR5NNu7GX+zLrbC7r4qM/1qHJi44RK0+5xTAF9V/0c2nG82OGilSOmJcgdJNvh
	 c9mx+dKunq2kHpR29UxL6Ltwo4WKrwOGNEBvYWOT1DRqcJNM7ui6SS4NMvF5dgAcJt4Si
	 3xknci3M0BHqazY7F2xiTTZ6KWOlVREyH88gxcHTZTRomvdnx4V/Xrk5vDYJi8rs68pF0
	 /yX4So3KGVPrvVpspmdbQy+bxbKusk5OciCi2LrvV+m1acjYxKovhj0enTG5t2YnpDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48DAF1F000DD;
	Thu, 24 Dec 2026 04:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087098;
	bh=q0p0A8K83afelJ/RD0yX50pZMPXM52YZKhEKca9tfSs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iMI2OHU+yIFsipMHgnLjfFvdEUNi/n4+HSNb1ryjRnDgI1FxSYpRPDv2jyTXuxvTi
	 ZSoPMTJjWE+5/FFRKY9EZQ9vOGF4KLHs+jZLWSxk6kdvN/Kj/kA2hPPQ6oIGXrQVoE
	 oOX9dHGQbd1Zl0vyVCUhRgynmpz9aNUsqLj621zDMj/iu2On1wrmTfgw0wTdVV/vw4
	 LCAdJSF8nq0N+/dBe1jh6JjJB6svJLi0/C+wjzUYSMHcU8BPgmq438ucYsYo0+MaYY
	 AYYSIX89DroNTTS0Er6me96gAAi9tSxBiuBhMYJAjtN1uw6yJGT5G5gmtbCKre+S5F
	 lJkA8jCC+jCEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CFAAF57354;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Thu, 24 Dec 2026 04:38:04 +0000
Subject: [PATCH v5 4/4] mmc: block: Reset card before final CQE recovery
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
Message-Id: <20261224-cqe-recovery-fix-v5-4-ff13d46fb4b3@chromium.org>
References: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
In-Reply-To: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798087094; l=7414;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=mF41BDLkepnYUxyv8Q2D96v1lPWN0DQ5x7JHvPKMzS8=;
 b=IYXnPFSFOONYRL4wOeApeUnblj8BXoAoLOHuzrUQYpPO9xKNc+7QE1oDWOfmtsOOYdHk1zMiE
 gPp//UkvKymD9HCBGSRf5sdB5eWRca+dKt+187a4h2zWjDUA1Whf54F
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

To preserve flush durability across all CQE hosts (including hosts
without MMC_CAP2_CQE_DCMD where REQ_OP_FLUSH is MMC_ISSUE_SYNC, bounced
flushes, and previously acknowledged writes sitting in the volatile
cache), exclude DCMD requests (mrq->data == NULL) and call
mmc_flush_cache(host) before a speculative retry reset, skipping the
reset if flushing fails. Otherwise _mmc_hw_reset(), which ignores
_mmc_flush_cache() errors, could silently discard dirty volatile write
cache and allow a subsequent REQ_OP_FLUSH to complete with BLK_STS_OK.

Pass an explicit in_recovery flag to mmc_blk_cqe_complete_rq() so
softirq completions via mmc_blk_mq_complete() do not race with
mq->in_recovery or mq->cqe_reset_needed toggled by recovery work.

Keep mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY) after
mmc_blk_reset() so mandatory resets on mmc_cqe_recovery() errors are
never blocked with -EEXIST and softirq completions never race with
synchronous erase paths on md->reset_done. Throttle speculative retry
resets separately via mq->cqe_reset_done and a generation counter
(cqe_reset_gen, stamped onto each mmc_queue_req under mq->lock at
dispatch and copied before ending or requeuing the request) so reset
throttling is preserved until a post-reset CQE request succeeds, without
stale pre-recovery softirq completions clearing it or normal completions
dirtying md's read-mostly cacheline.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/block.c | 40 +++++++++++++++++++++++++++++++++-------
 drivers/mmc/core/queue.c |  1 +
 drivers/mmc/core/queue.h |  4 ++++
 3 files changed, 38 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index a02bb2fee..8d5893d6d 100644
--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1522,13 +1522,15 @@ static void mmc_blk_data_prep(struct mmc_queue *mq, struct mmc_queue_req *mqrq,
 
 #define MMC_CQE_RETRIES 2
 
-static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
+static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req,
+				    bool in_recovery)
 {
 	struct mmc_queue_req *mqrq = req_to_mmc_queue_req(req);
 	struct mmc_request *mrq = &mqrq->brq.mrq;
 	struct request_queue *q = req->q;
 	struct mmc_host *host = mq->card->host;
 	enum mmc_issue_type issue_type = mmc_issue_type(mq, req);
+	u32 reset_gen = mqrq->cqe_reset_gen;
 	unsigned long flags;
 	bool put_card;
 	int err;
@@ -1545,6 +1547,9 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 	if (err) {
 		if (mqrq->retries++ < MMC_CQE_RETRIES) {
 			mqrq->flags |= MQRQ_XFER_SINGLE_BLOCK;
+			if (in_recovery && !host->hsq_enabled && mrq->data &&
+			    mqrq->retries == MMC_CQE_RETRIES)
+				mq->cqe_reset_needed = true;
 			blk_mq_requeue_request(req, true);
 		} else {
 			blk_mq_end_request(req, BLK_STS_IOERR);
@@ -1554,7 +1559,7 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 			blk_mq_requeue_request(req, true);
 		else
 			__blk_mq_end_request(req, BLK_STS_OK);
-	} else if (mq->in_recovery) {
+	} else if (in_recovery) {
 		blk_mq_requeue_request(req, true);
 	} else {
 		blk_mq_end_request(req, BLK_STS_OK);
@@ -1562,6 +1567,11 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 
 	spin_lock_irqsave(&mq->lock, flags);
 
+	if (unlikely(mq->cqe_reset_done) && !in_recovery && !err &&
+	    !mq->recovery_needed && !host->hsq_enabled &&
+	    reset_gen == mq->cqe_reset_gen)
+		mq->cqe_reset_done = false;
+
 	mq->in_flight[issue_type] -= 1;
 
 	put_card = (mmc_tot_in_flight(mq) == 0);
@@ -1581,14 +1591,30 @@ void mmc_blk_cqe_recovery(struct mmc_queue *mq)
 {
 	struct mmc_card *card = mq->card;
 	struct mmc_host *host = card->host;
+	bool retry_reset, reset_done;
 	int err;
 
 	pr_debug("%s: CQE recovery start\n", mmc_hostname(host));
 
+	spin_lock_irq(&mq->lock);
+	reset_done = mq->cqe_reset_done;
+	spin_unlock_irq(&mq->lock);
+
 	err = mmc_cqe_recovery(host);
-	if (err)
+	retry_reset = !err && mq->cqe_reset_needed && !reset_done;
+	mq->cqe_reset_needed = false;
+
+	if (retry_reset && mmc_flush_cache(host))
+		retry_reset = false;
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
@@ -1606,7 +1632,7 @@ static void mmc_blk_cqe_req_done(struct mmc_request *mrq)
 	 * completion path cannot be used during recovery.
 	 */
 	if (mq->in_recovery)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, true);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		blk_mq_complete_request(req);
 }
@@ -2080,7 +2106,7 @@ static void mmc_blk_hsq_req_done(struct mmc_request *mrq)
 	 * completion path cannot be used during recovery.
 	 */
 	if (mq->in_recovery)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, true);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		blk_mq_complete_request(req);
 }
@@ -2091,7 +2117,7 @@ void mmc_blk_mq_complete(struct request *req)
 	struct mmc_host *host = mq->card->host;
 
 	if (host->cqe_enabled)
-		mmc_blk_cqe_complete_rq(mq, req);
+		mmc_blk_cqe_complete_rq(mq, req, false);
 	else if (likely(!blk_should_fake_timeout(req->q)))
 		mmc_blk_mq_complete_rq(mq, req);
 }
diff --git a/drivers/mmc/core/queue.c b/drivers/mmc/core/queue.c
index 6391af145..cca42a608 100644
--- a/drivers/mmc/core/queue.c
+++ b/drivers/mmc/core/queue.c
@@ -300,6 +300,7 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 	mq->busy = true;
 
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


