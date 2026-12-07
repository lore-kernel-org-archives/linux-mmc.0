Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637335;
	b=JsOXx2BKz0wpiHeIioXLUv2DTEqxjjAX4ReL3i0/lIAbXnF62vYfh9zNUraZCpybTcXD
	 EYgenIt0yjfLwe+g2r8F0i3TStCWhiFjMATAm8atEsDwtoqqVFphHuz0BeRtwlJuFk2qF
	 khmkjynP7NK3ZaAbOB9FLHnw//pnKWsVQeFcUGTqh7S2ikWE3/CgYEAENY0/rmbl4EwaA
	 Xf0Rev9jr01rvDkDCV3Jh8bi0O1BWVvIuDX6DC9XRSBFmDfhwP4tNI0IkzyP3lQe7L7Dc
	 PTwLk43Ra9zU5h862ClM4tXQxUv4srRL8P8Bu+/EcDZAtzpSVlZjZ+L/DP1CbeEzx7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wcD8aSLf3U42ZByHIJf2pif2ZSxuPbjZY+HKhC0rveU=;
	b=nv241db+c2TSLger3lQ4My7iPpd6uNM0oFVuR2WdO6QYurGhdo5aF+ohiRs+InbLvMBc
	 ciIbZCUEzmYJBBwtuSzvHwZp6gAwxu0tQXn8nKOr0YBdakBehOWFp42Kz41LMHgkv0dVX
	 guGj/EQleJcxvxlZeyXnFsE5E8/QxfyHLS/jDUkQ+EBq13rDq8rFF1JDrZ3cpkLtApIBi
	 bSQMJzrPzbQlN3s3AOn9aj5U/6A0T9opzUrwZgI0NSwV16oRjVOItapki322fWDvIazZ2
	 7MxnhHMz4uMba1bCRhkH52KGghx3FjPO0cMprc9bfY5OOqNXeVeLCYqKXaoFLj9NFJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IO6aL2O9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFA3606A332;
	Mon,  7 Dec 2026 09:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IO6aL2O9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637335;
	b=VGBLNy/XzcTQ5x6i3ZoFBOsDDxuWttOGJ2RnOEVXLB69cJ3AcPN94/JxjAFkP8+GBORa
	 5cPEr03h11c0gJKdSSzafESduzHosmF+vZ58LqoEK2lFGkyVtIA8qeDN9zhvirXUM0rxF
	 PRdFCn+/s9DzMczQ0Ikk5UXZR6de8zic2oC79gSCBO4vnMF1f4Kel5kj+5ibfgAcHjTLE
	 5P2uyExtMJMN+o/0cY7BIV0cGGcaQIcO+1VNo5WqbeS3pKTOdqLQXWDYqjH7hJtssTUuF
	 2+3ctUWAs17R8/mmKmPUO1Ff9F1xy/36o9148AnkSBdA6jNIEj6MPmvZ9uOPeyZDftw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wcD8aSLf3U42ZByHIJf2pif2ZSxuPbjZY+HKhC0rveU=;
	b=HsZPVOs8Vty5DaXDOSP1OJErPkq556tC2oGDQIv7a+ZzY8c+prLBZsvCTy7Mwc7Ssira
	 wbA3TsjrVCP50iNINpBb+kM6rE6dPXXSVtitPK1rKqzmHBr2Pb6jt44NZdaeDpDAovVMj
	 cNXFvdPLA6NRe3v/BJVhZcEjEzhm2bDoAXJG2FTWF5Hkk3BBKBOQwiZoE9bCrSHuakika
	 68TAt1aHYqe0PMeEXch3qK1WTT/wm6JPODBFx3pXjrk/DQKStsx4AUpx79sJjSzwLx7/2
	 kZXJzAKQV9j6B1QPdoICA8omFrU8PCwJTax0vtYBPY9hm8Dq3V/miBKE3EzDXt1FJng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4D561F0093B;
	Mon,  7 Dec 2026 09:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637335;
	bh=wcD8aSLf3U42ZByHIJf2pif2ZSxuPbjZY+HKhC0rveU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IO6aL2O9XkG/759E8iAZ6gbVepSmrmaVTsbwJkfdYMsrZIBCe5hKs0ATqgNLLIEKs
	 EoJRMBlO35zDgxe0db05KdEz4uREYmT91v3YSpBGGzX3IB9LQM9TWEhb85Tfr9+qj5
	 D6KwreIyNZXQmoC49gNLsHFOWk2RDNKh0VIeeYHyoXce4uS/DDR4iOW93WfXiusdol
	 mAKCRZEXPNCyt/eS0hnBDagpDL4wXj5D5sAys2gLuYdOzobTp0sO4TZI+zbkIkWoZi
	 N+MNevUl9Ji+CnjoA4l1t9d35SfvwK5QbDX+Uv7YWyoy74wbeVWxYeWcO+NBMOmz1Y
	 CbssC+iJWDJ8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42ACF50C39;
	Mon,  7 Dec 2026 09:55:34 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Mon, 07 Dec 2026 09:55:31 +0000
Subject: [PATCH v2 3/3] mmc: block: Reset card before final CQE recovery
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
Message-Id: <20261207-cqe-recovery-fix-v2-3-e5fe843058aa@chromium.org>
References: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
In-Reply-To: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637331; l=2108;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=TssmgbBHFGGCOeX6x94hK+tlLVj/MbKuxJl50m/eUL0=;
 b=mHomIGvL4syEDFjZLsFI0ehHBo6lQJQC7jNxyikF5Ao6pSzBVq29VLMV2TjeCwSChJZK3F+Ea
 pCbh6/1OzVxC6T+qf4QonFmb4oOwSJ1U70tYTC4ZqXNBWBGjLzHEvVQ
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
request is requeued for its final retry during CQE recovery, so
mmc_blk_cqe_recovery() executes mmc_blk_reset() before dispatching the
last attempt.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/core/block.c | 6 +++++-
 drivers/mmc/core/queue.h | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index a02bb2fee..f6efec29a 100644
--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1545,6 +1545,8 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
 	if (err) {
 		if (mqrq->retries++ < MMC_CQE_RETRIES) {
 			mqrq->flags |= MQRQ_XFER_SINGLE_BLOCK;
+			if (mq->in_recovery && mqrq->retries == MMC_CQE_RETRIES)
+				mq->cqe_reset_needed = true;
 			blk_mq_requeue_request(req, true);
 		} else {
 			blk_mq_end_request(req, BLK_STS_IOERR);
@@ -1586,8 +1588,10 @@ void mmc_blk_cqe_recovery(struct mmc_queue *mq)
 	pr_debug("%s: CQE recovery start\n", mmc_hostname(host));
 
 	err = mmc_cqe_recovery(host);
-	if (err)
+	if (err || mq->cqe_reset_needed) {
+		mq->cqe_reset_needed = false;
 		mmc_blk_reset(mq->blkdata, host, MMC_BLK_CQE_RECOVERY);
+	}
 	mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY);
 
 	pr_debug("%s: CQE recovery done\n", mmc_hostname(host));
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
2.56.1.915.g69d5ec7298-goog


