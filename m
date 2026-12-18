Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626641;
	b=Q1EQcIZGYWe6ZvlFabjVYLOHEypWaymyb5f8oN8XWcXv2yRvmec0L7vFx0oY4yE7bHgL
	 PfId+hCCwgAsv+jtiXL/MOy/208JdPGkgGy86HWKtrlyD3vzXUAckFg7niRwApKzvRsLB
	 clLM/xS13XwmGMZc3mTwb1J1ObPHONpUvvMiyEB0g4CsTBh8X/XikB5XWP4djLoPBZewP
	 2+DAtjdyQceHpeAuFrgjdJdNUXrgDKzFb+YykXGvzf1RGIURsXlNAc0ltfD4JVQ02pf9y
	 ljzOrbzbZlFJ9Eu6+UJgt7XC7lIYj+GPQHdLxyW3wXmDp3EEF3vrj49kYIKg2XpJszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626641;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Mk1DD52Gim2WcVELjYjHdGmX/Pit3E6wopAhC+h+RNg=;
	b=R1oCZbJLbbYa2+kitYrhDx2aANVi8ThrkWFpJsTshV9CNTY1MO+P8yqZrlBiyDHRwqHW
	 8DDwMPT8D/V5cGzGEeEv7w0fc5Cv5lhxYtiBcv5IDX1bnfqG7QgDNCNhTNeVW5Ct2/7Ig
	 kUlcnP2IxClWAAukeDqr0oqPUUlIN9/Mr7GvDBF/ZrzS1SjQwfYiDuq4didecf09MNdJi
	 5I6faf5jLAWADPyaucJ/2AIPrkcJ4/ao4LiUizvwFNcD5foiNBtu7JunuTAkKFlfSV8Fg
	 q1yFSs79/sR8nGnN1xpb7wsIlk1w3dBIiifexzksO3Eb70hY316GqSD9Kri1U8m4TCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WbRROVUo;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152E8606A339
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152E8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WbRROVUo
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f052ae3c86so12929185ad.1
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:44:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626640; x=1798231440;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mk1DD52Gim2WcVELjYjHdGmX/Pit3E6wopAhC+h+RNg=;
        b=1I0q6jHZ62xDK/M/VA8iDjojWXv6B5KubMxJrDaJDUpYHyyArXAKDd9NglJ4rZquUy
         0Ui19RJ1dIaoflfgb/8cObAl8BP7nvm+CGlWQg9wIFJZYKiPCxdKpojT1791N70QIDSq
         NQ4+sGt9TgLL2I83S33rkEvrOrArSS2y7vjE1+zOF5WT+pOi5UkZjuVzxFWEE/x7/7tN
         efcgj/UcfUexv3/2U/kcEPvmD/F5wNDq3iScyvKncPQiMHhA+f+lEosvedYzKnOz67uD
         Rb8iCtl6FKOC6TipgYlzlOIDi1xiILCTFYPdSP5oQnzH6R3qE/hgW9pEPWFEfcQybLY5
         ixzw==
X-Gm-Message-State: AB4q+uGZpbSjcQhuO/qu/Res5EbQoQUXDFSXgV75kcxp0FTIox68VuXP
	L0Ny/Mt7BSaSTzT9EMS6pG2BovlKQW5OUz1QJCMsLqs1pLoqMmktylaYkQecNiBNmoo954BGvHe
	5JxrMeymhnMGVRVy6qhdqYxH4wXi7SI5Zc7Jv60cGNGyqKa42dKHffq4LW3ISBajgAcFgzCpI+R
	Nfp1KfGI8Kk35b4PlH11ZQRHFIzu7bniYAPxHYwt1xzyrz3znc71LydyAh+INQjftKW3z53Bl/8
	B2q8kocweLe
X-Gm-Gg: AZFdTZdl3a23p5PCuhEgfDtnrfc6baPCugUJAjYNvceBo0W/Y6QAUx4KhIXF6dEJ2sM
	mPVu8zE5DP7a+H/Y70n/1cHpJUjY+h2c6/e6vVYSzrtgsRxSRxzsMM2qtnAiL28c2WNyDVA1HDL
	fR0MqVmX99wK8cUi9GlFtCW1GwPDDejqu/TEYEl9jG0zbBp1Rd3Tr2O3yafICXrsDBInrbrmTQD
	bXpurrHtFvzqX93/t0F1osubU6nq0/Aurl7EWUcQrepwZk76vXf5tREgAQi00mPMKmy03RLTws4
	GoZiZQvxq72yHA9pGLK8WzCqzJj97GkB0339HdiZNFr57D1LOV0t3RwzegMQqLeGvKToD/vnhz9
	hJl+iSS0kxx4+8Q9hBwewa9Hczhr41hohyxyHTpo0Tted2nIBrpdbAKOSYXI2Vs/7pnY0ZuzKpC
	mMkYZ+RQgkqtTK/VwwCEjxFQJN/OTsmgbsxJ9yl6fJ
X-Received: by 2002:a17:903:388c:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f548cb10f1mr58691825ad.39.1797626640312;
        Fri, 18 Dec 2026 12:44:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f5322eabf5sm4002745ad.54.2026.12.18.12.43.59
        for <linux-mmc@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 12:44:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so7167926c88.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797626639; x=1798231439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mk1DD52Gim2WcVELjYjHdGmX/Pit3E6wopAhC+h+RNg=;
        b=WbRROVUo+4coOWLbSdXyUsVK5kREU3RnOYDwktUYE7CVaB+8SMjAXMyInM3GH7acLJ
         miG0Net/Af+2GVkjuMubcnQYHMs4NkHWKRuB8PR5p1U2Pz2L1rohpJHR307/SFEuHFPK
         1X/mcfKbiQsWbf6oYrTujhV+5OcQDXYE6jP68=
X-Received: by 2002:a05:701b:4519:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1bc0b673e60mr5915825c88.24.1797626638548;
        Fri, 18 Dec 2026 12:43:58 -0800 (PST)
X-Received: by 2002:a05:701b:4519:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1bc0b673e60mr5915789c88.24.1797626637773;
        Fri, 18 Dec 2026 12:43:57 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm6803093c88.13.2026.12.18.12.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:43:57 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Subject: [PATCH v8 4/6] mmc: sdhci-brcmstb: Switch off the CQE for panic writes
Date: Fri, 18 Dec 2026 15:43:38 -0500
Message-Id: <20261218204340.226441-5-kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218204340.226441-1-kamal.dasu@broadcom.com>
References: <20261218204340.226441-1-kamal.dasu@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Allow panic-context writes with sdhci_host->panic_write, and set the
CQHCI panic_disable operation to sdhci_cqe_panic_disable(), the
counterpart of sdhci_cqe_disable() that takes no lock, so that the
command queue engine can be switched off in panic context. Without it a
panic write is refused while the engine is on.

Signed-off-by: Kamal Dasu <kamal.dasu@broadcom.com>
---
 drivers/mmc/host/sdhci-brcmstb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7c17a3cd6a6c..cccfe2aa5f31 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -330,6 +330,7 @@ static void sdhci_brcmstb_cqe_enable(struct mmc_host *mmc)
 static const struct cqhci_host_ops sdhci_brcmstb_cqhci_ops = {
 	.enable         = sdhci_brcmstb_cqe_enable,
 	.disable        = sdhci_cqe_disable,
+	.panic_disable  = sdhci_cqe_panic_disable,
 	.dumpregs       = sdhci_brcmstb_dumpregs,
 };
 
@@ -516,6 +517,7 @@ static int sdhci_brcmstb_probe(struct platform_device *pdev)
 	pltfm_host = sdhci_priv(host);
 	priv = sdhci_pltfm_priv(pltfm_host);
 	priv->match_priv = match->data;
+	host->panic_write = true;
 	if (device_property_read_bool(&pdev->dev, "supports-cqe")) {
 		priv->flags |= BRCMSTB_PRIV_FLAGS_HAS_CQE;
 		match_priv->ops->irq = sdhci_brcmstb_cqhci_irq;
-- 
2.34.1

