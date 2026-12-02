Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207675;
	b=mIIvWZsTOx2hyF3vlzdezLmtFb2UXSA5NDCd3nJbQAMg2VvxhWf4MATz4iMjaRy7BgTO
	 mJp4CT4u+Bu0GS4JmeVNe/XtAjlGV0aSnTR2OMk4BDUoOk41Kh3tpmGT1bYuBRX6pghNN
	 rWEiyd2k30jMtKhFYmzrS1iXIAWUNoho3AXvrrN94Ko2+5Aj40jqENcO97v7mBGs3V0w6
	 F25iQJqUGcCln3Sodoy6RDCzjgqSefK6PGBkj6bCf/rONRjlty+bYrTwf5SpnEBZBd/7R
	 wioLU9+Q3qXJjVTuh3askhrj/Ibep5Mcsq+zhoEgiWOvoVPDxQ9dAKL8dPXCIxSn9+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
	b=0UECny2KZFIzWIL8nKuQ2NZkdRBxHUW4FTZL7gS9tVF4Vx1RY11a3+JyirjRKyJ77EP6
	 mFgYJ6UdfZIMJMlNkCeu8pU1K6arzk9OzuKrHn42SJPQjN7EvtSBGLnHJv1Q+StRKvXHT
	 KXnyTDEibomD4gwMnnNtympEzxXRSjuF2qnvl6/iAuIk4qpMK/bIydWM0nLrSzHXE8yoP
	 FHOBBT9Mk7TbuH086hiR6wpGlPxZPNIXVkAgI//u50f7RwYFLZgfO9tM4GZrKZCrDasDn
	 sEgCMjMvHyzJ+edkKJbEeC0PLQymXWt123caLaLM+YtCkKXoWurpFiqnaqOun6jP3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="kx/yM5uP";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5F4606A333
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5F4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kx/yM5uP
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6602196f8f.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=kx/yM5uPMuYwU7y6+noji2gigOZBcaLMKOIAPRAlybdHx3f8aRm5NRQ4ZXme5O6+ok
         IqPetv1RYAz8LduRg6CWDDYkv/0Ci64UwGV0rs/6rsquhjLROdMt3FhxLd5Ia7QBKrXc
         3BKPw7Xr/AVhRjgPRnftiguUxbvEVShlY9lCKXLkSRH79KWN0qY+uGMWXowgUYyk8ph9
         CKJn1SxYEf+HZSm2HdLUOrpmchIVrfVHbfC5itnZnj8EN+sY3IncSDyVRJiV3hKotwDO
         i4nvNFS5ATNu90BNdojNSRaa41ozNZwdP5zjHNxSjkTKAYzhn1MaNiGpM7SXm/CLbFCE
         1G4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pk8gehlkHYGNqmtL+BBoZD0BVewyLLvaM4lVQ2Rz+g=;
        b=Bw8Xzhlo7jmhbN163Ba73qqYW8ZKsCyDNaoF/tP3V2Z+DNTkREikfm1owlCGK48BlE
         HmCPJZu6Eqf0z/14iSf4Nb4W1ijkRXfbP6XJTAuqpaQOyA5Ge0xWQdtf2INAtlgCW8We
         gXkbAfdjag2yIBltqCXyVzqmeCbXBwMN6gcFCX90VDihZfAfCVqdxtQJusxbOhnVhXql
         4NQs9gxn/ewJnmvQZ2PccWXtTckSWCxQrVOlVqi8zYTS//sII+SxZy/FrxMIHJul9WoR
         0Rg/PK/LeExRaAwXnDAJ6q/v6MAkWIZa0YdHVnYHJn9zY9sx1OFY6zvWwYpWDKkT4YN9
         ND5g==
X-Forwarded-Encrypted: i=1; AL+hErH3qDWa+IWlogHm5EJNMEtEj2a0UNmqL3coAVmbQ6eWZkOHw44YA24aqlAR8TW0FaFRGE6E9kacYcs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8raK3RIS8dBbZLRcSXSDZxDKlfGlaRq8vrAFWfluuprRXR+27m
	WpqaNlOlyoIb6gw6Avo4VUpTbPswxB7XrxhoYjBmdkqHfc/8k5BPIOEgjqE3qaHtQyU=
X-Gm-Gg: AZFdTZdhk6DDdH+Gl3r2+Yt4Huf0NSR+kVJg/r1A0jeYKHdQdvv8YZ+HB+GyxQI1IXl
	TgHyyGlOgCJO22nwuUPQU3K9XvnNW/Cc8k8yqrFwAC6dq6rVyIpw+6Si8J8U74eLi3O4uYIP1ij
	O+AT5p8SnJaIDew+OAidopW4Lfwnba/I/y1HOXP5fB4+Kbx6f/rhZm0p2mZrqHLzgVI4R+jzjS2
	UnrMlEOz6y7ydc4vM3RfUmNqcWAR9d12i30u7wT/V6CCdyzw6CzeaZyhc23TA6VT4C8wkYPTC7+
	sq8/nAENdKU3GAT9b9R5nIBMkpvi4+sUmeQ664jU4sYdGGeYRCPxMwKMOUif/A315NaMB35tWsK
	R87cWA2GnmFb29tzryr8HpKwAkjjWHJlutgSjwJBihpfXNEOEpfNItzncPXNaWqL4WPa2snDTEM
	trkKrIUO4P3NSj9CWL2UdSOV6RNwVUDwzqRAqoVYP1uwfu5ScCl55YuK+LwikVqvsGPBQtAEiBn
	GpTZlO6aOFjbC3dxaxACr6HGv7QMqsydRNzmO5QjslrZbFYIMZOgdoxQ/Bq5+j6LlmvD8cJ7xPc
	BEJ/uyZet82q833dPUdCIbAvSh3m5FiMIvjwerSzWbE4t1evbRJJyrtkuEa8iUOsKREVLsU/IHv
	9dtLnKrUQD7N0qv4MEQ2DBq6Zq0CLxpypWx6EZ9+HmOown5zEo93yKcNW9fbjQdlPokoft+UYrU
	9pwcyAlcSc+YCv+UfDyISIDsWWrDcN7uicjuZgVrkcH0gSCN3u0/PP3QUBBH8/ey5yrg==
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr57635288f8f.41.1796207673006;
        Wed, 02 Dec 2026 02:34:33 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78474793f8f.58.2026.12.02.02.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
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
Subject: [PATCH wireless-next v3 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Wed,  2 Dec 2026 11:34:20 +0100
Message-ID: <20261202103431.3727508-2-arthur@aheymans.xyz>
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

Unregistering the wiphy removes its cw1200 debugfs directory. On SDIO
unbind, cw1200_debug_release() then tries to remove the stale dentry.
Leave directory removal to the wiphy and free the counters as before.

Fixes: fa8eeae10257 ("cw1200: Remove "ITP" debug subsystem.")
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/debug.c | 19 ++++++++-----------
 drivers/net/wireless/st/cw1200/debug.h |  1 -
 2 files changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/debug.c b/drivers/net/wireless/st/cw1200/debug.c
index 7dad6d3ba239..6b8b6ca35103 100644
--- a/drivers/net/wireless/st/cw1200/debug.c
+++ b/drivers/net/wireless/st/cw1200/debug.c
@@ -359,19 +359,20 @@ static const struct file_operations fops_wsm_dumps = {
 
 int cw1200_debug_init(struct cw1200_common *priv)
 {
+	struct dentry *dir;
 	int ret = -ENOMEM;
 	struct cw1200_debug_priv *d = kzalloc_obj(struct cw1200_debug_priv);
 	priv->debug = d;
 	if (!d)
 		return ret;
 
-	d->debugfs_phy = debugfs_create_dir("cw1200",
-					    priv->hw->wiphy->debugfsdir);
-	debugfs_create_file("status", 0400, d->debugfs_phy, priv,
+	/* wiphy_unregister() removes the whole subtree. */
+	dir = debugfs_create_dir("cw1200", priv->hw->wiphy->debugfsdir);
+	debugfs_create_file("status", 0400, dir, priv,
 			    &cw1200_status_fops);
-	debugfs_create_file("counters", 0400, d->debugfs_phy, priv,
+	debugfs_create_file("counters", 0400, dir, priv,
 			    &cw1200_counters_fops);
-	debugfs_create_file("wsm_dumps", 0200, d->debugfs_phy, priv,
+	debugfs_create_file("wsm_dumps", 0200, dir, priv,
 			    &fops_wsm_dumps);
 
 	return 0;
@@ -379,10 +380,6 @@ int cw1200_debug_init(struct cw1200_common *priv)
 
 void cw1200_debug_release(struct cw1200_common *priv)
 {
-	struct cw1200_debug_priv *d = priv->debug;
-	if (d) {
-		debugfs_remove_recursive(d->debugfs_phy);
-		priv->debug = NULL;
-		kfree(d);
-	}
+	kfree(priv->debug);
+	priv->debug = NULL;
 }
diff --git a/drivers/net/wireless/st/cw1200/debug.h b/drivers/net/wireless/st/cw1200/debug.h
index 80bc1567533a..339a375b4c18 100644
--- a/drivers/net/wireless/st/cw1200/debug.h
+++ b/drivers/net/wireless/st/cw1200/debug.h
@@ -10,7 +10,6 @@
 #define CW1200_DEBUG_H_INCLUDED
 
 struct cw1200_debug_priv {
-	struct dentry *debugfs_phy;
 	int tx;
 	int tx_agg;
 	int rx;
-- 
2.56.1

