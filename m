Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207678;
	b=Xqxwxh03Txdvwf79+M7x1J+BrlI77j7COhQp76JGdiyi4BUagCLBQg14i2VqjnwHkokj
	 Fw47WS2WQ3x3vFa/KilWVHM6KNZC9gxX+yH6W9P8LPxmWRbn42ILSlXoxadq1CIPRRkL1
	 VpGhYYlLZVTEIBepyQTDTy9TZ+zBZ8oQJss1RI8f6GdzqShPg+pb7vKeoKJjP3Co02kbJ
	 +Q4wEfqMhH8tBEERDdEiLzOJcpJk0OlizV1GmUW95ZOLcwBheciKJF+3ydM2kfjo4BaJ+
	 rwQh4Gy8aOF1YFRtt5/y4dIcfoluVPlr88x9p3huKRH3eoyKKXi7e15D/pgjZ2ACFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
	b=bi/iefQZGuAqIg1pviRJbP8BFb5O+lhd21E8QHz+vpqu+PNZfUW7T1y+2wBX+93jXh0Y
	 MI5LOPh0O/ETTedxoB8j/yObjPEpHotaTUTEHUZxUr6rjszBSDde864JjDihDyFhPIExd
	 bPiuL6UKf+GW0CbmU1oNKvLryKvrkN8PdsvSiDkHJZ35BZ7FCdZ7s470fDNP5ArqGw60u
	 tJW5i4B0Jw0PsBq6u1tyNFfiwHidNvkaN8e2qcu1duKSYMO3F+0VIbhLX/zUqyTbUO9Ji
	 HhI/PiRSvqWExgTwg/s+mkOFaXj6tw8sd7NfWMgnhKiip2iuprPxhumq7v+QEqNuJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A6860A2600
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A6860A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S2Sp5IU7
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso68230115e9.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207676; x=1796812476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=S2Sp5IU7Sg4by1m0ok714ON2u6ZZnRIkN8EvtgmdzeKa7RK7K3Cj5hukvsnM6H4gQA
         AAYYyUHcTKmvKMpTyAo99N6qHrequlQxxoFIsXX173sA70euDO78fntd9gYPjkXG50Gl
         XKF2xv/cYXNUOJ/icPMUB5VUyZH9i3shgJdDJFdfAj/74CazuCJ28wxNi+4bAZG95//N
         HGFZAP8qLUwvll02ySl2j81cIYfQvXDrQ7SL8ymJ9QjcnVuksTdeFe0IAODZ/mYtbUQq
         Ocrsodm1bLERztkj6fLTckmFH/PoF8STpCRZDa/I5v+yTuAUj0c8ADU+p+z19HwJHxuz
         35uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207676; x=1796812476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vGdXIKS/Ett+tmOvLMZ+kZE+GDOsyvc8coyXFL3Js4=;
        b=lzWOUF2Ol49wKpO/OWtcfK7H3jBAzOiL6V+Fc9N5uLxvTTKGN+AokbfT0g4rnym3Xf
         53QB/+3cPhECvHRKD+KgSWhOojyzaO6/bQkJPwkHIzDHkhbadnSp6jQt9XkbsuQDOfAw
         330bxdlzqIZv9rb1j6siSDkYFYIg/pj902QLJTzrMxUzGi2992jbi0V9APUzclMWo+5v
         ADBw8Tn52f9bEDFRIEj9lcy/kF3o/bfm3C4cw85eENJqfhIBcyYWS06n7R/sVneQvmlA
         RwVZCvNFBbYI0i6bw2FeBIT8Hg2y5zNIv4PQqcaRfghfomQ9GTaXFCJP/FF/ClRrWnHp
         kydw==
X-Forwarded-Encrypted: i=1; AL+hErFEPWqU16j01dg7NeSCWI53CcYVMAh5VH+VH7RET2Wp+wMYNugFGvQbftwsiLkKXj7lkVwymHW4raY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R8VpLKfEhNZgvDgSsQlqfTDYEfBNIabWuKTZ8VDdavKcgSC1t
	rOlIaYviksMqEU+UsdEhJeH+Z4HKlWVI6b8hECH9UU3PUm5lxBrQT2VReSaAMrF1Xfg=
X-Gm-Gg: AZFdTZcUdRRoTb5waU7LI2prk+h+HW4ZpmsV9HFabTQ666EHmgM6v6qEA+082DqtS66
	16897w2wjzAj3jkdypmhqpCNc7Keo/ewOmD6H1oIT8wjvFXI8uiOXE6Y7kgDqY0yb1Xe7plAgnC
	/B1BYHe3Jm+JTsHZv8Wr0wLl0OEnmLdVfnlKwmlgIDagfOq6W5R1as4PEtOg41e8dMTHG+m9qDb
	EOS4hOubue73f7CpKgG/4F/Wcy3WqzgNEQZ+rSHLGr85LTEITcgtlBbBQIch2BwB1OcaZlMcyMA
	b0nARKnhcNdj57ZBJv0fxCwTMz/Z/yreKAbpiZl6DlJL+DxHZr9b1fvA9Jhw8kyBzO4hD5AdlAM
	ZVAoCtoGN+BWRJagZNi9HS2vIZxLCNsui7oZ/5Vj06AAqAJBtszPC64yZlX7xbAgpKOsE/ny4hU
	yaEUjSjqjI9uCgd1AqlfmUbZZA3DWtVdcjhCivtE9mFfq2vP3RLtXb0CywW8V4PfDjslV4q14tG
	R9jkqXcbTxoCO+iZ2o1lOBNl9dW/CusXFmVBjf3SSZb2bAE1byrZ2VzVnRuoVrmCpLApM17UAUe
	dyXEuNv9Y5SDptNaadTygq5ILaBWMgw85xf9NxijQVadYkqesuQ0QkoR8Pndb2Ka8sMIz/dr0nP
	dmwf1DCsAQWSpkt28DA4O9VSxLABLYYPbI1x0004kCIk/6Rlj+0uyaCdM6DXNfs28x+xot0rAx/
	qdCw5l+hBnxfqSfL9C10RAw+GCBOWG4+SYcwH263PXsBY1vKRFoVbcWzNWFFOF9x3zRw==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr827718205e9.35.1796207675871;
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a12acsm1098961005e9.8.2026.12.02.02.34.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:35 -0800 (PST)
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
Subject: [PATCH wireless-next v3 05/12] wifi: cw1200: unregister from mac80211 before freeing the interrupt
Date: Wed,  2 Dec 2026 11:34:24 +0100
Message-ID: <20261202103431.3727508-6-arthur@aheymans.xyz>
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

Removing the device unregisters the hardware from mac80211 only after the
bus driver has freed the interrupt and cw1200_core_release() has disabled
the device interrupts. Unregistering removes the interfaces, which sends
WSM commands such as RESET and CONFIGURATION, and their confirmations
then never arrive. Each unbind of an associated device waits for the
command timeout and ends with:

  CMD req (0x0009) stuck in firmware, killing BH
  [BH] Fatal error, exiting.

Add cw1200_core_unregister() and call it from the SDIO and SPI remove
paths while the interrupt still works. The interrupt is still freed
before cw1200_core_release() frees the device, as the handler uses it.

Tested on an Orange Pi Zero (XR819 over SDIO) with both the SDIO and a
GPIO interrupt: repeated unbind and bind while associated no longer
logs the error. The SPI change is build-tested only.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200.h      |  1 +
 drivers/net/wireless/st/cw1200/cw1200_sdio.c |  2 ++
 drivers/net/wireless/st/cw1200/cw1200_spi.c  |  2 ++
 drivers/net/wireless/st/cw1200/main.c        | 13 +++++++++++--
 4 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200.h b/drivers/net/wireless/st/cw1200/cw1200.h
index 48f808cdc1cb..6dc85ef6e0fa 100644
--- a/drivers/net/wireless/st/cw1200/cw1200.h
+++ b/drivers/net/wireless/st/cw1200/cw1200.h
@@ -293,6 +293,7 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 		      struct cw1200_common **pself,
 		      int ref_clk, const u8 *macaddr,
 		      const char *sdd_path, bool have_5ghz);
+void cw1200_core_unregister(struct cw1200_common *self);
 void cw1200_core_release(struct cw1200_common *self);
 
 #define FWLOAD_BLOCK_SIZE (1024)
diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index dda201e69735..4f4bd668ebd2 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -359,6 +359,8 @@ static void cw1200_sdio_disconnect(struct sdio_func *func)
 	struct hwbus_priv *self = sdio_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_sdio_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/cw1200_spi.c b/drivers/net/wireless/st/cw1200/cw1200_spi.c
index f71e71e06359..c08d1ce5605d 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_spi.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_spi.c
@@ -437,6 +437,8 @@ static void cw1200_spi_disconnect(struct spi_device *func)
 	struct hwbus_priv *self = spi_get_drvdata(func);
 
 	if (self) {
+		if (self->core)
+			cw1200_core_unregister(self->core);
 		cw1200_spi_irq_unsubscribe(self);
 		if (self->core) {
 			cw1200_core_release(self->core);
diff --git a/drivers/net/wireless/st/cw1200/main.c b/drivers/net/wireless/st/cw1200/main.c
index 5d569eeb353f..ee9fcecb0100 100644
--- a/drivers/net/wireless/st/cw1200/main.c
+++ b/drivers/net/wireless/st/cw1200/main.c
@@ -456,8 +456,6 @@ static void cw1200_unregister_common(struct ieee80211_hw *dev)
 	struct cw1200_common *priv = dev->priv;
 	int i;
 
-	ieee80211_unregister_hw(dev);
-
 	timer_delete_sync(&priv->mcast_timeout);
 	cw1200_unregister_bh(priv);
 
@@ -594,6 +592,17 @@ int cw1200_core_probe(const struct hwbus_ops *hwbus_ops,
 }
 EXPORT_SYMBOL_GPL(cw1200_core_probe);
 
+/*
+ * Removing the interfaces sends WSM commands, which need the device
+ * interrupt for their confirmations, so the bus driver calls this before
+ * it frees its interrupt and calls cw1200_core_release().
+ */
+void cw1200_core_unregister(struct cw1200_common *self)
+{
+	ieee80211_unregister_hw(self->hw);
+}
+EXPORT_SYMBOL_GPL(cw1200_core_unregister);
+
 void cw1200_core_release(struct cw1200_common *self)
 {
 	/* Disable device interrupts */
-- 
2.56.1

