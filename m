Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087097;
	b=ojNRKB6SLdd7jSDRaKIsa6LPPnMjJMHRTydr4UeOnsA0ojVktMN/mj6hTXvqcLIBGp9F
	 uWBHn/rTr3GBw1jNzKlblvC8cstdZ+o30PJdwq7gpgXoqulxfpQy77yj2kxOoIBD/HeDc
	 WxQJIwDGZEEX18MADCBisl/xfiOiXmqZFkd0rXGPg+Hd+/9/zZNxoF+EIMt6V4rslBYdf
	 28xchikv+OEY3KW9AZ0yTv35rEiTGyC/00bu29O84qKUyHm4CrN3vFn7v09zn26dTJA2/
	 +XkzfWWGW9hBouZ+IxcW+Dza7VYSZwyQZiEpOJ8aor5LO/9qoBvIz3dum7MvfIOmgdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i6QZSTq2dwX8aGbUJUeBBydbnyZN6RTB7n1pV7W2GPI=;
	b=C1J5QzeJ4yrzpkFZlUUnyMK3CoruaDyZSGpN/GeV2TY8/c/aLxxBnHztvk7jAwqQ4e9v
	 R5epp47W82YVwgVBDzob0rECfO4cGp1UXpQP4WXFlXYSo/2eZpxjdfTfRXCQu8rbDamM1
	 njc4NKqoFtJm0Nq30bje1/O+xP9cwWHQ90Zf9h/dIcX57qRuaEPysKXJgMogduMsV/cAC
	 uni3ocgH8SOkrSaOJB9laf7I2H7/yVKbZ0hp9MbuX7TT866qEDsWtv594tKKnlyHlfjdu
	 YMGmHtY3CrgYnAa/ld9aTgFz05TvdrF/hbYqYrEtxEggFVKHfV4STjL78m/NnVXrPKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKJ6aUMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D21606A336;
	Thu, 24 Dec 2026 04:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKJ6aUMz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798087097;
	b=ZTLqWQvPAEh+dFkvX0UGjUYKjKmni05jU36I4UcWyDWNvouXCIWruwlS1XiFUepapKqX
	 jF2Q7S4qv5E3hvY+pWC8FSvWNSnJmsUbAwuKuTvCaaQRYGYNPLM9dVxFgPxJ8tT4ZxhDC
	 cuBD3hlCxbRPuodNN35tu1WxqbQG40vhDzieZ1JjPzlk58p83++u8RXJbMADP+OFveHHm
	 MSPkVZU80N9bPfJAdLm2JeenUvoK+drgGGcJ3sammu5vJbJ2/OlycmeP0R0z4FGJ03/VA
	 f9q3Cl2AKMThV0v//UrTfDSoKi++Xt7kqfILtNCkSLHedPGf3qR3XCrx/b5PYi9tk4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798087097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i6QZSTq2dwX8aGbUJUeBBydbnyZN6RTB7n1pV7W2GPI=;
	b=ScZYOB06633ugLf3HIgFxcXZ+oHf71/sgrAai+TX2Ulyud1RJ6VrC58Ry+przHG6h0vP
	 XtUWKud/jN6+6sWk48HAtKrJuxAjJIeIjNdL+PnuvCr6daAK34hfmGdBaVsS3m9WMej0U
	 81y8gg7ithxLzkCm2zlyXIVLLl7+JJFQcj4oH4f5UAWyqs5CmWnHQZktiJto1lXvSuO1q
	 qXuxa3Pz8vHn+CxBXDp/rZzdjm/OOgAsLoWGvUOmEm51VUW4ielbBvYoD9idG/Kr32Qyt
	 KeCx+EMV7+nzgDpdofnrrgUOZmm71ZfVEkMdXSkCEHceVe7CN/U1juiAb8Jm4mgZDuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4A131F000DB;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087097;
	bh=i6QZSTq2dwX8aGbUJUeBBydbnyZN6RTB7n1pV7W2GPI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DKJ6aUMz/5M9OtGed0x7LS2EP7s4riKxEDlTlkE39qmLGuf4VjcH8OqGrWua9LviP
	 lypQ2Bo4gc9XBhchiMXw5yF7iHWrNBMOS0CbSI5kbriXXHStF7Paj+/44fILp6icyX
	 +0Fbwy4ZJc7S/zLq4S7FwoftsJT+WOrQjk+2JXaiap6WAQ2L8gN5wjFeX7PLwh75v9
	 oX5sEQJgkb84rOLmY55D3sxaeIQ6zhE6mw9UMIpMnPvUTmG7Nf7DZ/vJKLvKOE7Wd1
	 IlYPiqm+/MVOwEfIFi02FvRXh1VOljhWyugrUZ1kBkJ+q+0kWZEQO1guyRBHNH2Cx2
	 0M2T7ZnngOyJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 564725734C;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Thu, 24 Dec 2026 04:38:02 +0000
Subject: [PATCH v5 2/4] mmc: queue: Wait for in-flight queue_rq before CQE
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
Message-Id: <20261224-cqe-recovery-fix-v5-2-ff13d46fb4b3@chromium.org>
References: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
In-Reply-To: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798087094; l=2801;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=/+OkIsk56CsGiFhVyBPvY3JSODXZElttIA1pPwIYq2o=;
 b=Ia8/pJBlFyWCsuQf/VdpwKTBR63bArjKJf6+c1hasw3vn/P5NZQLjImskBdh/yQl60bacFTMa
 /SKPnS8ZqlWCbouA0FE+PEfs9FzFDHnpsaXDNVwrBPzyhez8NhOANQh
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
 drivers/mmc/core/queue.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/core/queue.c b/drivers/mmc/core/queue.c
index 5d187e063..6391af145 100644
--- a/drivers/mmc/core/queue.c
+++ b/drivers/mmc/core/queue.c
@@ -140,6 +140,12 @@ static void mmc_mq_recovery_handler(struct work_struct *work)
 	struct request_queue *q = mq->queue;
 	struct mmc_host *host = mq->card->host;
 
+	/* Let an in-progress mmc_mq_queue_rq() finish */
+	if (host->cqe_enabled && !host->hsq_enabled) {
+		/* Pairs with smp_store_release() in mmc_mq_queue_rq() */
+		wait_event(mq->wait, !smp_load_acquire(&mq->busy));
+	}
+
 	mmc_get_card(mq->card, &mq->ctx);
 
 	mq->in_recovery = true;
@@ -335,12 +341,22 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
 		mq->in_flight[issue_type] -= 1;
 		if (mmc_tot_in_flight(mq) == 0)
 			put_card = true;
-		mq->busy = false;
+		/* Pairs with smp_load_acquire() in mmc_mq_recovery_handler() */
+		smp_store_release(&mq->busy, false);
 		spin_unlock_irq(&mq->lock);
 		if (put_card)
 			mmc_put_card(card, &mq->ctx);
 	} else {
-		WRITE_ONCE(mq->busy, false);
+		/* Pairs with smp_load_acquire() in mmc_mq_recovery_handler() */
+		smp_store_release(&mq->busy, false);
+	}
+
+	if (host->cqe_enabled && !host->hsq_enabled) {
+		/* Pairs with wait_event() in mmc_mq_recovery_handler() */
+		smp_mb();
+		/* Recovery may be waiting for mq->busy to clear */
+		if (unlikely(READ_ONCE(mq->recovery_needed)))
+			wake_up(&mq->wait);
 	}
 
 	return ret;

-- 
2.98.0.rc2.307.g244b56dba8-goog


