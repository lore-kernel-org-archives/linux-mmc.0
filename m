Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001399;
	b=RhlOV7YX2E62POhJmJCEDA7mxaF2UGJCQ1Q1V0w9rMkqOc57oe6td6UMeNITlYbE228X
	 6kSXriSP8m815dnK2A/SabYwFf/hxwCufpjdmSJZpDi7dC3Hc4qEvwjCp1qeVtCt1UfnX
	 HJWFfPizOiHS44/yycAK8p4Srrrpa+UzUELtdLIV+by2KfgCXD1GOFe2VHe45Bi0NZVRg
	 oT3lr8wRphAt1+pJ8bVdL9J7yTbzBbss/g4oId3ZBXglfpnw8oEBeZu0tB4q8uv2nUB72
	 w32v9GFK5buBLOe4OuCyJSSCP2axK48znlI6C7aiUSsd1513PLS/l7exInzn8Jx/g4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zpMG3sw0wJNAVD4d6jL9dHKHZAw9BFTV6kg5p7NUItI=;
	b=At4QRItHZvy3ZO7LfL9t3vTfnWUFEvT97REm+kgNELEcdTXf0HMc17yDZwpIGel/b+HM
	 sEqFSKKAngYRA2eOzTCxgbGOt8VJuu8FQXEz1d9ox4usqEM318C6KgLiGfRsA6NA1sEhF
	 dlixpxXOidquBAytYjDmDK6URp+swycVbHrvsFec1E5gJSP7JGsuyXf2kycz1LVCMOKqv
	 K5Tbtr8UpuwLSjgbIAYdncAL2jLJ6obfnbH4bcO1ZLCpHg74rDb/exxV0yhcFBrxoQ0T8
	 tINck0DASK4zLvUL1FTpWRSEnyb4TIWvjxnrQ2JGexrGemLAfKexyeUl45OSb00Ka2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LhUje1fQ;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90918606A32C;
	Mon, 30 Nov 2026 01:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90918606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LhUje1fQ
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jd5hQ0kY3z1XM5kD;
	Mon, 30 Nov 2026 01:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1796001394; x=1798593395; bh=zpMG3sw0wJNAVD4d6jL9dHKHZAw9BFTV6kg
	5p7NUItI=; b=LhUje1fQN3hXYf+5RkJmh4A7JxWe11QyjaBCoJYLwqZSlBXvxTm
	KhttyEjL4p5QAbRaR5GDMkRxGgT5Wp0gRWSeAZs81FCkxVtbRbnJsuhFmc5a2Dj4
	t6MlVtEzlyMM4duPgnpIoja2V3UzrRu2k0wZpPa4NCQKfvy2XQ3xn/6sz2ZRCoGq
	kyzS0bSQRkycQcZf9YBOZ7tGRJ4vncFRGkhWBre3JH8FUzOpHW/VwG+e+oFkosth
	Hv9vmlG6K2zAsgoYb6Xxc2pEXjkHg3BdE0Tnb7jNz/tvBT6Ov3MEd0NJLOrdenDz
	oXU5PUt5xEW5l/NQUKyI6fnZUkPWlf8J2Yw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3vNGISb7ISHq; Mon, 30 Nov 2026 01:16:34 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jd5hL0kbmz1XM4Tn;
	Mon, 30 Nov 2026 01:16:34 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	Adrian Hunter <adrian.hunter@intel.com>,
	=?UTF-8?q?Christian=20L=C3=B6hle?= <CLoehle@hyperstone.com>,
	linux-kernel@vger.kernel.org,
	Bart Van Assche <bvanassche@acm.org>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: block: Wait for idle before switching partitions
Date: Sun, 29 Nov 2026 17:16:26 -0800
Message-ID: <85c8400d176c270b7d1be7e94610436bf551c97e.1796001386.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

mmc_blk_mq_issue_rq() calls mmc_blk_part_switch() before it waits for
the previous request. That is safe as long as part_curr matches the
partition of the request queue since no command is sent in that case.

Since commit 406e14808ee6 ("mmc: block: Remove error check of hw_reset
on reset") mmc_blk_reset() sets part_curr to MMC_BLK_PART_INVALID if
resetting the card failed. From then on every request submitted to the
same queue sends CMD6 from mmc_blk_part_switch() while the previous
request may still be in flight or while the mmc_complete work is still
running error recovery for it. Two contexts then use the host at the
same time, sdhci_send_command() overwrites host->cmd, the completion of
the overwritten command is lost and its submitter sleeps forever in
mmc_wait_for_req_done(). This has been observed with kernel v5.15.167:

  WARNING: drivers/mmc/host/sdhci.c:1612 sdhci_send_command+0x7b0/0xf0c
  Workqueue: kblockd blk_mq_run_work_fn
   sdhci_send_command
   sdhci_send_command_retry
   sdhci_request
   mmc_start_request
   mmc_wait_for_req
   mmc_wait_for_cmd
   __mmc_switch
   mmc_switch
   mmc_blk_mq_issue_rq
   mmc_mq_queue_rq
  [ ... ]
  INFO: task kworker/0:2H:8115 blocked for more than 122 seconds.
  Workqueue: mmc_complete mmc_blk_mq_complete_work
   wait_for_completion
   mmc_wait_for_req_done
   mmc_wait_for_cmd
   mmc_blk_fix_state
   mmc_blk_mq_rw_recovery
   mmc_blk_mq_poll_completion
   mmc_blk_mq_complete_work
  Kernel panic - not syncing: hung_task: blocked tasks

mmc_blk_reset() also modifies part_curr if resetting the card succeeded:
it sets part_curr to the main partition before switching back to the
partition of the request queue. Hence the same race can happen briefly
for request queues of other partitions, e.g. boot partitions. That
variant has existed since commit 81196976ed94 ("mmc: block: Add blk-mq
support").

Fix this by waiting until the previous request has been completed,
including its error recovery, before switching partitions. Only do this
if a partition switch is required such that the hot path is unaffected.

Note: part_curr is read without holding a lock. If error recovery
modifies part_curr after the new check and before mmc_blk_part_switch()
reads it again, CMD6 is still sent while error recovery is in progress.
Leave that narrow window open since closing it requires waiting
unconditionally, which would slow down the hot path.

Fixes: 406e14808ee6 ("mmc: block: Remove error check of hw_reset on reset=
")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/mmc/core/block.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
index a02bb2fee874..726815a7b527 100644
--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -2353,8 +2353,24 @@ enum mmc_issued mmc_blk_mq_issue_rq(struct mmc_que=
ue *mq, struct request *req)
 	struct mmc_blk_data *md =3D mq->blkdata;
 	struct mmc_card *card =3D md->queue.card;
 	struct mmc_host *host =3D card->host;
+	struct mmc_blk_data *main_md =3D dev_get_drvdata(&card->dev);
 	int ret;
=20
+	/*
+	 * mmc_blk_reset() sets part_curr to MMC_BLK_PART_INVALID if resetting
+	 * the card failed and to the main partition if resetting the card
+	 * succeeded. In both cases part_curr may differ from the partition of
+	 * this queue and the partition switch below sends CMD6 to the card.
+	 * Wait until the previous request has completed and its error recovery
+	 * has finished before doing so, since the host can only process one
+	 * request at a time.
+	 */
+	if (unlikely(main_md->part_curr !=3D md->part_type)) {
+		ret =3D mmc_blk_wait_for_idle(mq, host);
+		if (ret)
+			return MMC_REQ_BUSY;
+	}
+
 	ret =3D mmc_blk_part_switch(card, md->part_type);
 	if (ret)
 		return MMC_REQ_FAILED_TO_START;
