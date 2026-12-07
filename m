Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796637335;
	b=i15iD5L6HUc8hCIJUg6fYcxPV3O64YAnGyoEuYU2AOfW06oK4quPH4eydgiivJlIbfdl
	 yB3ALIqOIbd5iHG+S1d0Xg2PF5P43tYlYXzB23NMG6YCwgTxDlK6WCoYXSlkqMagPCrle
	 cHgMIS6QbDkvctF8zdan7Y727AjDjDRA1m97ljfZiwJvTHRdzemJG4s/ar4IP/1c1zUCm
	 keccdvctCjS/TaPjCY/btHUbc4gE7BXlGRXz79eMjzmIXjcj0rahKXZ4FB8w2DMiYEuAl
	 jEqZuZUf4qzOC040bxJ0uQg3Pb+bqGlmIcTVXgVZYFq0heNGdLYz8HXvZIED/MJV1wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637335;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SnnHE4MwcbwDN9q4yfsXORW9ojAi7V0sJXE4fCdVPQU=;
	b=TczgwAxl+hVpUK1Aq07N2OxjZb0iMczG4UlKBX7WoKZVPlvkdXbTqsLl64OCMSjb+2rY
	 fPLfDbPlbzq+fU+33VjkB/PeXad6HDj9DLCIywtP9DEQcS0wkWM+J4xzfcdc88ZO6ylpC
	 2tb3a1dQhpasms2rYD7peHG+AER+Kq5IhkkeqlMfOhWnt1Y9DPyY+vh1sc+lXLlHJ0/n7
	 tt9Q16bmGnACg7mM0WOXrM7X6gBCO3voV7OOEnmwCmB+Dz1/9i0aj96WeaRxvtKzC+gA4
	 E/jWcghd1yswnvZYPhaoaPxI1+BqzgvM/hBXMJaNeBLM17FA5JY6h3bZRa71A6jdPkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxYCyLic;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1610F606A324;
	Mon,  7 Dec 2026 09:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxYCyLic
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637334;
	b=GmkKQkecX+EaakY1428Te4aIB8aSNABtMAOpc/ao4uVFtPAlsfRjdxHiXyzLeYxm2/7r
	 Jh6hxBo0ptqzZAGzdgLdYpQjhWSIFX9kVLx5r1o7jzms2s/tVhkcfmiwAsBOUKwqZXChs
	 hdv5i7M1rgfO/zKiK9I6Zxs8zi39eRoq3OjfbGXW7zSxb0cA7qTzzNrDbsy/ixS0KFisc
	 hbLq8GUjTj1heBNNIC+B2tQdcQi+VT6w9w2e/rHzHmwYLmEnihPzs3/HTJoH3zUTSDa9b
	 hi1GXrnw4vMvoBAL28j2Jn8Khm8pB5PGOT06VdW4JkKby+9cOLTTHuu9dE7JhnUj6Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637334;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SnnHE4MwcbwDN9q4yfsXORW9ojAi7V0sJXE4fCdVPQU=;
	b=RR0h2vvaxZB6JJ8id8ciQLJtG+kpe2nJCNQ46/NITUNlTGUwwQcMUl98A3ojrCwNI6Fj
	 uP7SUKNVPywd6rC88ZXx0J4jZhcEtWJcAQNiLhw9cnNrN7K28n8VFLaV4asB3XEm8+Iek
	 3z69bycPFN5xVYbpElK60yep1LKmvTzkRq3hU+kyaRVdYkCEslBCPqhLzoxqPW0gs5OHJ
	 AFxnlnC6dIdnUeRTEd3C2aLF4cdkiBPXV8/MInJV+5u8npRZ1Wlx1/N/7wnY7e7MaNDC2
	 bySAjrxTnWoKTM+w6JPYFqPv+r94M3sXB/0aPUa3tzHSSKd4W+HGu9qa7ybVdRuCIkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E2681F00A07;
	Mon,  7 Dec 2026 09:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637334;
	bh=SnnHE4MwcbwDN9q4yfsXORW9ojAi7V0sJXE4fCdVPQU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hxYCyLic0ahck2Mu9xy2FmyiWkwO1n0vzcK50tKPs7q/0nEHOiozDlAzqV4cXht+R
	 Tdr6u3skzC6TlPycFB4JZyevQ/9Vj8NzYEd4t9LysryOPDaiW2WkucJ2nRRhzLKr6n
	 nq/QaORZMfgbgdV2MqrauEyrdmxnjvGr/LmCyVD90xZhTC+Nh23ijxHh5+Qez8VlDs
	 gUu6M75NlRf7IbGBMfJ19zrjJsFDNbomsAM4mhJrXg4Yn+E2lB2y3Iz1IM31buuGFJ
	 stAo4dM5eGFcjdnrCJnUR8mBSpkqiK2pMwJ/GPShzsBP2Qq3dUoQFn3qAxCB8gDKRb
	 KuwEtF+ZRf1pA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E05FC50C31;
	Mon,  7 Dec 2026 09:55:33 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Mon, 07 Dec 2026 09:55:29 +0000
Subject: [PATCH v2 1/3] mmc: cqhci: Log error IRQ details and card R1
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
Message-Id: <20261207-cqe-recovery-fix-v2-1-e5fe843058aa@chromium.org>
References: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
In-Reply-To: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637331; l=2350;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=YOla/UjD1rvZg+rNggbt3mM5zp46pAoZu6FSiAG0hcM=;
 b=z5F+opwh/LzWUxbvw/r4HewfwdiDk3BcATk5B3SXqcSrIAlOz9MZ9KmmMnJMy4ielnp15lUzd
 3vYRfJjAtOcChcKtlOZjVuGLYCkK91gtWW/Ik1l6fF8pj46k/JPs0+o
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
2.56.1.915.g69d5ec7298-goog


