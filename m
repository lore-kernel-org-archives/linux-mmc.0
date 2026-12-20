Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797737151;
	b=XhhKO5lUQafFGUcHzWvW+PePNL/NzCV3AgO7cpPS6fy5WEyBodr/hzmjJPuSshaH546R
	 vD7zl3zFJ62S2HVUEGljX3J8NFPtaffxZuJUCyrD7+rfzhiUjfs4qhq6NG2MRlW3JMrNr
	 HN/Du7dwPKmXPVn3PRAvJx2+Qj8neOeQQeDk+AcLgRUgbx2euymg1wKfA0i9pZcxu/LM5
	 Wh3VUUt3VYjgPVYNBs/e1ppmEnG0mSFc4So1ZZXnhUAGUeeUXMkCrJXPzIqlX0Tt6D/V4
	 u3InMv/jMyTodhF4jOJOu53N6h2aQUKrJnlytgXi3jJlLJhuFuDBWbrPcqeN2vtIs9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737151;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wOMvKsIPTqFNlXNH/Rxj73OMEXczN+ZS3ZMwaM1RZY4=;
	b=o1k5iH6lJ0lkBvEbzrC9/zDMfWre8UGCcfXfAL6+0jckJ6Pc8lZ/w+YOGKq9afKr8HSP
	 n4+7rRzCrY96+jtU/Q//xZHDPpwX2U9QTPpmvS2Gdf1vwxYcXqXRdhEJSaPy2ldXKLR0Q
	 Tfr5VrpVB7e/QQ/i9X79cxtcRCvddZhe3bxVgfnhKrjRYDP+NCJgK4rFTQJIJRvp6C991
	 k4mWvNYncMtK+V5fqkh1PmOHfN4NARwz5F6GRF4snq+oN/cWwVs5oisdR0FyE6r2RA6SF
	 r3f+sCpCgWDTu2vgQyxbdfloMgoQZSiFofTInd7g+Xd7dklH4yxz+Y5bvEFh6gM1dVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5uldwbo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48578606A338;
	Sun, 20 Dec 2026 03:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e5uldwbo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797737151;
	b=nPOV2LMxHstP3e2jaAn+7joYZnyPXpkKEgJtGE9NTE38UsRRxZa6G0PQnp5aR3dYprwj
	 HYpTxSA+a10HMay1B/gMbTvZfnPlWUZ2MHR4V7nhud4I1dLdboDA9+YfSkuKUlueadYmf
	 TKLoTD6m+H1jNBCxuejjK0jBBDr1F39ZBsi/QwH72GPhWJvJSN2vviy/XHtnVUC8qkFJv
	 QD7IUkc3PL6R0TXp3iFD6v6NpeLdhXLJ1mZDqph2sgw3o4MG7ttbmRbIlqC/cw5mX7dno
	 F+Evb8hfoAdC8czmYTa2RWiuBpvkbfzygW81xyQ/3Ycg8mmZtyUdjageGpe161eLjFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797737151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wOMvKsIPTqFNlXNH/Rxj73OMEXczN+ZS3ZMwaM1RZY4=;
	b=h+5d0G9QIbbNFLLtkvJksnbzLAp+R3IaD7aOm5dM4/aICcWFU0fQcHXdVsVhfxVuQi4f
	 pX5vEXY9lKAF8iTwwnF28nMJban0WBAZzMsb+pDNBqd35DWZyN2KcilYQRk0xfQi8sZvl
	 CxeRIK3bzJJrqKOlIMHP/7c0sLNPwMnYt8CltWrfRvfxZ8rRA5WbqWGpU3OXh73NVcX5l
	 16ANaKGQLigUs/uq4KIIlCerR7f8LxAdzRclMKxsnmrD5e4R21riwzMN0bY+Eb1ouq9xY
	 f5E9vGcPfqDBsGRf61LB6kc6VaJAGw99kFCcPCl/vGNTibT71ITtVvn+BMyuEncptjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D4381F000DB;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737151;
	bh=wOMvKsIPTqFNlXNH/Rxj73OMEXczN+ZS3ZMwaM1RZY4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e5uldwboiAjdXe7jQz2b+MfEcu2qyH4+vIMN8kxXReBLxD8ApQYEPYFJHBf8+hxj3
	 B+Wu71yJsQT5CP9AWmgbEKqlilrklEUa2NBu7uHM0ei9YTG2ZwkUx1HmOO/aknFeoA
	 sfcGJmjCwq5YBFAbdQdT92jV5iY6SGhwSxZHE5pdeRwa8y7zfhkAz8C+oJ3cwShjQT
	 XCeGEpxww2VK1+3qCt8zpv4/jPtEHRLowQRazmh6YsldS3SnogxKIb1SAhj55yxQX3
	 7Da0Eb1SxMmfMCuCiqDIN834FRLWbyqQDtksEKOINMkyJqrLCTsorcgNFMFRZohars
	 GglFPXIc+oM3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0584F55ACC;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Sun, 20 Dec 2026 03:25:44 +0000
Subject: [PATCH v4 2/4] mmc: queue: Wait for in-flight queue_rq before CQE
 recovery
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
Message-Id: <20261220-cqe-recovery-fix-v4-2-2515595659a4@chromium.org>
References: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
In-Reply-To: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797737146; l=4370;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=jkdr1wDJpkTBbFKFI8CLAOxlsuHAbAXRosLTq0jcUUE=;
 b=joUEGuH020QT5iE04mDhu8cu48sox3pdCL6/eNgx3yrOrIMJGnAzU/38AGcuwRaYIetw4iYTO
 mNQF02WBLa8CZwW1qInjxLkfaaUT7AtTe3kwWB1Njv1fA8EVk6DnuqW
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org
Content-Transfer-Encoding: 7bit

From: Athira Palliprath <palliprath@chromium.org>

Because mmc_mq_queue_rq() runs in preemptible context (BLK_MQ_F_BLOCKING)
after releasing mq->lock with mq->busy set, and mmc_mq_recovery_handler()
claims the card with the shared &mq->ctx without waiting for mq->busy to
clear, an already-in-progress mmc_mq_queue_rq() can run concurrently with
mmc_blk_cqe_recovery().

In that window, a preempted cqhci_request() can re-enable CQHCI, unhalt
CQHCI_CTL, or even ring CQHCI_TDBR once cqhci_recovery_finish() clears
recovery_halt while mmc_cqe_recovery() or mmc_blk_reset() is still using
the bus.

Wait for mq->busy to clear in mmc_mq_recovery_handler() on the CQE path
before claiming the card and starting recovery, and wake mq->wait when
mmc_mq_queue_rq() clears mq->busy while recovery_needed is set. Any CQE
request or cqhci_wait_for_idle() already in flight is guaranteed to
return -EBUSY promptly because recovery_halt is set and wait_queue is
woken before recovery_work is scheduled, and mq->recovery_needed blocks
any new mmc_mq_queue_rq() from setting mq->busy until recovery finishes.

Fixes: 1e8e55b67030 ("mmc: block: Add CQE support")
Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/queue.c | 37 +++++++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/mmc/core/queue.c b/drivers/mmc/core/queue.c
index 5d187e063..451e1c701 100644
--- a/drivers/mmc/core/queue.c
+++ b/drivers/mmc/core/queue.c
@@ -73,7 +73,7 @@ enum mmc_issue_type mmc_issue_type(struct mmc_queue *mq, struct request *req)
 static void __mmc_cqe_recovery_notifier(struct mmc_queue *mq)
 {
 	if (!mq->recovery_needed) {
-		mq->recovery_needed = true;
+		WRITE_ONCE(mq->recovery_needed, true);
 		schedule_work(&mq->recovery_work);
 	}
 }
@@ -140,6 +140,15 @@ static void mmc_mq_recovery_handler(struct work_struct *work)
 	struct request_queue *q = mq->queue;
 	struct mmc_host *host = mq->card->host;
 
+	if (host->cqe_enabled && !host->hsq_enabled) {
+		/*
+		 * Wait for any in-progress mmc_mq_queue_rq() to finish so
+		 * cqe_request() cannot race with CQE recovery or card reset.
+		 * Pairs with smp_store_release() in mmc_mq_queue_rq().
+		 */
+		wait_event(mq->wait, !smp_load_acquire(&mq->busy));
+	}
+
 	mmc_get_card(mq->card, &mq->ctx);
 
 	mq->in_recovery = true;
@@ -152,7 +161,7 @@ static void mmc_mq_recovery_handler(struct work_struct *work)
 	mq->in_recovery = false;
 
 	spin_lock_irq(&mq->lock);
-	mq->recovery_needed = false;
+	WRITE_ONCE(mq->recovery_needed, false);
 	spin_unlock_irq(&mq->lock);
 
 	if (host->hsq_enabled)
@@ -259,7 +268,7 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 
 	spin_lock_irq(&mq->lock);
 
-	if (mq->recovery_needed || mq->busy) {
+	if (mq->recovery_needed || READ_ONCE(mq->busy)) {
 		spin_unlock_irq(&mq->lock);
 		return BLK_STS_RESOURCE;
 	}
@@ -291,7 +300,7 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 	}
 
 	/* Parallel dispatch of requests is not supported at the moment */
-	mq->busy = true;
+	WRITE_ONCE(mq->busy, true);
 
 	mq->in_flight[issue_type] += 1;
 	get_card = (mmc_tot_in_flight(mq) == 1);
@@ -330,17 +339,33 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 
 	if (issued != MMC_REQ_STARTED) {
 		bool put_card = false;
+		bool wake;
 
 		spin_lock_irq(&mq->lock);
 		mq->in_flight[issue_type] -= 1;
 		if (mmc_tot_in_flight(mq) == 0)
 			put_card = true;
-		mq->busy = false;
+		/* Pairs with smp_load_acquire() in mmc_mq_recovery_handler() */
+		smp_store_release(&mq->busy, false);
+		wake = mq->recovery_needed;
 		spin_unlock_irq(&mq->lock);
+		if (unlikely(wake) && host->cqe_enabled && !host->hsq_enabled)
+			wake_up_all(&mq->wait);
 		if (put_card)
 			mmc_put_card(card, &mq->ctx);
 	} else {
-		WRITE_ONCE(mq->busy, false);
+		/* Pairs with smp_load_acquire() in mmc_mq_recovery_handler() */
+		smp_store_release(&mq->busy, false);
+		if (host->cqe_enabled && !host->hsq_enabled) {
+			/*
+			 * Ensure mq->busy is cleared before reading
+			 * mq->recovery_needed, pairing with wait_event() in
+			 * mmc_mq_recovery_handler().
+			 */
+			smp_mb();
+			if (unlikely(READ_ONCE(mq->recovery_needed)))
+				wake_up_all(&mq->wait);
+		}
 	}
 
 	return ret;

-- 
2.98.0.rc2.307.g244b56dba8-goog


