Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114399;
	b=zL9BWxSjWiTL7lJXlPqzyFPCZ5XJ3CsNwAIwMDlUUaEXWVrlU8Ig8HuM0SMh3Y3F8NiS
	 9rAeLnUeGJ+9KENH64u7jw6eX3jclVgRmOltvgeXDp1CAMC0e8TcOFzgRq2ajichj/9lU
	 lmlmi+mV1vhecXXN1Q0FOMgrJfruX2EhbC+cywO1GE95hv5AoLWVzJNcWIXpeD1EIzm1o
	 HyRGbPy7dV26c1u2B8A0+hayqhzmza+2jRFH0Z2oGJYyR+ayGSCRi3heYQ4VriER90NNa
	 9UAlbCz9Wqr7/bvb8mFjfP4VT8F7hp2+B6qrYUESZYJsfwOgAPIl5yyW+5lZQdQXe2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
	b=wNdD+BrGAyVJKXspPSXYnyZInd2q3ALRUQzEqasM9U5EsUkEjhYEousx+5F8tgqnmK7I
	 iFiMP0EpbVg93xsuYj1nl1dW9UjhkuUQumG0fHVFJBN20hY1piaUEVj+czAcJ7JdCFl3y
	 VnMzcFmOcAv1mbJ63s8gJvKVmHgCQRxriY7t/m1RMQ86+bEyZJaO1/s7A5jR3dlUKwo0Y
	 uSCFbb+MhSStiFNUZMu8TQ+ImLRriMclNYuUpbPc8Fjv/KWtwpd/GzWAlOb4CoRvwewpp
	 bp2AbXVYn/YkMPGWqxcGmNT5R9ePpFEVtXQwgp6mQwmH9W89iGaEvarZc49ZkZG3d3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B01460A5BC4
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B01460A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F3aWMDAL
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso106909025e9.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114398; x=1796719198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=F3aWMDALXu5DgHXDDoQKH/MvQEsrafVw6M/94yW4I7wCo4CCI5dQxp/aYx1RJMDxCB
         TudRkSM9/TzNboZv7Bx7CYVX6VUUmB5u/mkSHM0zcT985eODhsXkWn1IHtHAMEOFDbZJ
         Q+F/I4JCrsqoJMyAfrzkWWUK7zq3Of7o/F1yaL1TnxOTxR+t3PbvJKLR1zJl+vRT2apK
         5GwDrwMm/si8Xct4u1k2gVMvKgenACRco8b94mBkJaesJMbqdbN0hDv65oGPd4YL4eg0
         57ADKmoPzfHKb2u4tT1bD4mL2NPQ1yIZQ9hsw+JWrymR4cQ32u634dq5c72cDueRZNsJ
         Zw6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114398; x=1796719198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6dIUDcDpeYng5I1MFZk9aWiX+l3ffb5haQ8D5N54s0=;
        b=eyj5i/8wTREwhFxBdC5tfY+pR4h2IlBlxMTDul65Ztw3SyY1auaCi8rtRai/G5w7lW
         See5FYYunJTrLbS+GftqOAAo/QcPjBCsSHTweD2eZ54B6zLX7r1kQBF6q+/CsJdopEO6
         PcnQv7hqJ/ijEgc2ymGTgsJcaFUorbZDCa+1rwg50hYDwGnwKD1T66CFjOQrp2zzjJen
         Uu5XtpEQLoHVCtNsPJoJgLHy5fqg8UxzDWuTs/bkXQkqTVdx6pbjT/+ulAmI4sA16w/e
         KPm4PmscJ0ySYhjX9Eyfj6EHTvwny/mlvz1zn7O5lTwpM0nCP/LPN7nr1fPQxQWfS/w3
         Ujkw==
X-Forwarded-Encrypted: i=1; AL+hErF4YI1jyIClWS9L9XR5fImJXT62Sh0Vrq3feWFnH1ynsiMuFLTcIMO1sqtyn1LQSWvafNKRomhkakg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+peJFVr629M/VOTaAiHC6dPui1eN3B/jR0R4h7mPIeG/V/Tk5l
	itYiYibu2L6UfB/TRGAZD67j+nmSjrqBxbppKXLMF9nrUC6JNuA9kk4bwy87x8EJjnM=
X-Gm-Gg: AZFdTZdvq+DtfyXttO9o1fi3A8ng/GHdVDb+BskxnfQTm3Ep0zC/PImiuInqEkqZBbW
	JYHKzE25N61myKJmom99CbhCsuubGiab6Q/etz++sA0mdkVvVOZbtpUllJ5/RvAMqtTvf0SmVFg
	cuGGMEqO2ngoROox2rUyxpMmOQahN7QY6mgGdzab2KxvlXuiJ0g2EFyRVBsghiLowEtLuw0Cmo2
	LM175DEsv59j5I4usKimmyjsiKzJDGuqbSLBXQ2YoFpJuJnhyH3A/UZHXu5EsYq7LeTr+7T0XKq
	2bFkVGXqQR75QPW37GJ8PUsZX8GviSU9vhT2awqFCFBtvj61XFB2t+TOv9ofOReruW0BOe+Mo+K
	HfQwo42wzSXmvNC2ekNet88ZFrDytWC5/HOYfPJZBrDqU4e1FDxSEkNM/y4RyN93VSjVJZUauFT
	u8jDzjCoMZRNBD8q0GPsxtz0D92GvHbfDeKkOJukBKvrFItplzgFgiwdw3eKnUrxLuZPPK6k57k
	OZtvmqlA3JuOKFmmpG1FEDuB57QL8aRlB9WHT+hNgVLGds1lg5HJi0jscvYKQMnSWsBeehvPe0K
	64CjkVrau0tukOZc3WlktvBDJPCsGxFdxtQtVwkNs8kl9D5Buema4QYo5nwDSVG3qBCQ3zQ5Qo0
	je+LrDuOJZggoKAHeBbPzssFwR6yarfbhoNOtOVpRtD6Ejt+T3Am5wudCWgLuVkG0EIBY12r2d2
	0LT65HJlLbcIcvKtFiN5rMlH0dOPZ4vRU0ytcG8bZd5CdEXT2FUphoh586ZNOklM/uvFw=
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr770517175e9.15.1796114397689;
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1060184545e9.12.2026.12.01.00.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:57 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v2 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Tue,  1 Dec 2026 09:39:46 +0100
Message-ID: <20261201083948.2283803-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201083948.2283803-1-arthur@aheymans.xyz>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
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

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.0

