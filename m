Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797662008;
	b=idG7wRNlM0o2F8RSycN1HgT476BMtqxSuKeS0Zy8BqWnaz5uxk/H7Jh1rK/RxvCU4Obq
	 ZCxo4xytyf1NZLXlbnAixoigGc8CB/+pSG8cDIaviQZBOI7pNz/T4DHz2DJ8ES4hd2dVo
	 hnqilp1N9I4REYGCJ9f/w/clZGgb6lp7mliPIwwWYn6WDuXbczX2JKYmZFg7fZEEd6WyJ
	 7Rq0w0mW6r96z+rQjR9xxY0B7nen90ojNInBk81xzUFGIQMOw0wtOYTLaRF61OkAPoTQR
	 je1Qt9/owUdQ8oh2IjDKee5jyFVNiprG36h0CxgtuIjcMp4EGqdp0m13CwlGL9zDqNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	b=evWjOIjbVwFn1bgOWP4snKIkkIHxV8UxAs6vAvHaez0z2vjrR6u0Udk/KYNpE0YtRTxP
	 A+EgPRgMbfoQrAXa7E2tphPq0V5PkJ0VNV1OeELgkuUYMgZKkQBHewCV9JWSBspNIBUmE
	 rePkToRrWAsFhl8sGSbXrtEm+C9sTb6ZGVS6cHtCZLApXJt8YtzPL/pcAbsk60G7QjDPr
	 hodBiWV35LR6lOrfaWb2Q2xJ561DGEcL/ocky3zR/7zNuRR3SvJDl/N0Vs5Dlm8H4//iR
	 Vxm/ckxBRp0ZoV6TNIKMtvq2zu3s1Ib0hTein8fVMSpAVsR0P1ERIM7rcuvXCDUw/4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0JVIqUX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF49606A339;
	Sat, 19 Dec 2026 06:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0JVIqUX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797662008;
	b=3OL0Uuv6cbSQX3Ca0mMc9eDUzHqc7ZDD4KFWK0qPsBH/OxZHXtq2u5VioG39wwW0lJC7
	 LQbjcvwTzsF0vrqz1Vw1y7/bBmFbSWMo0c+301BAc5y8iUgBQm8w+kEyXYRAJZDtuSPpK
	 vXSTZu3ZAmj75hCYnXCljhDxkP5hpl1vAcbfeA3bewnS9zvNsG3N7G0ZLX98FdDV4an38
	 eGnFLG3Vu5CjkeeNYAxvjsOuLgMz1y810UVxS6KzhYt7TGDOMud6MhPQZMXUzoDC+wp/r
	 DuU6otpuepyO8ySQ7Pp7ZkXbzpDOMgoSm+OJlXc3rxmnEDwocQFiTWs7JDGCCGYJ1aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797662008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	b=3ZkP7CAxpUHrSyuadmEj8WkpTY5lQtJ2joMM0eNqYXy8I7koPpFOQij9fuqKTWVhL+hN
	 zZt5p0hN/pm0M0RSZ5EDCgv1dfMXauhgHXQqKbrBS93vXGwDeNP8O3mymFkKcfaj0XR4v
	 ilFHfF0YicB6oXqc4MhWtnimtyfdyWrhxcDX70f2FPHS2OPO53vq8/hchkbxAK4nsm0g2
	 WQDxI6YgcrwkzwlE4dqB3cD3bHN1MGHF+zYneYyeA68R5a9iFJ6mrnksHCCLz75uxM+0w
	 kEqjwt77B2VMwV/FADtCJ5V4UIq23XoMXBqpT3xwxEK8YInfOJ903OGSQuBCYaSqy0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C6081F000DA;
	Sat, 19 Dec 2026 06:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662008;
	bh=PCuXE17mZB5A406QqBGTWRJ5Oc+HgfGzEI/LLoFGLZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n0JVIqUXWwdDuruONiwl2brvg8nTRhroHTSHHEdk6zv3YtpEN0knGwQHXsCGl/zlN
	 On+hRmJtDPNR0Ae1MfEyOi3nkxfUPHmv3Dvc2q3UHR2CgHd7yusp86WtSSYZ/QErdZ
	 d6/vCP1fjFogwhwIytjShtQrMOGjhB7Cgff9IL+wcogtdoj/YIuejIRkO1c1e2ncv9
	 dGJSWyBfV9yj9EfoUyEVq8fGBsedxTs8UZRNJqiN/UVaUTkZ2urT7OYXTvx7XDdWzj
	 QqsdwR4H/hyy7XntKqIwXGC5O0+UEPIZZrSloNhok8QciWoZ4p8D+JHnJXLoUBXqyj
	 cOPnFSZbfIYvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98D6155718;
	Sat, 19 Dec 2026 06:33:26 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Sat, 19 Dec 2026 06:33:18 +0000
Subject: [PATCH v3 1/3] mmc: cqhci: Log error IRQ details and card R1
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
Message-Id: <20261219-cqe-recovery-fix-v3-1-936ad520277c@chromium.org>
References: <20261219-cqe-recovery-fix-v3-0-936ad520277c@chromium.org>
In-Reply-To: <20261219-cqe-recovery-fix-v3-0-936ad520277c@chromium.org>
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797662005; l=2405;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=cguF4IvRyP1rD+JFlakFJg4dH/THAVBJKTTdoJD/enI=;
 b=Pp9PL6xD5qxN9YPgIU4FEtLPdy1CSb0CiAo+0sUd2S97yYmPShRyR1YvR5+cQZiV/fgC6jRW+
 ReUb+3l+GXQBGHdS9QVWj3ecUI6sgY0SMeaeyz9DdK1QQti43enYo1r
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


