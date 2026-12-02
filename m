Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207681;
	b=W1laCm6veYGwX+LO5obAqI1vzTMzCr9uOX204ffDE5+/DxFZqbgJ3rn8RjRN2z8zwGAq
	 dYLCPlYZg+Zf3Wsp39tfpEaZrmGRX+6YfizOevejp7jxFjwEFngGEZ80fnN9StqU6OQYS
	 AOGJIHGaz79bTIgbT/tNHs35jIsYsyOtlR91yKgI2F8zUt+1lo/WtCsauyVmtdQyBCL9l
	 ejAF+zlmWhL8Scxz+7E82V4xD3UMZ5u0FJx5wp0zazlTB/V+orNe2GPjKdfQAABmkxk2W
	 yrcdev8k5bAv2aSVQBqGcCs/B9lQtprtkbbD04UbhSwsNQWpfHX765QAs9qxBOLcE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
	b=JgJ6qlUKMXsjj2rF3P0gYLpfVZl+ti3X6fql1b+NGo/JQuh6W7TA7gWAfnjVGktfpR4E
	 V1VLEb+lk8uRmpEpIMEq8jh+dwfoDbr7PPLZ0XrLHELTh/T95L+H3D7sKdYXknvXALRPB
	 F5dDcVm5Xmsd7J3Z3Mo+fH+dwjp6xO688BQ82iIm66PHVuqFU70iuvcun+S/Vi9mO7rZP
	 zjPQxohPKmDuGWxz3bUWpGgdWqr2mo7vjiCTacFe2UI38rADsNNE/uxoCNRTScpIN0qoj
	 DuiVRJ1iE/VyYkrkKiM8vQVo6FrhUrDTtbgoE9RN7d7WjbbsCnRQWjot/vj/Z9zQN3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kswow0KL;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2069560A383C
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2069560A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Kswow0KL
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9281951f8f.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207680; x=1796812480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=Kswow0KLYPZkTVgg5iY0xCOcATsQJ8FjeBnh0JS6f826TUOL0fEKcAvusWeT6X25v6
         xi6CqpwCgaPwU9bMP3z3AxBf2morzMRfl0Biuzffzgc4VsVHU1TZnLIEDILBJtOk3ddq
         XxaoVyGCBWU241pfWkSraMAeOiXNSVdHpVw4jFFH8KgbVsWT+vduaMEn/7TwQBg5bTFF
         93evsUdvKawi3ZEUEEmPrFEhFS4/3AjJf5/SSEufm5PBZfzJBDHTb6cHUs3axJorgz0q
         qGSfX1MjYf9z0A6L36HUY7quqSjCsx3aQEnP+IxSgSvoj9dudxDIFlQ+JtbjPLfZN/7O
         w+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207680; x=1796812480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=vb9FUya7gkzWs1mhqP+NBtZ3dBMLyLJWS8+vKi3ZcEDY/8ttMmP+75xHBRrpYY4q2X
         NAUVUDNkXUkLayEaVRpjy5i1aYCDEq2jl8PweGQZ6bc571mVnYkHvuir/dUD5xykMX8x
         suIihdo3kmeqlHssyoAge1+YjsSvHggY8FnTYBg2LcdhbJx0n9JKobr049P3mjrRD1W8
         JmCvdkYwmfEH2vsUWGCwmZT9MIoQ2AzGGhzxrowyy42tmamqYiRPfFgdWJmcxVm80zLj
         8tyu1qYee22rRSXkHcLn9dW13hgUKikLoMTjPjiqmAGGPbr7sNfHDkzMhWzcqlp93u9M
         i3Vw==
X-Forwarded-Encrypted: i=1; AL+hErHpsLLxOBY/4MyzEI43chGbUFkSYeryr5tuPcz0pFuWDMSKul++5LYi63YgvzaBkP4jlCxrZoGg6zE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dijG3K4b/IBIBQTftdJEsRwrvt2fxvLhb8sNNffGEGKMWahMj
	/0NRizR7aDzZKIpciCxhq6aJcKFCwFpLJ0JaFJX7B4f63SWhI54kF7INluqWT5rrIo165pXA2zF
	P5l3Glgo=
X-Gm-Gg: AZFdTZdNL8L1wvlnft2ofK1VaR5jaRV1Pf5NNBAg/DKfbVlfbyjuWlwfv+mkr23ekRg
	HhzuUhh8w9jmnPv8pyqf0tE4yCtrPsbedvltbnCOiZelw14LLurULqjAi03bwSBH284tsfbqXbe
	7U1eVEe7zhxBDGXWw+UmnBdm3fZHgmQNPGX04vMoN4f4pjO4fbpSzIO8qZHXwiHYM3WIz5ztuQX
	VQ8gIV0vO9+dhbOQSEe+Mc6TPCA2CwSiKOKnYG4447v0PPif423aj75gT30izF+UCywNs+GEboI
	0J2nDRqUoKYA+23FEDSX00D22QsVlg5KzBWNdh9EwQgG50TaYfDJZRcPW7xJ1CLNKT6U1/7aNBf
	QLu3+rwvBmgkdwolpDFXoG/Nif45CDFrmgS5ah+CZxlUox3F2wYztdLKXluuh+A4rqMrrw6HqKx
	Z0bhWFNJ9tHsl6XCxID7Rs2Tp7M1/HtArsJxHXVu8hF4oF+t3apJ7/CFMZqgaTBXsVipsniKoYt
	lkxZySL6vBWPLxxXHwrm2FgZL0Gau6ZHWtalrgD521A1CwxBp7ZR2aFzItzu2wDR62q0DMgzqIz
	U3Q6CyF+ZJJl7FB6qtsmecA1crkRwETDw5pqTfoS2TKsh6nVbFp+f38G+xSDbErQVXq1WXt1IVw
	BZmAXsyG8tEWmKG8qgcByFjqvvxyionrhaFNQctbaC2SFRVtLMMfMd1SBTCPP241+MujwAW50kp
	Sy1/jXaR+W86CILpDxmU6FHLwvPySNPBMg6D+jlCHWIWExMejuthc/KkOE8idDzH/6UQ0=
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr56805973f8f.32.1796207679491;
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm73585160f8f.6.2026.12.02.02.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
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
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Wed,  2 Dec 2026 11:34:29 +0100
Message-ID: <20261202103431.3727508-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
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
2.56.1

