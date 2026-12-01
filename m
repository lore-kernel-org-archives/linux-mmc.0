Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114394;
	b=eJMisB7w7nNBhVVJ+aM7OsMy/kwFpiAyliAWH6r30RCY2yTooPSl0YCzcdHSqrHeX/pL
	 RmtnEqpMhOJDafsbMhWz7Gdf4bcVslghQfDVjmTzfk5+hAJXG/6M1ESbv67VZ/YMYjB63
	 rfdK1/sAUV98MzPpi32Ajm/aRezXtd6ntN7VGy9J7UQ+B9P5zNqW9ZNCiTBtDpyBlu9zr
	 90YAWXH/4fgI9n38SXcfFErehYsiLAsT8egcL/ssPVDIJPMDeuXWDN+KEKzKCoxxQRwTn
	 X6za/+il29Ufp6KHAkQwOL7x5GKdVD8Iq4pGa/vl4jlEQ+YQQU52pOTYPe8w0p75p2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
	b=xjbXvFz/uuuoppiXJZFIxMQadlRWil6CBHe453PpIeqr0/JbXzKB1C7gVsxA6PczRnPB
	 u4uGBYQrxOvSCvBIusJVW1iM+e9j9ZAv4yOy6CmJSPOAVKCW4Kab4qUhYCXE7V1qEbudo
	 bzGMLUvRhT4fwT7wpFPSMz/+CMD1r7TR3j+YM5QssRm9EWd4T0ipLgrGXCfhAB8Shb947
	 5GPmedx8vMv9Mo4Lqrnseq0rnQIsd3rMp0G//XA/VHhWWEPiZ1t7815YwRLRGhbhgTjgz
	 BiOTdWRNP1D+gNd2QQvAaSsssV09FOPMDCtUZXlyohkTPpkFEQmbwVYhrfQmOELs1jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4626560A2603
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4626560A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQvplWGt
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11038893f8f.2
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114393; x=1796719193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=iQvplWGt4OPSOZyXpjY6hEg//Z9kBdMKNc0/UPKvUxTQ4eqZRSsDRLWDau4fUX69+n
         uwghIDIwPECwFyEFBm4vTy6CSUrI4fRmsWV9+dkqcyIX9XowVWaXKScOv8hryCqgHtgr
         MvAryx4oDlRqgG3619KKXphObC775rLWhagQk9Y5LY2yOmoiPIqu0nk1jxV68F2a/jFG
         /PMj170ugBSv/qkSd0lL3dXRCFJEx/gJ78PasNl6XnZRW0Y7MhrEyopfMi/FXQbAIxg2
         i3mgclV7vtfERhjOsPV0JRbChVfgZm/Q1kkf0kj1tiM5UWA/UHrs7Q7GGxgoi9B5I+BG
         /uzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114393; x=1796719193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzahmLYKgkwq+duYqfMrghrI4A/qw4RHAelUpEtnr9A=;
        b=xPjgzt8sDQEr0JpXkENZqolUF50jnQPs7k18uDmAA0TDUJomjykHNXbtLKmUagYJF9
         iiICgSuk5qjwRGK6yHy8waxTFA0pMWpd6laY4UiUO4CvBeZG+8qLWjvLw2F3G2AMCe6M
         olRjIymCtrfsDIuIm6oSr/vu/2dMm8T4QWl5fz5KxM9kuZeL9b8Fz805u1WG0DbfEeQO
         cfHxCVqHhMWP0OnEX0rgAvr/cMHyG+rcyxxnKd1J0KPLr1yhcnv10hDGtmkXcrEwbHEB
         JFERQEZXR2Uf3j1xSild3Z/XJKLRmeEpLE53PYcsmNI58JchqHdYVZR4xbiW3BMUFx+Y
         nSXA==
X-Forwarded-Encrypted: i=1; AL+hErGO9mi3F+qe1l6PsHNyYSnWywbkJkOSLxR7GptSVZU44UGuxr17kTBhPJjeUe5k1viYIVseX0qNkGw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pfvk9eLoo20kz4hNulf1bYXa/7RZRO9XczTIIj5wtHntyqIjC
	T6oW81U7ygxnzIPb04m4KIHhWQpOoektFy4b3iSmT7fQSjCKdP12lAHWwMbxD9XbJTI=
X-Gm-Gg: AZFdTZdB6ipO1T0W7AMOIOsERcQFxNhp9yUcplrKflo18x9wILgAoj47zDzS70lkW+q
	bjuzHWjDO1aCeDwVJleZbb9Pt9IX3ikBEU7UT8q9IMK5OObyoZc35DgfMorQGrt6cPdhUJ0dAbK
	dHu+d2JXiSSK1/FAmyHKUHN7Rs6e6uYn9ZUKjIXTYvn61msZsT3wVgXvxoY43o6tC+SyGTxN09J
	enOSoQ8VvMV/fMJL5ugnq5+cKEf8JNYbiSab6u2Qv5PKk8yILIwDNCj3TFG6K0cMyQ8BFJD49+W
	MdT66dpKrFl8QPfH2rwtEsg45SLvlmb7gOyq9vKQnuglIAGze/9sD3hqGDdef9BBAN1UJ/xIWFI
	oBNHDvs/HsxDwgIISzCgdLWDss8YG0MYMnf+ozOHdzLe2tF1FUDlPiTkcmfYfR7QBY1ghMjEt59
	4xLNszeM1khTpEhxetpSfOZ410MjGS7ZE0AZZd6a7zslO7KMJoTuTRzapeK0TRsIeSytqzqq2ur
	ZvZaIrC0qouzrrKTlhBljBhsls0n8/RFglwy6p8bqkeXve57wrhmUHovueb0bGaHyAgrYeZlB7v
	OsC9d9YWdfHE2+wyPHzEY8leMvyQ6W+hu1wB38GCY5mxP4Cj7fyMsdbJUntYoJ61Ff3v72o28gu
	5KSnq4c5kCPFVsEeDFHgwIFh/PzByCnZk1FIrAfSWX6KfYpjHY8PKSwc/9a42adi/0n1Lz1wJpZ
	a+AUGncVUFDaRdne+naR/MHk7h+IScah61e66foM6lTErzlqaXHFIwZyzX8CGfEAhFrQ==
X-Received: by 2002:a05:6000:4303:b0:492:46e:d4ce with SMTP id ffacd0b85a97d-4abb2168e19mr67792691f8f.13.1796114392507;
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859942f8f.1.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:52 -0800 (PST)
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
Subject: [PATCH wireless-next v2 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Tue,  1 Dec 2026 09:39:40 +0100
Message-ID: <20261201083948.2283803-5-arthur@aheymans.xyz>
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

If requesting the GPIO interrupt fails, the wake reference and the
card interrupt enables remain set. Drop the wake reference and restore
the original CCCR interrupt-enable byte on the error paths.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 38 ++++++++++----------
 1 file changed, 18 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 1894359ee9b4..dda201e69735 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -143,37 +143,35 @@ static irqreturn_t cw1200_gpio_irq(int irq, void *dev_id)
 static int cw1200_request_irq(struct hwbus_priv *self)
 {
 	int ret;
-	u8 cccr;
+	int err;
+	u8 ien;
 
-	cccr = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
-
-	/* Master interrupt enable ... */
-	cccr |= BIT(0);
-
-	/* ... for our function */
-	cccr |= BIT(self->func->num);
+	ien = sdio_f0_readb(self->func, SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
-	sdio_f0_writeb(self->func, cccr, SDIO_CCCR_IENx, &ret);
-	if (WARN_ON(ret))
-		goto err;
+	sdio_f0_writeb(self->func, ien | BIT(0) | BIT(self->func->num),
+		       SDIO_CCCR_IENx, &ret);
+	if (ret)
+		return ret;
 
 	ret = enable_irq_wake(self->pdata->irq);
-	if (WARN_ON(ret))
-		goto err;
+	if (ret)
+		goto restore_ien;
 
 	/* Request the IRQ */
 	ret =  request_threaded_irq(self->pdata->irq, cw1200_gpio_hardirq,
 				    cw1200_gpio_irq,
 				    IRQF_TRIGGER_HIGH | IRQF_ONESHOT,
 				    "cw1200_wlan_irq", self);
-	if (WARN_ON(ret))
-		goto err;
-
-	return 0;
+	if (!ret)
+		return 0;
 
-err:
+	disable_irq_wake(self->pdata->irq);
+restore_ien:
+	sdio_f0_writeb(self->func, ien, SDIO_CCCR_IENx, &err);
+	if (err)
+		dev_warn(&self->func->dev, "cannot restore interrupt enables: %d\n", err);
 	return ret;
 }
 
-- 
2.56.0

