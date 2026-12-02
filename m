Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207677;
	b=AAXU43GDUMv9DjbUbnJ19b4/ALYCNZY/j1prdekNGUrVl7VnEogfhb8umZq38BZ1ZOnO
	 UsIIfeJo8g5mJGJWt7zWLCdWGpgmdLx70xQ64a+kOs/36Psg5c+uEWaafVRSdDiG6Nv0Z
	 CNRj6SFNmcK/flYrnrsR8zbSRZILbHQ3w5yxIIuYZxGiHspcLdLQheSAF+32cychTLgm3
	 m94XgmjUW2mxMyLUNk+Y4eezbFFXSLkF1i3JFMHLkPQAMdooiKZTWyiUyD+RM05YMhYRK
	 Y5xeFqwk2SMEQNlC0IqU+M+y5cQlWtWjjH5VrXnvjak/v8rnLN7kQ+pFa5ajmq2yZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
	b=RbYDS1w3pIrIIplKFg2B+zktPH9qcSodcgyBNKtIM9jDXRJLng8BlmHJR/VGOl8yDZsH
	 gIzuRikAl9OFK1tWViArTh3ABpmr0dn4Y75b7yqWfkZ061jRwdtvrJXybUqjTrNkkK2Q8
	 AyoYRK8ruI64fyg0KVv2kXCLtAC5gl8EFBbLADLzSGtfjaqSw62Z/H8W/fOhfYLQVHwsK
	 E5av+1M4p4bmm4Z8bg9HYuW4Ik0A/1HfGoVQDlC4GGZYURqxJCPUiVHpVmgQ26lWkP5mk
	 BVgBCeSgitNV5V+snSmegYZoo9X3jiWAA0P2hExPCqOFJJRBR0inC5Ye7cue2VV7wIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C945E60A2601
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C945E60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCH5zCiS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491971ac844so11204441f8f.2
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207675; x=1796812475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=sCH5zCiSctcNEhJgo6J6+iPfhugspm1F+B/r5dvtiOmsNelR6Ivlh2Zq6vtWkX4ytw
         6ZhwmZZuM/Q1oIsvvZqje/zR6C2C48jmyL27eXwP0VaJmFsCu2aem7t5neSxbBWvVWTf
         ikH31KnXupzqbD/f4tQ3wOC4k/cNE+gsfGvl8AtuSuRzD/VdMRJX62lXujm0Vyi9I4Na
         XySdASiYkeUCCVIktENYUPi8bLChSXSIfbSnyKeSc2epYQDOPAf3/1fl5twVI4mipRkc
         0yGtdIyRTgrzvfZTji2UFD0oTlPDUxfb/WJ/zoqapqpVm6YjR+RFTowxTzJnscFPQUtG
         1ljw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207675; x=1796812475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVXoTBiNn3sFKbtfZ7T4sRe1XzsTROsFjJjqwxMWZh8=;
        b=c76aKoQ8v9oiWn9sb9XTwlAlmJcKHzSJR5mc5YwFbt9JW1ArkYjtbc69jhu6rMvkss
         5eT4ditlo8o8XdTi/TNz+Fboyz+/fZ/RYeVYf3eS8UI433BDqs9yewqtKFys8cPxx6Ii
         U0yjYVA3o1GySGv1cf8kMxDsgu4SGr1XFN7NWjjEc1h6Ix/fNMVxZg/UZi60paWBNNjt
         A+dh5097ZZbELu5Ayz4wG7CMiu0RceF187laYc9gYL3kJyzjtIXIGEOpBv4wQffDLEEH
         r2K+zpJgy52ABT50yltp9RjRhcNGfFqY3t6KJ3Oo3kyG00ncxY0D393EIMdDURxAdCcG
         r5Tg==
X-Forwarded-Encrypted: i=1; AL+hErEsU2Taenc/d5XXBbPBsz7uiwYUW3lTrAXpbqMd4GVBDZpQVG0B6WnTgHJC9elm3+U8K2vlTjPqPbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aEGDtOOP38bJBaDxu0eDoSwa6LLolV0+0BmOLSRgvXi17SxRK
	5WISgJ9oVLooq7qqGx9XHE25zvrZR4Ry4/K1nfwuHOUlMLdosubq9oTV5vaowgKFCao=
X-Gm-Gg: AZFdTZck/ad0wszpoH1W1e+yrMs7qFbnHaSXe+rMY9H0fgIHYjNlH8XEqzL1Bmxf/Lg
	ARV8oRhMNddsEoSLogM4PYlDqyBYg2uA6uoVK1WhhBJe+QBycfsBa7FCr+Fj81/zTYXOF+ss+JI
	MyBhq3Iz/ZevwHIsHw93viS5GDbf+ohnkKXkCRX0hUzymv+SDGXRH/i6UX45AIFxoKQb5ctK5Fh
	DEaIYFjv6v0Q7f8Rqm2eG/vKy85ZnQ9K9oIt7AiL+aZcZFPzRhyF/GGiRfVcqtKTuTaZiU31RH9
	asTiJnIPWe2lYy83834WbtbNq9qh3aCNbdg9dxTryN96ReWcqpbldk6aBtabOZ3S5EZiRV12oez
	wTEqmv/eDrtn0tBDZNkvrmhYFofxogZ7qekY/DOq5BojHUUUi/qYS7Wq7zgvXQpv2tjzeha204p
	jfnJbbaRlJxlpke113hR1EcTXCaSsgv62U8UzmYPc0xDvQbNeprNjhitdq3awpkSO21VmbLRCvL
	29utG3AFYxvVSSNlyLcmaWzmNAIQ4lRNGLSzIeFm6SR7pqTXLlgRXmr4PYJ23m1rO+0YTwFhgWh
	HJVCZ4RQvOTCP0zVHSawJmje5Y30Ep8pjBfUwYJr/82TvyCkaTA+x2lbfilq+Y6eFOqk1wy/HwP
	Fg0aGPhlOeRclj3ENIIHbT7UxqO0PsxfFVLXwHtsu6k0X19rjFOgSOatdmpGHjqyRlHV/XfAPLh
	DE/+wRXhon0rVqe/2ITNMurqWiRbZty37XnY2zdN8z3GB0ucPWhdp2BTFU+DOMplG+8g==
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id ffacd0b85a97d-4abb18cbe21mr76892681f8f.26.1796207675037;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm75374594f8f.1.2026.12.02.02.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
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
Subject: [PATCH wireless-next v3 04/12] wifi: cw1200: unwind GPIO interrupt setup on error
Date: Wed,  2 Dec 2026 11:34:23 +0100
Message-ID: <20261202103431.3727508-5-arthur@aheymans.xyz>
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
2.56.1

