Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590290;
	b=iwQaIn1IwrhcVkC8oCR02uS8pFxVJmaF1Nk5Ul5fE7I5/G4+eIdqsKHJw+bNTF1YMBzc
	 fqdKFEmVtwCHpZsEk1h9XVAVqEUBRGp7G/L506iWh/XoLsU2AmhwpdswZVMQvu0Mn1oBX
	 x67ltXxlfMdbdH7xXzANYnwvrGcSODT2BbzTiXxZQ28K5WFGpK7Q+vqmc3PmbRZEOE7Pi
	 7YTsvV1hi2wMUddcJrIb3NtDwrzu5vxJgI3JhIqbELmJRmEQUaQ8amnom9wOG+b3bXx2z
	 +tQragh+MQUUSOFKHAOgR2B/lDBNs9U5neDwveTUg288fDpBkEpmByDOg+rcA+TrZMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590290;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IbnehaxnPIjg4aW3XzA7ZnUVDfUXayvhqMRSaPfPXbk=;
	b=WNI9Ix4qLZF5mKrSHXvt8Mkxz8JLPkdA4fL9VAgNyl2jExRT8kPPQMX9iwHYPPAMpAAm
	 O4Nlynfy1Yn5X7cya8XTCB6n9TfKKedxMeqAFIcPKuf2GKGWq/5RjgN4v4Am0x6OHSyTf
	 J9CHEz3jqCROas0JszIECJ4/rpuyLlfOdyDvRkEAAyqBnOWLY2RSf63IJz2zkn2EPRbN2
	 YGNgg3w7rj4DFj2+dferWMEdGNRrLBJ+0f4p1Q/GcFkW4HG4JIJPaP/zl9iietF+HmeOL
	 iA31cloIh+2XdbNlLZ8QuRS/VGQLACbZvY5u1ohqwdiuO6SV7BXn8QcudVlwCaRkxOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxSVCYio;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53089606A682;
	Fri, 18 Dec 2026 10:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxSVCYio
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797590289;
	b=RBAbPj8n4xkg5jWzCFSyNyZnEb8st8ELRTsFv2guD4oUOJkh71OBOm3++r3NOpuqLDFr
	 0TnNb5Na1SLG4LWdlJ+6zxlbUStxHZd75rAvS00LsbwWtpQ3FXXjjaoJQXIFTee9TkAgi
	 XE5WgPa0JaZzC89RU67qWZBxkb/h35fRjWH+/Tr8wPHRwcnNA422RkK9iyzBVHYhMcETz
	 4/Cm56kGx1XIa4jQMY8Ta+vdSaygVc7eaYqlFItxCe0m9NmwtUVX2sZRLcFnr/6+Py/X1
	 G+2PySG0wJFRaylYv6doq+BMx/MYkfoIk/F3Gdyd4fVblVwQ6MO1lKKv/E92BjVmJdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797590289;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IbnehaxnPIjg4aW3XzA7ZnUVDfUXayvhqMRSaPfPXbk=;
	b=bZ34yzgqGx54ebg3F2eT2p+8WDjG/YVOej6Xs2VdJsJQIoonHdnWvdAzHK2xvyfE3VNa
	 VjIEhE/MJNFdmaRKAa/ao6gFUS2M1KG96OqXhBbFxg1Jtg9j+iC0Dvnf2AoDW4dhf6kYb
	 Zd4fseiJOkqKeOULZVYJCVxKtNazJN1t1eU+xr7U4GdGrUzKxz5ihylXT/OGmB09gn018
	 P569OmDS0MWCUCyzcfoceHWqxO11rmLPm0K4gqTQAEkoJpHf9iPvo6SVzZTEmrdMaP5m/
	 0kb3PMeSeae6xLQYuDfqjflNrJr7Kts0zRU8QC8oTLdGvJ9Qznw6xkZQIlrgkZ1MrAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D4401F000DA;
	Fri, 18 Dec 2026 10:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590289;
	bh=IbnehaxnPIjg4aW3XzA7ZnUVDfUXayvhqMRSaPfPXbk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LxSVCYioZSKz2ih6n2ZrSty4xUlF9MA5tNjgycbtdsPMLaRUc9p+bp7isSuDe4j0I
	 70W0qu4bf1GS3NyymW2vINhTtho+2CjZY60Dt8LXmt7ztJ1sPM2LGDm8i5Bit2MJds
	 IypuAs1vXhDrRuRDNTcdBbVRNVZL8ROkM1Pcb3NU/USTQ+hjU/miTfXVKZPky+Eoo2
	 W64HFpGZVGKUQDCgQ+2ExXjaC5fYvYksdDtdqN3Q/SF9goe2zMREtvw+ZsIoprEbqo
	 v1uGwfCyUDROM6BkzLjvtxHKh6eL6I/gmxZvnaEy2jDpMl2jbRPvMaBybmBSEw3RTM
	 lzV4bWa61U31g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9080F55217;
	Fri, 18 Dec 2026 10:38:08 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 12:38:07 +0200
Subject: [PATCH] mmc: sdhci-cadence: leave CQE completion status to the
 controller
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
Message-Id: <20261218-cdns-cqe-int-v1-1-a959649ba63b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7TkgTkb4SHUzX2ouVRgTi31s6z
 sBMhYKZsMDUVcj4UKEjMci+A7+7tKGgwAxqUEYqaYUPqQh/sU+3cKvB0RttdVTAyZkx0vvv5qW
 1DxXVfLBeAAAA
X-Change-ID: 20261218-cdns-cqe-int-ab6e3c6484f2
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 pawell@cadence.com, mparab@cadence.com, razb@mobileye.com, 
 sjakhade@cadence.com, blarson@amd.com, rohan1sj@cadence.com, 
 mpillai@cadence.com, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590288; l=6236;
 i=dormancygrace@gmail.com; s=20261006; h=from:subject:message-id;
 bh=sZlg/+2WfsjU2OQP+voYt4CUcsYQYgUa3Am2BJ2ocG0=;
 b=piv+W8FLn8QZ5law1Gwwti4T0qTmQZzOXbwz90bMwpH4aMvQFoxTDRGRzrOOrzTh/wxVWloEP
 2V/fBaFXewSDPD22TkuW60noSK51Vh0SRQZvv8JElDgqjvv3BzFxTAI
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=Ha8pk6XE0bhPh/mNtu1MKWgYqiX+CxZdhLyDR1rgD/M=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/20261006 with
 auth_id=1121
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

With the CQE running, the Cadence controller sets Command Complete and
Transfer Complete in the normal interrupt status enable register on its
own and latches them for the commands the CQE issues. sdhci_cqe_irq()
treats them as unexpected and clears them. The CQE needs them: once they
are cleared, a queued task stays pending on the device, the request times
out and the CQE fails to halt. Writing the enable register back to
host->cqe_ier stalls the queue the same way.

Leave the two bits alone while the CQE is on and clear them in the
disable path, before sdhci_cqe_disable() enables them as interrupts
again.

Assisted-by: LLM
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
This applies on top of the v4 series "CQE support for cadence eMMC host
controller":
https://lore.kernel.org/linux-mmc/20260825-cdns_sdhci_cqe-support-v4-2-e9f72e338373@cadence.com/

Rohan, if the change looks right to you, please fold it into v5 of
"mmc: sdhci-cadence: Add CQE support".

I ran v4 on the Axera AX630C (Sipeed NanoKVM Pro). It has a Cadence
SD4HC with a CQE at offset 0x400 (CQHCI version 5.10) and an eMMC in
HS400 enhanced strobe at 200 MHz. The CQE enables, but the first
sustained read stalls:

  mmc0: CQE: Unexpected interrupt 0x00000001.
  mmc0: sdhci: Int enab:  0x02ff4003 | Sig enab: 0x02ff4000
  mmc0: CQE: Unexpected interrupt 0x00000002.
  mmc0: cqhci: timeout for tag 0, qcnt 8
  mmc0: cqhci: Doorbell:  0x000003f3 | TCN:      0x00000000
  mmc0: cqhci: Dev queue: 0x00000000 | Dev Pend: 0x00000001
  mmc0: running CQE recovery
  mmc0: cqhci: Failed to halt

SDHCI_INT_ENABLE reads 0x02ff4000 right after sdhci_cqe_enable(), as
written from host->cqe_ier, and 0x02ff4003 by the first error. I found
no write of bits 0 and 1 in the driver in between, so the controller
seems to set Command Complete and Transfer Complete itself and to latch them
for the commands the CQE issues. sdhci_cqe_irq() treats them as
unexpected and clears them, and from then on a task stays pending on
the device.

What I tried, each under the same load (parallel 4 KiB direct reads
plus a sequential reader):

- Acknowledging the two bits in the ->irq hook before
  sdhci_cqe_irq(): same stall.
- Writing SDHCI_INT_ENABLE back to host->cqe_ier on each interrupt:
  same stall.
- Setting CQHCI_SSC1 to its reset value 0x00011000 (it reads 0 on this
  controller): same stall.
- Leaving the two bits alone while the CQE is on and clearing them
  before sdhci_cqe_disable(): no stall.

Does the SD4HC documentation say that the CQE owns these two status
bits while it runs? As
the bits stay set while the CQE runs, sdhci_irq() re-reads the status a
few more times per interrupt (about 7 passes per interrupt here). I
could not measure a CPU cost from that: a background CPU load got the
same share with and without the CQE.

With the change, on top of v4 on v7.3.9 (plus the AX630C platform
patches and a change that keeps Elba out of the CQE path):

- 30 rounds of parallel direct and buffered reads plus ext4 writes,
  with full reads of the boot partitions in parallel, so the CQE turns
  off and on at every partition switch. The written files are read back
  after dropping the page cache: no mismatch and no MMC error.
- Data errors injected on CQE interrupts (a debug build that passes
  -EILSEQ to cqhci_irq()): the recovery runs, the data read across it
  is intact and the queue goes on.
- Parallel 4 KiB direct reads with 8 streams: 25,300/s with the CQE,
  17,200/s without it. Writes: 23,100/s and 12,700/s.

One thing I have not explained yet: a round with an injected error takes
10-24 s instead of about 3 s.
---
 drivers/mmc/host/sdhci-cadence.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-cadence.c b/drivers/mmc/host/sdhci-cadence.c
index bc1ae39f5..6cf8b33d0 100644
--- a/drivers/mmc/host/sdhci-cadence.c
+++ b/drivers/mmc/host/sdhci-cadence.c
@@ -392,11 +392,40 @@ static void sdhci_cdns_set_uhs_signaling(struct sdhci_host *host,
 		sdhci_set_uhs_signaling(host, timing);
 }
 
+/*
+ * While the CQE runs, the controller sets Command Complete and Transfer
+ * Complete in the normal interrupt status enable register on its own (it
+ * reads back with them set although only host->cqe_ier was written) and
+ * latches them for the commands the CQE issues. The CQE needs these bits:
+ * clearing them from the driver leaves a queued task pending on the device
+ * and the CQE never finishes it (the request times out and the CQE fails to
+ * halt); writing the enable register back has the same effect. Leave them
+ * to the controller while the CQE is on and clear them when it is disabled
+ * (the queue is idle or halted by then). They stay set meanwhile, so
+ * sdhci_irq() reads the status a few more times per interrupt.
+ */
+#define SDHCI_CDNS_CQE_OWNED_INT	(SDHCI_INT_RESPONSE | SDHCI_INT_DATA_END)
+
+static void sdhci_cdns_cqe_disable(struct mmc_host *mmc, bool recovery)
+{
+	struct sdhci_host *host = mmc_priv(mmc);
+
+	/* Before sdhci_cqe_disable() enables them as interrupts again */
+	sdhci_writel(host, SDHCI_CDNS_CQE_OWNED_INT, SDHCI_INT_STATUS);
+	sdhci_cqe_disable(mmc, recovery);
+}
+
 static u32 sdhci_cdns_cqhci_irq(struct sdhci_host *host, u32 intmask)
 {
 	int cmd_err = 0;
 	int data_err = 0;
 
+	if (host->cqe_on) {
+		intmask &= ~SDHCI_CDNS_CQE_OWNED_INT;
+		if (!intmask)
+			return 0;
+	}
+
 	/* return original intmask to be handled by other handlers if it's not a CQE interrupt */
 	if (!sdhci_cqe_irq(host, intmask, &cmd_err, &data_err))
 		return intmask;
@@ -408,7 +437,7 @@ static u32 sdhci_cdns_cqhci_irq(struct sdhci_host *host, u32 intmask)
 
 static const struct cqhci_host_ops sdhci_cdns_cqhci_ops = {
 	.enable		= sdhci_cqe_enable,
-	.disable	= sdhci_cqe_disable,
+	.disable	= sdhci_cdns_cqe_disable,
 };
 
 static int sdhci_cdns_cqe_add_host(struct sdhci_host *host, struct platform_device *pdev)

---
base-commit: bf4a70a5a6bc87cff3929a19c11fe30906a58039
change-id: 20261218-cdns-cqe-int-ab6e3c6484f2

Best regards,
-- 
Gleb Pesin <dormancygrace@gmail.com>


