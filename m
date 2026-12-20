Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797737151;
	b=BDr2MUsiY9Aqdhv1/wlDvNQ33/Tv3sY6RGUQhvsjt+LKV9gk6tpCCj9g2uH061oESD3/
	 tRFnoe9ltxJC3WBIw4YywOuVVRcjHD+YhtMtjZoeyn5pzHKUXhilQSiHHdHFceKQyf0TC
	 AzJmBQYtJ/bU0sVbPD120dbFYGUJgN5js3OA6+XURQinBy72H5bh+JHkYGOkxHR0+dRCS
	 LTcrtRcl7VCQREGGu7tauo2QW6Xrsqq1nSM0fmC8YnyI1v7czjzbr7TtdhIEpnqlzQclm
	 wgxm9VkC6NqxkA8kVQfhwr42RmQ8RNHl3nXLJEFgDC2QoAuZeLa9jM78OlLqDQ5Sieg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737151;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	b=wdkr+8WM2Ru+HK9XR3HGkKA1MqwFLBSQaOYCvyIv2NmILJJxvm27Lm8G7zr4Zy3/qJuf
	 CQHXdaNxmNlBp5co/0OMnSx2TLxiEuNh8frxl7E3+p74olgNv6vhnSkuNWNfmY9G+Cll3
	 6nuIu4KFjlbPZx4tRiWt1qMSw85RhbnnZQ6/1S/iktLAFUvKuunxxamVMhNrKVblRwbH7
	 zRgxmBlKFRxOOuyTb8ya44aR/a7EmFhNoriPFZrHTLG8Aliv6Xhv798TvuH4SuO4SCuIH
	 zGUXul7mPoiiV/Y3hf/F3qfF9nXjZ7g/5Whd6+DIsCisDKfmEN9zHDsVzndShho4jRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1s8S2vN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB80A606A31A;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1s8S2vN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797737150;
	b=ZyEyXLMmMaKQtI3wPj3/WSyBEYXd6KtR+xKaq3fyO4DOjELgFfAHVkSCX03W7aeyrN0/
	 UZMmEjIKGvGKgIvT1mtis9aPOggvCDkNWxXmY/YvWYWoZAnvn4gzbzT/xIAjGneFk41FO
	 2zmlqOkoKASAovyoLicp8HeiVSXo9CwDEJ2Wk2JgzhyyBSzi+lOl9rlOjep5Qm0ac1HGx
	 bUKKsS53I214RdpRtkXgnMNFOdQdNlmwx1EpIi6Z82guIGhuAknU2jCz5w7Hc5i7i6MBV
	 IN3nWoenE/K+Ho+2KJwTuqxttMnLjr2cbF0LsvmW13D9SOPIyPraMk/FmIZHYr0Ynqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797737150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	b=vOhStOlICBSz1DInIYyK5i7yEKMHu0UbeqTvU3OGkPivEPrNSJ55H8brKoRuli/JPL6k
	 O/9JRNNOwiZBO0H+wraIzzlIfeXsMphawfUsLjJjMueoBSe2tuuVFauV8UfQ6Ghgb0Gh6
	 2M0TinyrqUWh/aoz2q4qxDRKe0/yKEa8ZkWDVj8khJj4nUQvdr820gvARRlu8fQ7lKbWD
	 uRUw8CeejbA4dRGBO3pfulXIyYnIjpI7RDf6SVo9DT1Vr3UtTzSU/LEH3oug3sGlZl8kD
	 7Hvp7bVjY8q830ph8R3nAiaV0ES/SU0Id8+1n3bJKtFW48UQHKxRAlYG1wTDuAARbJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 468E91F000DA;
	Sun, 20 Dec 2026 03:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797737150;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R1s8S2vNYgHmvTxuooY+bYbZBMO7rYLSeaYObTKT4qo2upF0BLq4coPPBdOgYAU8c
	 YdRFaaqddf3u5aGvyMQMgNKBy0omuuaRY/5KZVSieyOb3iEbg5nXwuTGlT/9h6UWKj
	 Rwi57cZDOneSuanziIRXshAO2Xy7htOaXtMmvEOgw3zbXv9aAqEOfIP8/e4GD1IwWu
	 JpApxyf9lk31tKDgRzCGh/jmmGNBSiiagEfXtzcv5O42/9rTP3VPhc8q5iKMvRGFwR
	 SAXaWAM10zMwoiS3jWBsZpY0yx9+FfvnhkZ62J5Rn+WtFMqqFwxXeNcQ3VIbj+K6VQ
	 vYtVvvMS7O4og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C811355AB6;
	Sun, 20 Dec 2026 03:25:49 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Sun, 20 Dec 2026 03:25:43 +0000
Subject: [PATCH v4 1/4] mmc: cqhci: Log error IRQ details and card R1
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
Message-Id: <20261220-cqe-recovery-fix-v4-1-2515595659a4@chromium.org>
References: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
In-Reply-To: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797737146; l=2405;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=cguF4IvRyP1rD+JFlakFJg4dH/THAVBJKTTdoJD/enI=;
 b=MY6rK+tTtlFcC1wZbtatF0S/O2C7AgYrr7E1qZ1Z1E36+VF77SCrn58ajVJzHQL3TMZwQZWW0
 /MFZY0/icKxB/9kjheA+Fw+p1mOV1916gEDWGPBFHG+by5DwHtLDIpK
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


