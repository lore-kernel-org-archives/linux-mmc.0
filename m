Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207676;
	b=VOmlsUuQ56Ohs5Nbinvz5UK+GPfb4a+qDXr8fbyrFPSrK2flRmJCstKCtR6ZTb2f3LIa
	 p1/EyjziVgzyzD8944kogOQce/Ibhkp7fLl+YwKohuINUn/CTiC2TRYF5CIgss79Q3zoQ
	 CDObGnhT04BWNh0RH1DHm2zfYG9pqs8mJqxkTciNkQJVrfy/osV6uahxSkomnnYVwReqV
	 um7t6L/3OUDGmk/Mt4ePFgbv2uQv99o/J4UV3Lt+mWV1fH2IDzo0jqKnkgm7VRef+ceew
	 CJ8wSHGdxDkPG0czjKkGjBO6tTtI2V2uQGLeYF8iW3YNY31k1tjeb9P9b4n0yZ9Sb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
	b=rgpG9EDevPRG8r7daLxeGt7CT5rR2grBZ6zeD/GFfdrdxSnitZhTJZVPBPfTfhx+aGBs
	 JcXMMqxI83RqY4xZA4Mq1Fi1yqTOl6gfAG983eqpmKEenopZ5R/cLnKiTiyVJuCSinmV7
	 y6IC3NC/pXFuEE036RjQ6L1MJiAKY1keZEaE3fT6G2KQ6ZHtp1bHj5hf3g169cnYxydwm
	 aUyLqyPA81ErYHXiau0ajsGTz1NaqCL0/rSL46g0vC6TDQfUhWu6LO2tOdzbSfZN69UL2
	 1i8J+Odsj6O0ufdJ/Ga7RQhOVUVM5VKStkXULGVqS9gN15KRbruxADQC9hSlfm/5DfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192FA606A6AB
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192FA606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FNIF7s
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7645998f8f.3
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207674; x=1796812474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=f1FNIF7sj3dbpR4qoVKGHEVpi9mViOuJaqfLeREGBfkitwocLbB4zDu44CxB1QdY2T
         2KKkCNruXxz8uZCDQHUPKkvHywiTWZoO8cEGUseBvmEkGpq/oi1KyG3ikn3EmHZ8IheC
         1aFd17FsuI9q3FALoSeIlPG5dUiNp5oHxtasTIoaRuBFpSrY9iqTGTYFbxYlmdiWpTTq
         +RoGWOzNTSCyI6KUbH5bLkAc3vf9LeQC5xGtkKRRa+gRvKYaQlrJTZ8B0f9FZoRlUh1m
         OUFigunT/W9N/CTvEPsoVB/LmpjEn/NzyMNTk3SUx18YSv1jUcrq1+MdNNWGGWgXbxim
         EFGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207674; x=1796812474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jh43YwiVok78MGR0TzYDzoQq2i4j5KaBWoytYAwkhek=;
        b=bQXzft9u1CYKJgDYYIp9bX95Kv/w8wXKsgK84YMeLE27GlhAj5bulqaO7+OX/spyJq
         867uHdJz4eJU8viDDg2CTSU0E8t9jDatMBNmVZ+/cXzSVZWqR6WZMCVpS3wt/s40Mpx4
         R1I2K4Ir6M3opzYwya9tN13+2IuqsXMxvLj38sTflhIKYy20REanJiYwT5W3WqKhSQts
         8SvtYwzffO8ZdZReT+Ubbhgj51CNfj0J81oV7SvMOsPgBKmskqKcM3DgMIwdgVCIjrU3
         Z5nl27evaQc66UHLt5RzWzjvWtOKeR/5UFAetpOvkQm75sADCPJSCJPO4f3e9d7x5HW7
         bRfw==
X-Forwarded-Encrypted: i=1; AL+hErEYYzrbm1Z00xzxK3+X59yat93QZsTuwii0YpkrHz2JTUYX7SF9RaKrMRuZJ70yoC0JH1dcejPaKm8=@vger.kernel.org
X-Gm-Message-State: APuU4Z934/JQV1GHqBjZ2avz9vgqPo9HnGbi3RsqoHbgMowhlWxjaeAQ
	NQjbYvq9Mwevh75AlcYUQ3Yckpqef9UEdp9e9mD9BsMVMKWLitDdutFQJBW9AfQ+qbg=
X-Gm-Gg: AZFdTZdXnx65fZRjV5vr6ur9okmLJ+Ux2o5QbynAX5JkWH+FtmSMkNR7ndTEY4pUB7k
	KQOyLgLKrbjqUEr6c1/+73Bf0IEcrfbpZjeZDWxrK2w8tHLH+nFcP+8M+29w3/+ja0QiZ2D97NY
	JoVlGUUhuOAZYNRZlrEIbGcM/I4ekUEnoTiNIP1WRWPdoPRnoG5jA+BA+YIoaQRJDMeLUkY/3+H
	KLqb7JEYFHQlx+HZMLP1bWos6D7qGUQTRe2KybTjGI77HdpagrAx+gNBJYRNEDRXSKTJ4fqZfpt
	yFi9HhqYwt1Gl5FypSxAoF0d2NGjmnRXWrKY16mfTldCYm4Ax17ii5HlrdsrCxeg8vcxTMFoU/w
	Z1HM466CJCM1rFkwuRjJaSOUbh85nNCASGUaVBs0Ka86MSiIT+YcakFB6ftYZCD5YA8n0GolBTn
	xgtDJRF1BMBv4wf3Iwajx2QE/DMIwBwA2pM0mSpH2RoNgHqajFzWqRHFbglayCDP5PiBwp4bow7
	4x/UnMrJnOhW78Kuk41EEAVoBpjhbk3kgNPxSGeyE1AUA1wOLKOmKPxvVLdz+PXAJu32cdqo+O4
	+ViqZsnlqZ/mOtcOcEfZ+iAkT7GvUAEMlW0hpLemHqL3aqHZSnpXge9Cg6qC0dwBD9IRq9mrMZy
	ukLnc73bPjbjhY9Bnd5/j24Te0oIIQilmWSTGdaB6PBMghnl5ITC2x8eyE/LJBYtwlDlisEHu4P
	3tM/B/wUCVKOEJuWRwiUoCJux+6c8A3aPFwkqonImrtuBF2X4DwYb1Z4QFBSuQI2jDjA==
X-Received: by 2002:a5d:6f1b:0:b0:4b9:15d1:46c9 with SMTP id ffacd0b85a97d-4b915d146fbmr46820663f8f.5.1796207674351;
        Wed, 02 Dec 2026 02:34:34 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm72763697f8f.47.2026.12.02.02.34.33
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
Subject: [PATCH wireless-next v3 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Wed,  2 Dec 2026 11:34:22 +0100
Message-ID: <20261202103431.3727508-4-arthur@aheymans.xyz>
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

Register accesses pass stack words to sdio_memcpy_fromio() and
sdio_memcpy_toio(). Use a heap buffer for stack and non-linear
addresses; keep the direct path for ordinary packet buffers.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 35 ++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2b6afe221268..1894359ee9b4 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -10,6 +10,9 @@
 #include <linux/interrupt.h>
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
+#include <linux/mm.h>
+#include <linux/slab.h>
+#include <linux/sched/task_stack.h>
 #include <linux/mmc/host.h>
 #include <linux/mmc/sdio_func.h>
 #include <linux/mmc/card.h>
@@ -61,14 +64,42 @@ static int cw1200_sdio_memcpy_fromio(struct hwbus_priv *self,
 				     unsigned int addr,
 				     void *dst, int count)
 {
-	return sdio_memcpy_fromio(self->func, dst, addr, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(dst) && !object_is_on_stack(dst))
+		return sdio_memcpy_fromio(self->func, dst, addr, count);
+
+	bounce = kmalloc(count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_fromio(self->func, bounce, addr, count);
+	if (!ret)
+		memcpy(dst, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static int cw1200_sdio_memcpy_toio(struct hwbus_priv *self,
 				   unsigned int addr,
 				   const void *src, int count)
 {
-	return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+	void *bounce;
+	int ret;
+
+	if (virt_addr_valid(src) && !object_is_on_stack(src))
+		return sdio_memcpy_toio(self->func, addr, (void *)src, count);
+
+	bounce = kmemdup(src, count, GFP_KERNEL);
+	if (!bounce)
+		return -ENOMEM;
+
+	ret = sdio_memcpy_toio(self->func, addr, bounce, count);
+	kfree(bounce);
+
+	return ret;
 }
 
 static void cw1200_sdio_lock(struct hwbus_priv *self)
-- 
2.56.1

