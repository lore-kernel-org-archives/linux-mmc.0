Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457281;
	b=vhB1XubqEeEYkE3ylPBErDFK3ieOOWH7+rV4rxkhHPjtM8cVHIu7hgdX72O2VcR4Gzn4
	 czCFRRjyqZMdPd2xoNHaM7Wywy6W4M8drNAR7Pr9jbgRr7F+NrWrBqc0R8ixyNsSTb34w
	 ktl3LOyfAwfm05HAtG+DWnDahD6tThZdAya+Mw/qLtKTxYhX4nkxFWKR+r42CVm6pPuFK
	 m68fVAdXF2Kf/AP4UOX0A7JILOb6lwSsCzXB8zL5nnPen+giR8yXDL0whUrdlGwFoSWS7
	 F1nmNf/hQL86gFdoxvkdeSxWsCCI8h1NiQOuoXlOWbd0K2csvpmfOd+SSiNAeH/kFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457281;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=1OEHifI/IaxLpWuanyAfZdAOkTPEABMtjH5gyKky8h0=;
	b=nBMwodi1mpJ2HKvU93raD0rPnUziLd3FDQ+QMwzSoBmGSt8omUZaQYYJI4I/7EbWiVvD
	 Qm4KZXbUDUcgCKMV1F1OEGmhElkZxvfgacdTEwLa/wg+P0Ge3oDT3TA7VP+SkTpjTRNNc
	 BjIuLRzxQnkP9iwyoSyEyR6JSgTFNyIcHMYUEx5B7ib3WhWwDrTS3H7VO0END4NA6EwoU
	 TbIPQiyb7a9CrwTZH/MRLogQFYPYdOinnOeFHTZ+9CF1r8WdIPIFOdaqf3dECUZbfm8se
	 ZCdPeluk90QLxvHs4FyLOHSdfNeZeMeCuiwsGoQ/hJUydAyqorrPj1ME5VgQjw5DjWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=A99+VGTu;
	arc=none smtp.remote-ip=57.103.79.14
Received: from outbound.st.icloud.com (st-2005b-snip4-1.eps.apple.com [57.103.79.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AED4606A31F
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AED4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=A99+VGTu
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPS id 11F76180010C;
	Mon, 28 Dec 2026 11:27:58 +0000 (UTC)
X-ICL-RepId: 01a2bc68-4230-702e-8fcc-b75de56b168f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798457280; x=1829993280; bh=1OEHifI/IaxLpWuanyAfZdAOkTPEABMtjH5gyKky8h0=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=A99+VGTu49+MGDbXmGMIJFb1ra60xYC5O3NbpDYa9n1DFjGBr8uccJwUDCWnzghqLcq0ymNOeAgWHRB7M5yZTk0qBVYXeDlj/EysR9iIAAP00sLrQSyT0vrMeMVKSgJKugLz1ZJVqc9AV3aFS3X6l/T+/9/bgwY2GNHQj9xyrwquAp4vj7tBCp2229w8geot4towOA7yEfR9KTQmfMQWIfVtLSA/dA2/E6k4obIXFjTgqdT5rfzQJs5VXz2/lwr/vuJNC+/sKK2SQKfGqTXrfivTP+SZNFaePs0CB/r4r21x5gqpmwD0jWvQa7NSBeihUKLWABFrz4gafhkV6Pc3JQ==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-4 (Postfix) with ESMTPSA id 42370180027C;
	Mon, 28 Dec 2026 11:27:57 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	o.rempel@pengutronix.de,
	michael@allwinnertech.com
Subject: [PATCH v3 1/3] mmc: core: Fix deadlock between undervoltage handling and card removal
Date: Mon, 28 Dec 2026 14:27:29 +0300
Message-ID: <20261228112731.489460-2-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228112731.489460-1-paris.oss@icloud.com>
References: <20261228112731.489460-1-paris.oss@icloud.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: VTK4LVWxv397Qd1AZzDS4BhRFdAdQVFZ
X-Proofpoint-GUID: VTK4LVWxv397Qd1AZzDS4BhRFdAdQVFZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX+NE31oSucpMk
 3rRaCBC5f/lOdd6/D1C5nkl9zOS61/FmOX1rR2JSpn+UpoWWA5K+MCnLlXhieIwLI00CpzTKltR
 NDnIUkQtme7jDVQG53u8liPowCgx7kw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NCBTYWx0ZWRfX71xUcLYBb7du
 YbSEBk+8/W8qAw2KG6w2vfD2NpA0ONNpEh8qmDdz5iw1hblFBB08z3wSARYmUjCFJ5HPmCh3wNr
 hp5uYMlIIMYq9RQaIv0738jvG0XSSiVRDhZuPPUNnbdD1gTnyasjYV/zmpq5ELO0xOLIPtMutKw
 RFupQZNZc9jlGnFyXbwhBO3Pst4cVJ1VxqTXP5xO3yd19vwT9VYlyUPXwtkwO74eFmx74sRLC0+
 q0irJApbXCmQ1ZKtiniMBOKp6wOjflLnO3P4I3RSNHqr48VN7sCXDYLTooX26NUjQFFB02R4ePg
 ATuVHos8AxCly0ygCd8gGflZumzrsTKtfai6IwWN5wnv7llvMXHLdE3Kdiz6vw=
X-Authority-Info-Out: v=2.4 cv=AOfP0WMl c=1 sm=1 tr=0 ts=6b3247bf
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=6uOZW5gG_GFTgJ11RZm6:22
 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8 a=U61u1JO2A8HcjtotViMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-JNJ: AAAAAAABsn0zWb+HW3iQX+sJvh0wsUVwSdHeornnyqCLAxoBE2HnDMhtDYK6K68zSepyBN
 5kLUrPtX0LZTd77h5YnhWVEqbSk3sis40sZNBq0bRxjZeycQ3W1nblNojillBuId06OFrL
 P4buiWSa+GdE0jlmKXI9uemk6+NPUCCJ+HgXUfNGeiNJazrp6lLHUn4Lb9+mfbyOazB+J8
 jjPYMoDYrzQZOw0KfX1w22xcsFupSR6Tknn0TBSa/UHL3KmOme3iWw3oFWb2FiRaVuukYi
 /TRt2znBSO/HD+sBQDDrD20+fLaLwbrz/UWtptYYpZYFhfLLIuckJ2G417PAHGZd6jxV1V
 EubC2so6S0feDC7NRxtpTJyS7gc90i89OgmTZa0DMzNVniCTATtPy7NtemL4wFK2E/euzN
 ixyvA0ZEDkzaFucVtJuPch+trc26kmUmpbx0aWJuq3Qq8NiKvB/EhSDcrsNFPFi/kZFuph
 yXNODP7/s+UAuVV6Q1MZzVT/eB/RthhDqleEEBRRhApTwGL90GtWtBvkDRs/2fc2hC+rZO
 yePI+dRtlG0O2FgrWvkt6OzdOV1oZtiFxDQAEvRWZwzhALP30CCzDPu9LYLnmzb8JGw0b0
 z6j+aOruZdCB5w5TOiWddQ+sHJ9mhAyUBQDsixNOUTm9kITz/ITXdNC1WT3Z+Tb5wDPaMg
 TFb4OUN6LqAOfXAM2t6+Y+faQOecO36tUrn7T3d1/C9MfPG6FIDGnjgmcQuzxq8EzFSLOe
 Lgeg52xS2Eskgq/IVmY8Y0Ey7ojmJdVyUAydOdtRmuY+tjMGZeorExQv5/x+WnW1brd+qz
 HBBvV76oOg5I8TJuNE3/1SG9DwWPOMA=

mmc_handle_undervoltage() waits for a running mmc_rescan(). If that
mmc_rescan() has just found that the card is gone, mmc_remove_card() waits
for the undervoltage work in turn, and both wait forever:

  kworker (detect)                  kworker (undervoltage)
  mmc_rescan()
    mmc_detect()
                                    mmc_undervoltage_workfn()
                                      __mmc_stop_host()
                                        cancel_delayed_work_sync()
                                          waits for mmc_rescan()
      mmc_remove_card()
        cancel_work_sync()
          waits for the undervoltage work

This does not need a shutdown. It needs an eMMC with power-off
notification on a host that treats it as removable, and a regulator that
reports undervoltage.

Don't wait for the undervoltage work in mmc_remove_card(). It is not needed
when card detection removes the card, as the undervoltage work waits for
that to finish before it looks at the card. When the host is removed,
unregister the notifier and wait in mmc_stop_host() instead, so that the
undervoltage work is still finished before the card is torn down.

This relies on the undervoltage work always waiting for mmc_rescan().
__mmc_stop_host() did not wait if card detection was already disabled, for
example by a shutdown that is itself still waiting. Hence always wait.

Tested in QEMU only, on sdhci-pci with an emulated regulator. QEMU's eMMC
has no power-off notification, so the kernel was changed to assume it.
With the order above forced, 3 of 3 VMs hung before and 0 of 4 with this
series. Without forced pauses, 20 of 180 hung before and 0 of 180 with
this series. The undervoltage work started in 20 of them before, and hung
every time. With this series it started in 52 and always finished.

The problem was found in a review by GPT Astra 6.3. Claude (Opus 5.6) was
used to reproduce it and to write the patch, the tests and this changelog.

Fixes: 3202d6ed9368 ("mmc: core: Add infrastructure for undervoltage handling")
Cc: stable@vger.kernel.org
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/core/core.c      | 18 +++++++++++-------
 drivers/mmc/core/regulator.c |  4 +++-
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
index 9b1de79fe..57caf4d94 100644
--- a/drivers/mmc/core/core.c
+++ b/drivers/mmc/core/core.c
@@ -2375,15 +2375,15 @@ void mmc_start_host(struct mmc_host *host)
 
 void __mmc_stop_host(struct mmc_host *host)
 {
-	if (host->rescan_disable)
-		return;
-
-	if (host->slot.cd_irq >= 0) {
-		mmc_gpio_set_cd_wake(host, false);
-		disable_irq(host->slot.cd_irq);
+	if (!host->rescan_disable) {
+		if (host->slot.cd_irq >= 0) {
+			mmc_gpio_set_cd_wake(host, false);
+			disable_irq(host->slot.cd_irq);
+		}
+		host->rescan_disable = 1;
 	}
 
-	host->rescan_disable = 1;
+	/* The caller may use the card, so wait even if already disabled */
 	cancel_delayed_work_sync(&host->detect);
 }
 
@@ -2391,6 +2391,10 @@ void mmc_stop_host(struct mmc_host *host)
 {
 	__mmc_stop_host(host);
 
+	/* Finish undervoltage handling before the card is torn down */
+	mmc_regulator_unregister_undervoltage_notifier(host);
+	cancel_work_sync(&host->supply.uv_work);
+
 	/* clear pm flags now and let card drivers set them as needed */
 	host->pm_flags = 0;
 
diff --git a/drivers/mmc/core/regulator.c b/drivers/mmc/core/regulator.c
index d9f763e3c..37f8087cc 100644
--- a/drivers/mmc/core/regulator.c
+++ b/drivers/mmc/core/regulator.c
@@ -329,6 +329,9 @@ void mmc_regulator_register_undervoltage_notifier(struct mmc_host *host)
  * mmc_regulator_unregister_undervoltage_notifier - Unregister undervoltage
  *						    notifier
  * @host: MMC host
+ *
+ * This does not wait for the undervoltage work, which itself waits for card
+ * detection, as card detection may be what is removing the card.
  */
 void mmc_regulator_unregister_undervoltage_notifier(struct mmc_host *host)
 {
@@ -336,7 +339,6 @@ void mmc_regulator_unregister_undervoltage_notifier(struct mmc_host *host)
 		return;
 
 	regulator_unregister_notifier(host->supply.vmmc, &host->supply.vmmc_nb);
-	cancel_work_sync(&host->supply.uv_work);
 }
 
 /**
-- 
2.98.0

