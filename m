Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145612;
	b=rki8nsEoLQMgN/Im5MrpIMBQr9IB/fU2ZrT7y4/7+4m4529ogrX4Pg/97UGZL5/WRRh2
	 vxMoWXI3b4miCCcirdfkfwtrCkNScAE8Tz1rDbmuOcF3ZMyBNNalwTxSYXFJxVDUjfPsk
	 YvvACSxaXKVSloThvwbrAXyJ81CzJNSulZN6J5I3yvVsvkag6FOmiq4i0QSI1xuW1BrJW
	 giV8fOiiXAIoBq0WDsZDg+5JtdapHxi2T7abpVWjZQhvByA0UlbXY4N0hCx+h8YE15B+G
	 W+58Al4NhqAJQAJO6KgGAfteH3es7xeJgxX/pvI66ZZFDcEUFuSHwWMYimdwt9UPQ6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145612;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JQDoPSZpC+L8Z9nvdvc6UUHtKgNo0Q7XAH9E8H9ctVU=;
	b=lNsgXGqBhz4HRNUBNPgczYkklXUAoRd71nzWSuQN3fX8fg29s7PfJsKquT+Se692zaR0
	 wQW02tKcT9oLktWmZbV3shcJEva7oOpvgleQDLtPcRtnChxaHMYZCrqySkifE5tJaGnYt
	 AI0Ro8QHpbf7LIlha4gQy9k38VzChfAgzYDwhGOk3P4qAcfi0mrbrfmB/uYR4HLMDuUY8
	 rbxl3WWtgHSlEkTz+8bjaNpd4OOQFxIOyS1RCPQ2ljSL5CF6XkPVK6OCNRITNWa9Bt3oe
	 UQ+FpbZEf4CiFNlAuZJD5L9e52wr/gWRnICDoeD5Cd/bBMKekp/Q4u4BpUR7BkdXccg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMEnpuc5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8CB606A336;
	Tue,  1 Dec 2026 17:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMEnpuc5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796145612;
	b=wRhsLV19HKwux+PuRxOBARUF77V2ivmGsWPSNIN/Gal2iei2zGu+AS1xan2kziRTeHIn
	 xZTeTpTPxImekO5DWHmwhPDdMe0csQBCPRLN+DL8blugNKCdEr5i/MhOX2AWpIYCkc0wv
	 QG4JHcEo9oHsag08HH8inQ18qLHblqLsD7UB2r5izxVcVZSfyyA4a4FqVsL2aQy+QsmBp
	 /+C72AvqzQ4tpy9jYT1xNy08sB+I1cA3krAnynqgs0pJv36YUO1ZqRqISzj1ESqXraMUI
	 MJmcQBU+ZMDJDsnY+ravWgeojPw5CGMImbRIW4ca+mIPKxvR3sjetMYpBN+MrVv+eAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796145612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JQDoPSZpC+L8Z9nvdvc6UUHtKgNo0Q7XAH9E8H9ctVU=;
	b=TYyTOVVcctg+/WtUle0f4uf6V6aaVKkW6n1ZAGzuqNDWNHnd423emUuQ7KKWEhFrggwW
	 uoRmNRajxJPD0jKcw8y7zPiRbXk+y5NpR9xzUsY7H3iADAIvMBSzmXPR0oWt9mycTfs3T
	 UDQ6zu2ysIQPIQXFZTTw4R+gNX7K82lOLCGhhNtbjFACpfnBodpb2EkpF2TI+LiTaw7Ms
	 YuQWe8/rfV531YFIgZY0JJnWBedsqplpRW8Kg7iJgEyMXfDGobP+wuyKfiLnnauHNurJj
	 feP459o9U9Rzy07JRheQHCRH6uVqLWDKW+WRGBiVId5lh/KvH0XEtkZxZpq374Sb7wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBB271F000C1;
	Tue,  1 Dec 2026 17:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145612;
	bh=JQDoPSZpC+L8Z9nvdvc6UUHtKgNo0Q7XAH9E8H9ctVU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aMEnpuc5TxQYqXUVpFAeA8NvRSgkrDiUSrV9m19VhwHa+iBOd8ukBPAvrznSfWijY
	 NdDXQz2hVcsvX94ARECsvkwuO0VIN2TCu+IxsWCrxaSC9RBndYuOIf/uU/KodpCA7j
	 7h2BJ6V65hIHpFQXMRcIlsE1g/6QU4FsNtoFp/ryp+ucLwrF16hRPeDFSD0KZxAU3c
	 wrOECP7xXZph7a2Yd7e2J2R8IoEWwhbyTk5Ji36j1xI8JbHeWGkkwMl05Q0z6+b1cG
	 xjgRyrTUGmUsIpDHd6b0JPDVIC2cd/OkBxyNHw0dH2SaLh0MQZGDKHulg1uoEOwayr
	 WZF8O015piDxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79D2F4EEF1;
	Tue,  1 Dec 2026 17:20:10 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Tue, 01 Dec 2026 17:20:06 +0000
Subject: [PATCH 1/2] mmc: cqhci: Log error IRQ details and card R1 status
 on recovery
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
Message-Id: <20261201-cqe-recovery-fix-v1-1-404b8d26fdcc@chromium.org>
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
In-Reply-To: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Asutosh Das <quic_asutoshd@quicinc.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796145609; l=1880;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=H7bFFGU5y6x9qR6w6sd1hfPvvldMaD6U+hh2YCxrBxM=;
 b=NGyMFnkd2vhOaSJpEdCp2bylj5Zbjk4G20Z7s7w0GTcyalXyKT3zHkf6qum06ssVuBxy1VQi5
 Ivtzu1v0NUYD52H/P0A3vCCoNOpb81jpknAW8l3nSyrep5idM0sL11E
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

Log these error details via pr_err_ratelimited() once per recovery
trigger (after the recovery_halt guard and idle check so normal I/O and
in-progress recoveries emit zero extra messages), including CRI and CRA
when CQHCI_IS_RED is set.

Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
 drivers/mmc/host/cqhci-core.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
index a466cd88b..69b125c1e 100644
--- a/drivers/mmc/host/cqhci-core.c
+++ b/drivers/mmc/host/cqhci-core.c
@@ -724,6 +724,19 @@ static void cqhci_error_irq(struct mmc_host *mmc, u32 status, int cmd_error,
 		goto out_unlock;
 	}
 
+	if (status & CQHCI_IS_RED) {
+		u32 cri = cqhci_readl(cq_host, CQHCI_CRI);
+		u32 cra = cqhci_readl(cq_host, CQHCI_CRA);
+
+		pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
+				   mmc_hostname(mmc), status, cmd_error,
+				   data_error, terri, cri, cra);
+	} else {
+		pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x\n",
+				   mmc_hostname(mmc), status, cmd_error,
+				   data_error, terri);
+	}
+
 	if (CQHCI_TERRI_C_VALID(terri)) {
 		tag = CQHCI_TERRI_C_TASK(terri);
 		slot = &cq_host->slot[tag];

-- 
2.56.1.839.g22a8290db9-goog


