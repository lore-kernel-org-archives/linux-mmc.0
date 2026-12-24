Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798087097;
	b=xUiQ9V191iUp5UVixWzboNA9wb4X/gi0X9tc/poF+VVd4c5gZAbYJly/kD35QOIVLEFT
	 iqHqJf7TvjAwZ7g105OYtnyON81q4NeJTfDKU8LpYIqOc8+GYLN2BVeGwpU4O2+MayvKG
	 R9wnPj5UbcESkRC/kKQYQCaNpMKInFqCySLC6kvHhLLdmcGGEiTFWNl36/CE0j7TN7kzw
	 ezbhf2yFrJyI33tnmFxKrrvFR0F9pzrbtfwIotzIjcizPV1FfJpH8bLO9WIXC2nEjmqqu
	 miPwOZ+hzTxGUAh8Xy/PSBgs2vxCFVVTVDkcgD6K0lk6rq4Lzvehfvkz54bZwNedfAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	b=d1mV4ZcdZiGnILdyq6qM/UJT4tOqQNUFnCvOpR2Iy9p4TKOpAcid2vlIuV6TAtDq/1Hv
	 PFlcVRxbBBXzIoylFPXZNADhK0FMmzwB/b4jwr7j1QgLgs6QL0lSUzPR0kWOaeRBYFriO
	 6EMHYgs9nY9a3FBJJd8wtv/5Mxurs2xF3P3gDYAOL4zXSCGL78Y6Xz+tKNPmxGg2TxovG
	 wplrsvntmFo24yHu6UYDe49jvNKCx1UgCSSQFw65f+0vN6r7/dqssxEyz8JkFCvuq7/bq
	 NAIRWS/OZPaVgHcUKpCcopCKnSJCwBVng+mGdQB6jNkls3nGgNLNEFMw1hrgFHtVpZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq1fHwu1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CFA606A31A;
	Thu, 24 Dec 2026 04:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sq1fHwu1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798087097;
	b=HS45bIlOBvrdI0OnEp+mru2BImg77GekdGx9kA3w5kAHh5KQW7Z37GoPofHa6KJ1rw9Z
	 za7AxDUukNZeOigzTH1OsCnPcEENwDma8+c+ugvkx6/v5Atih+H1ax2r5o5vhXXbJkOCG
	 Uoe7bmMVrs3jjtb+vddb6aol40o06QyIM/xxCWJ7chNG4loQ6EvBzQctyIeJMQi5fKftb
	 DCv5MLJF8ep5nNf+xKnC++exRSq2nhUTwEmHxAbcVB9Rc0XGGDxBMh12S58qbZiEwZMsb
	 +0WhegaN6SBuMCjVWyescD8s3AVfjNRU5mqaJtELy1I+4GLri5G4vGdIqi4Fv3wl2rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798087097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	b=iufxoK1qnzvi8c51qsXsyvJOjRDcJixgD5TMc200RaTvW4JxfZgfWcVp94JZjN0fL+lf
	 E67OwG4ZubUFCvc76mfYG2ZpJIQM0m5egMk+VBOUXlUaNZ7Q7jC7eWrIdjzZmNMNtf4Tx
	 8DewFxQghxvqlyUYVuraliUjmMwr1mpZKrFmYtwKDI33W+op1+bdwu+MyJ9gjS73Cn2/b
	 j+ICeFnEQ42pLlAceAFenOOemgJCv1jhvcSt2LkMWlVqwL5khxdL1P9ePFaEGiBfIS3UI
	 RAfsolbDh32KReEGG8xjnWtPxWY1utXntxS+yfbV+d5axn1P2bemRq9mFA/2Zj9WwJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 853DB1F000DA;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087097;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sq1fHwu1hlKVooHZabhGuK7IS60ZJQNM7/4xBzcKCkzpqy2H1IQkaKhnkM7Bp+yb4
	 YhRS6HTEmhoJlVUb8Qh1E6ASF3pfqwnRMBfw8eNKFRwREBE5KYu3srUMAwrAFpgiys
	 +/bmlF9CVfoDV+hC0xseRHnf10JKbotFC0Qp2tvHH+L76R3guW2miGYMwkPzOEDjWz
	 j0dXS+cdUV/xKpwy2XoJsNN1qM+P+l8HCmcPAYAyzsuS0lEhCfQkVq0T7cOWFTE5gP
	 OyiAnbO3koPmMi6k5F2Dbr1JsQuOu2adlCwz8mvLxv1oFoRgKdLpb1irx2wA0cUnbJ
	 UN9n2k68VQFmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16E145733F;
	Thu, 24 Dec 2026 04:38:16 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Thu, 24 Dec 2026 04:38:01 +0000
Subject: [PATCH v5 1/4] mmc: cqhci: Log error IRQ details and card R1
 status on recovery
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
Message-Id: <20261224-cqe-recovery-fix-v5-1-ff13d46fb4b3@chromium.org>
References: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
In-Reply-To: <20261224-cqe-recovery-fix-v5-0-ff13d46fb4b3@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798087094; l=2405;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=cguF4IvRyP1rD+JFlakFJg4dH/THAVBJKTTdoJD/enI=;
 b=N/YlVmbPdzL7Cmro20bkFnW4FWME6wAaQJdvsSDzucZ5/7uqbDSLSDBMM22rVPpBRbVnouABp
 CQQ+mV9naT9B2VM6QG1pfAAzXNzRtkzqqdkL+xGrAVAaZH5FMJwFr49
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org
Content-Transfer-Encoding: 7bit

From: Athira Palliprath <palliprath@chromium.org>

Currently cqhci_error_irq() only logs the error IRQ status, cmd_error,
data_error, and TERRI at pr_debug() level and never reads CQHCI_CRI or
CQHCI_CRA (the eMMC R1 card response status on Response Error Detected).
As a result, production kernel logs on CQE-enabled devices only record
"running CQE recovery" without indicating whether recovery was triggered
by an uncorrectable NAND ECC error (R1_CARD_ECC_FAILED), a bus CRC error
(-EILSEQ), or a host timeout (-ETIMEDOUT).

While cqhci_irq() already increments debugfs err_stats counters,
in-memory debugfs counters do not survive a rootfs panic/reboot (such as
a dm-verity panic where only pstore/console-ramoops kernel logs are
preserved), and debugfs is typically not enabled or collected on
production systems.

Replace the pr_debug() with a pr_err_ratelimited() emitted once per
recovery trigger (after the recovery_halt guard and idle check so normal
I/O and in-progress recoveries emit zero extra messages), including
CQHCI_CRI and CQHCI_CRA.

Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/host/cqhci-core.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a466cd88b..a5baee900 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -710,9 +710,6 @@ static void cqhci_error_irq(struct mmc_host *mmc, u32 status, int cmd_error,
 
 	terri = cqhci_readl(cq_host, CQHCI_TERRI);
 
-	pr_debug("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x\n",
-		 mmc_hostname(mmc), status, cmd_error, data_error, terri);
-
 	/* Forget about errors when recovery has already been triggered */
 	if (cq_host->recovery_halt)
 		goto out_unlock;
@@ -724,6 +721,11 @@ static void cqhci_error_irq(struct mmc_host *mmc, u32 status, int cmd_error,
 		goto out_unlock;
 	}
 
+	pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
+			   mmc_hostname(mmc), status, cmd_error, data_error,
+			   terri, cqhci_readl(cq_host, CQHCI_CRI),
+			   cqhci_readl(cq_host, CQHCI_CRA));
+
 	if (CQHCI_TERRI_C_VALID(terri)) {
 		tag = CQHCI_TERRI_C_TASK(terri);
 		slot = &cq_host->slot[tag];

-- 
2.98.0.rc2.307.g244b56dba8-goog


