Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114393;
	b=lDRbvt+ow+a1T9aBisXTvpnV6SvRhrFTk7nTFKYA0ag5zidORpiSno9JhWYNSN8KK8NX
	 hAXLp3rCKf/xYrb/hS2nQJkuNlUSAVATImHbBZuSTUkjwDbmyI9cP0QHuEdA+WLPwRTOI
	 pwv5hQsiP5kD9PVtSPMitl6DB701m0MjQhkb+FO+TzdBtzf22DXl+i3+VZ8L0bNRHUZhJ
	 IA8iQPLPknD1QqNYJvA/WRKDjiq9UoiTRm/ebVf7V96EDE0W9fljZihQYLK/ELuvxfXq/
	 LDAwmrRkzIPDEFsCHfDFL531rtD5V5UBr1XdTp4PCoKUyYCepnMfPEWeZhd2BikdseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
	b=WGg/+MdQRGIw4IuqTBzK9FqC628omCa4tvUt0DbOjJ5QYCunqZRa18kpbh6VZZeP9zYs
	 txJFtKAD4ZjXuAH+wgRI5iEf1fJuL42I5UGifKc3TQsS59066acltU+tNX4qpdQSTbuKY
	 kDzgueB3TVHZ/6CHzlkR6Jzy57FPsOukQBoueh1NMsLaKNyPzkt8NULrJXtK0WjS68pBJ
	 cKtELXsmirMzpzk3IBWTtGdV9/z6D7L8+K93lt87nVgbKjWUstnEvEOZ3ctY8L+ICzCsg
	 78uMLctmYIsylVaTUEwN55i5sPoixsMBkeSjpfFtN8JrIWuS2eqb8FCaL4xZ7LLPt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B51606A6A3
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B51606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ei6eOnUi
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so69427435e9.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114392; x=1796719192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=ei6eOnUiaPE2Ombt6QVFXYCOimKj3X5TPj/winkAnmL4EX0JJbdj/vyr3rBiY6v9o2
         xhT0A17XScC5UL3XxERPGLMmj3zGFyvEKSk5X4GdNmKY/qmBcTbvC4NxNkknox0kybDU
         gM7N64JI5d5UaL3AxVfYUzQIqVOG51r9PxAb7SxOnFULCS26GkzL7Txt+jkXY/wqPzXu
         OEZbWRfZ+aJCO+55Phq5iXpt9Pr+pe0NdLlxucPApSywzpI1qyz+Ts5onEOjQPTwnE5r
         MCV92rSmwzf8Pu8uRZqtaWJ5i6gijzJB/dM2lelvwt8ZT4ib/g6qM5851lqbR4FQ2kBu
         lXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114392; x=1796719192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Nc5mUAVrdLn8aoIh9sBilyUijd5KkfYKj6hJBHhjbw=;
        b=UnvS3Nlv2MlZ/qcolDOXRYCd3LYeT4lPgpt4w+mrXJ7QmqADOVCneOijmKplZMlr7O
         gip78Y4DTwJKh/FPBLdP4aD/QfHhR6wvGf+FF2rb3FJndr8NY5sUhsRlT8MQz2AR7Vi+
         efBn0rBHMYOiDyR/K7UWHIJn+rl403SvF2h2qnvoUuLi1OP6UIw1gdzwNsZ+a3ZKWNdq
         b1AnLZnIDqvENEJN6Ia2iKMYsOQ2i0BNfn5y+y/ksXqZ8SxKVPP8BMzf+F9t9kqGDnp0
         nAUTQcp7NyiIVfKt/XL+7FiM+ECoYVoE59lgSdpchtgVjr38/DQxu1O/1NhCeLNrQrAu
         XSfA==
X-Forwarded-Encrypted: i=1; AL+hErFyxd7aPVJ1M1/RD2VhRCaF1hBjnyJOaqnZOtNmJsOAKzBwDsIP7NYoL0Kcu7Tx3Rt4rXg06iEPYOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UrX4Kh3Bj2le79fZfnD10G8ExAdZTdSu5PIcM0FYX/QJtwZyW
	Y/oiEbd3IiE+5SKYDjuJR2ldSNAywFdd2n/qUhEQrfLMb4HY1wUz4BS/TsYQcj6uXus=
X-Gm-Gg: AZFdTZcp/+eFdFgp3Ptw/ChL4Xqo6LvmkJoQhpFn8Qf9ZNEVJU8pjdGw2YPvb47VkKZ
	sPl85DAb1vvMSFvyPijE3pHswQGiODInII0PeGnOIV1JYRttkd4e2GNOpy7NSGR54Hvn38eN3vT
	zaqXm4n7wdZBh8gHMINkmR2QHoi9/RCAaNAxmujo9RzzMxiIip34McOkaZUJwoNiTtBrCFGqz1f
	TOVA5gwg+0r04TlxIZFXVuMiaRx+/n+Vde/mIFVDPT8NJmf4i45APwR3piYRIoAVZIESxPjwgPu
	eo2KlvUCxkNUO/+97GSP9Ib7fLvUoUYKJy0AgEjedO9/REW7K6agEM78Y2CeBUFsdfUBZ5KXIe8
	2H0AOCOCC0TCCzF5Exy3N9OSGxWSCJPwEkjgKWD+JqnB+ZhbLcXWuzgI+SYqdy9678QhxJk8Nd2
	J9vYReYW7CCLwwICZ52nR6byXFqu4vEV86nDS94tLSUw5lDWcTy2DYN+zF0UrOPh2Ufa3HChBrR
	LRQ37kKimSrN95KvDRVFrnrobztX1JFAPbgY5xeNiddYfYSsdkxvl2jPCmsRnMAGroZSRXRCkEf
	fN4rvDsUm8XcPoIkPvyTmKoPju+gOTm6+y1q9jIo2oTuZEwL9g70RS6POGNndISgwqpoWts2AQR
	SCs+FPfKIh9jUs71KbUdDVrTm7K1qiE7aczS2KKIRN2f7DKwYIV92w/fgzhubPt1crkWfcXVgu0
	M9drISLUmuFmTnPHmIvcAMaBdHH+YeF/L9Vr7vr7yCsw0sbMEQpbdHci89BjJPeRQeTw==
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr715170315e9.10.1796114391646;
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm335063725e9.4.2026.12.01.00.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:51 -0800 (PST)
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
Subject: [PATCH wireless-next v2 03/12] wifi: cw1200: bounce SDIO transfers that use stack buffers
Date: Tue,  1 Dec 2026 09:39:39 +0100
Message-ID: <20261201083948.2283803-4-arthur@aheymans.xyz>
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
2.56.0

