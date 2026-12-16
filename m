Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419110;
	b=IPnEnUxXDbqd5xcO+FRa5X3h/FxaV/z/K7uAYq1FvL+cFCvdADOQjzKxB4CHjif1UGbk
	 mHP2/w0hRkylL+MaQWmmuJzT9+75M+n6xMktUJkX03K+2gENgTS0kHfWEihTWdWP2phBg
	 Oabq9W+Uz1l0tYHL6YQjX74+LIA4sq8E4/ikAMdCFi3DIFZo0mQzKzrXo6phUwikvGQUE
	 FVtrw5KAPEiWiAnuw2zG5xD2dzUfMRcY4W0Q7mKJzDYyl0TMGrcol6FLMFMdiEVvz5pLx
	 4BvZS6yDd9T5sH0XSjxrkzavFtbQLJGdH3TFDK6lbjHDBN5gEg3TzhtHpe/Swi0k8IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qnCAkFDEbjQJVa4/uSks6WBoRvqSgY5V6kfJqK6/6pY=;
	b=I0y3AuJtL+ciiT6kwXwiiUAV1iHBbb4ERc58TfgMhsnYCjjWnvYCfU5BvWbyLRqdG7J1
	 dD4z1PJ50LMJy4tsgYsg4FveHJYPEJwAbpjbIkKJhlvLA4caMra1A0Hky0M1jsMPzF2rE
	 pkMctUZFxlacxT1s9y87Up7aZwJzNfl85PEI9ZM98GdEVd+qeK7Z87d+f0E9oyQ4GmVA6
	 8B5ESXqkC2k08X7fuq58Bb0BdS66J9UtA2qNtUQ/L7HcQ0n9pbviRuxl8eRwBx1mC5ory
	 SlbNM5nwZUxWRrBPHMDkytEdBIqwmzHcZDlQyidbUQAIxzNZLAHUEAD39Bbds6o6btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmTsyJ2e;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E55606A320
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 11:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6E55606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmTsyJ2e
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f046b0adc0so11376015ad.1
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797419109; x=1798023909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qnCAkFDEbjQJVa4/uSks6WBoRvqSgY5V6kfJqK6/6pY=;
        b=pmTsyJ2eeWb6sQQLSRXLrdD2FosnbnwDB9vd5vgrAcQ+SSMTnhRZzo5qXq30V3KenW
         81+rUwXodZXy2f2K8Pokss/4KhjY380M4RBJoLdCOBorSs1yJqqEgwUGvg7EiwsC24i0
         3oM1uP2gZIwvB9MzIX90s9hbrnfNb+gDAuwD7+nj/29Muagl6oxCqDubwW0mz3OPxEZp
         7U8cjqcDsMnEYILpkE7mZlkhaZ0dz0aDEOqHRuQBEni/jb4rlI2j3YlKHXuC1teTGiVW
         3MEVyBlrmefkBASNSKIDWm6n1p4dD/S8oHcTn5xliU2/U+M4H9jWRYMHGEuy2FygQ5vd
         C8KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419109; x=1798023909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qnCAkFDEbjQJVa4/uSks6WBoRvqSgY5V6kfJqK6/6pY=;
        b=LGGIf6UCSsMRwIFUgDKaNhgn7FVXJuXflorV/xHhBA9qpjSo+euRT2Zjno85dywPly
         68YR/NEcVrqdII7ILatJYV7XPXUsWntdbYDV/aIWzdLtI0ICpAPeD8CJx6Ac3OsdhDHI
         qKGaKHn/cxkQERzTjN0Xvdq46fYfiDC1TOeE5xMBPKNx/h56DhKxbloEmps2Bi9b3nt4
         P2vE4vibYVH7TLB0eUE87tarHkkoZuY9+RAqdvJ2cSsbIQL/MyWTEB0EMATm0PlGX6wV
         nDrEYQRCuEbhp3JM2ghG/Iu4rU2aIgnBV1WCT9q9rLAPYQ1Kn0jf9DXu4B1qnsI0XwRR
         ppaQ==
X-Forwarded-Encrypted: i=1; AL+hErGrklDOeeNhViUyFSgjsWdqrfmoDlQxiZR5N5FmxQYpDKlt1tvISRUoTqAxxtxXGukVuZRRcTrwJoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0RwkmvsdD7MLCK5KilyojDxZxyMtLISN/3LU6/NUrWurbo8gd
	+afCQihKoRlx2rJWYQ/OfackAuzt74Po0onI1yNzUfGkxeTx0LfFJ1hP
X-Gm-Gg: AZFdTZe8pql0jdHf0W71b2p34SXUOxhCV81kiHp9xxjAotGH2nh4g4PQuhb9Hiz7URS
	4B2opz3MMOQD9Cx/fuAgyUjuxHzVg5TTvZJjNhcNJEeW+hO0vMLvKNLP3s2xys0o2juNnXDoKbE
	bbFfPrW9ZrSNWfoqxUiTpJ/gVQR/VvjptRFO/o0QnbPJZqu2pb8vRMGMAm1BosFmkTWEKKTlv9Z
	CaALF0rzrKbdbLburb1Ld3or1fIPPxP211a5DcTwqywxAYZeCyqWmRStOANAhBBJd1Prs/THhBE
	5urYw0TWYk/y2MPOtN9ZKbmLC24zhQJ5jiHzNQfsC+U+vGdDuci4a9t5sI91cECTp5xsKNBU9UK
	8d4ksriPycmw/RoK2eivuj7nM1D7+Z7wZF0lboV9gCdKc9QqKjq4r2GLjT4SJ/RYn9MAMgCAf5I
	slrwGYpCl+MRbNfyY0C0BPA5ZOJckYr68vo7iwBXDYAOowNIJBf/EkYN/E/ILbt+SHooSI/BcjZ
	CpgWzLE+Wy8xQHepN3faGvL1S5SO3nl0JNNJS5A4qKxFqHjDPrhbCKRWRVmC92HxUBGp8j9Lbl1
	ae3jFKZy3OSndgRIMuyhVxL2emWpomE/AJHbH2clc+lgsZB3sQy5qX9+h8qfrjwQJisF8Q3iCOz
	8Wn/PL7NOvD/7b0ER9x5AO1I0J1w0rfSW72M8f61B5qKKVaa4hlHpy61sXe8=
X-Received: by 2002:a17:903:3886:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f51f21f466mr21060575ad.26.1797419108846;
        Wed, 16 Dec 2026 03:05:08 -0800 (PST)
Received: from akhil ([59.182.243.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm40699995ad.45.2026.12.16.03.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:05:08 -0800 (PST)
From: Akhil Arul <akhilarul324@gmail.com>
To: ulfh@kernel.org
Cc: gregkh@linuxfoundation.org,
	arnd@arndb.de,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Akhil Arul <akhilarul324@gmail.com>
Subject: [PATCH] mmc: alcor: add AU6625 quirks for DMA, UHS and the clock edge
Date: Wed, 16 Dec 2026 16:34:58 +0530
Message-ID: <20261216110458.234251-1-akhilarul324@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

SD cards are not usable on the AU6625 (1aea:6625) in an HP Pavilion
Gaming 15-dk1xxx, even with PCIe ASPM turned off on the link:

 - The 1.8V signal voltage switch fails ("Signal voltage switch failed,
   power cycling card") and the core only falls back to 3.3V after
   about 30 seconds.
 - At 50 MHz with AU6601_CLK_POSITIVE_EDGE_ALL set, every block read
   ends in a data CRC error.  The default-speed sampling edge works at
   50 MHz.
 - CMD18 DMA reads get a command response and then a data timeout,
   at 25 MHz as well.  Setting the AU6621 DMA boundary on this chip
   breaks PIO reads too.

Add no_dma, no_uhs and legacy_clk_edge flags to struct alcor_dev_cfg
and set them for the AU6625.  In the mmc host driver, skip the DMA
mapping in alcor_pre_req() so every transfer uses PIO, drop the UHS
caps, and keep the default-speed clock edge for all timings.

Tested with a 64 GB SDXC card: it is detected as high speed at 50 MHz
and 3.3V, a 50 MB file written, remounted and read back compares equal,
and removal is clean.  Reads run at about 1.3 MB/s.  ASPM was turned
off by hand for the test.  That is a separate problem: the PCI core
refuses the pci_disable_link_state() call in alcor_pci when the FADT
says the OS has no ASPM control, so the reader still times out on
this laptop without it.

Signed-off-by: Akhil Arul <akhilarul324@gmail.com>
---
I used Claude, an AI assistant, to help me debug this.

 drivers/misc/cardreader/alcor_pci.c |  3 +++
 drivers/mmc/host/alcor.c            | 10 +++++++++-
 include/linux/alcor_pci.h           |  3 +++
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/cardreader/alcor_pci.c b/drivers/misc/cardreader/alcor_pci.c
index e76fd4b5d..6669a9210 100644
--- a/drivers/misc/cardreader/alcor_pci.c
+++ b/drivers/misc/cardreader/alcor_pci.c
@@ -38,6 +38,9 @@ static const struct alcor_dev_cfg au6621_cfg = {
 
 static const struct alcor_dev_cfg au6625_cfg = {
 	.dma = 0,
+	.no_dma = true,
+	.no_uhs = true,
+	.legacy_clk_edge = true,
 };
 
 static const struct pci_device_id pci_ids[] = {
diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
index 892a62a19..29031216e 100644
--- a/drivers/mmc/host/alcor.c
+++ b/drivers/mmc/host/alcor.c
@@ -694,7 +694,8 @@ static void alcor_set_timing(struct mmc_host *mmc, struct mmc_ios *ios)
 {
 	struct alcor_sdmmc_host *host = mmc_priv(mmc);
 
-	if (ios->timing == MMC_TIMING_LEGACY) {
+	if (ios->timing == MMC_TIMING_LEGACY ||
+	    host->alcor_pci->cfg->legacy_clk_edge) {
 		alcor_rmw8(host, AU6601_CLK_DELAY,
 			    AU6601_CLK_POSITIVE_EDGE_ALL, 0);
 	} else {
@@ -787,6 +788,9 @@ static void alcor_pre_req(struct mmc_host *mmc,
 
 	data->host_cookie = COOKIE_UNMAPPED;
 
+	if (host->alcor_pci->cfg->no_dma)
+		return;
+
 	/* FIXME: looks like the DMA engine works only with CMD18 */
 	if (cmd->opcode != MMC_READ_MULTIPLE_BLOCK
 			&& cmd->opcode != MMC_WRITE_MULTIPLE_BLOCK)
@@ -1056,6 +1060,10 @@ static void alcor_init_mmc(struct alcor_sdmmc_host *host)
 	mmc->caps = MMC_CAP_4_BIT_DATA | MMC_CAP_SD_HIGHSPEED
 		| MMC_CAP_UHS_SDR12 | MMC_CAP_UHS_SDR25 | MMC_CAP_UHS_SDR50
 		| MMC_CAP_UHS_SDR104 | MMC_CAP_UHS_DDR50;
+	if (host->alcor_pci->cfg->no_uhs)
+		mmc->caps &= ~(MMC_CAP_UHS_SDR12 | MMC_CAP_UHS_SDR25 |
+				MMC_CAP_UHS_SDR50 | MMC_CAP_UHS_SDR104 |
+				MMC_CAP_UHS_DDR50);
 	mmc->caps2 = MMC_CAP2_NO_SDIO;
 	mmc->ops = &alcor_sdc_ops;
 
diff --git a/include/linux/alcor_pci.h b/include/linux/alcor_pci.h
index dcb1d37da..62ab27969 100644
--- a/include/linux/alcor_pci.h
+++ b/include/linux/alcor_pci.h
@@ -257,6 +257,9 @@
 
 struct alcor_dev_cfg {
 	u8	dma;
+	bool	no_dma;		/* DMA transfers do not complete, use PIO */
+	bool	no_uhs;		/* 1.8V signal voltage switch fails */
+	bool	legacy_clk_edge;	/* HS sampling edge gives data CRC errors */
 };
 
 struct alcor_pci_priv {
-- 
2.56.1

