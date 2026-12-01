Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114392;
	b=pGyKeMjF6YNDhCI5jtjbfV0I9ByOgExK7Rzbb95E2yMoa/Ix/Os3hiWvdWU/5PpveEK5
	 Yfouj6bGqpCavPKhtZeWwgOymdAEs6Z0tiQla8KwjE2yBr1vw25AUnGa1Ck9TpjULiFRi
	 yHqxXxd3/BymWztwAXFzhjZcp2kXV+EZtLXuO8jgO/RcNdyK9qB5Rbl4pU3mWfjl188an
	 sxECEbK2+nHmG1sYdo0l5dAe313w1ghPnVuz8RW3CO3kOk89IB7xMHQ8o4nArRWkNXcR+
	 xOIdnQP4nhjtGWLfN5LMetG2zui0NlV/h7iAcunu/EQsaAu1/FQNIFFZbW6/53kIuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
	b=5JfpUHRCa4VS2sMbjBKdor9eD6E+llvqTTolLqHfP5CyWG2yTKyVJd7829rqL7hYN31F
	 EY1Lssxm7OKwW8grqJHDLamvrdm+ZmYL/PDk+uDAubeVD5ockzA3UNyLYvyMX5c/HUtoU
	 B5Xml89P3GN2GkBPMhFB2NuJJ71EHRzLkZDP32gF9yEmE5M0Rc2P7K3LvUuDFaBuGRiQj
	 4ZwfsjV6ma+6SNLWvJT2ArUYAZF3WQiMFYflDBOGk0LcRs+A9931Pd4ZG/tkZjCQQG/aw
	 9jQ8udEH/6CNycYGctD+LbmjvJ55MUcqWuazyMgZnYzlZOOLiTMv770/omPBjQ+Vp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B2E606A32C
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B2E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gIUDKXnr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a9be758734so7254554f8f.1
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114390; x=1796719190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=gIUDKXnrg7E1s/fW/zBdxTe2KV9ibLx5uG2ogN860w3J0YgkiMM6lfl6zF0Qn8dsx8
         FKouvOYci3ckMJtfa6m/1Sazr4JWNPO1534ZZakjz6YFdOrK4GBHjNAVRhR1s/rCSTU/
         UFobTxQTprsOpD8xlCzqBhuxblbpx/SydU/uqhmvh0cpee04ndxuwjbEK5Ro18q31Nlc
         Xfh/zFa0+Yyh7LZM/KQhuMT7X9AvgQQj1WmDjzmq9j9KChLr7pc9Ysz+wmdTaW4IjEvV
         JYFcoE1GDS1kBLRsvBBFRadh/ZhwJXVN5F8GtnLc2dp72t1z55ylbfV5NKz+VSz3vhIV
         pYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114390; x=1796719190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXVo5ahKgSjpthxpyYW3ngJ2ERgnz4KCLj92kyU7JJQ=;
        b=cqu/vZr6fwwHfmiEL4fYYbvmq5irF/5kXqGJY/FMuTNJwebGETvV/zI7x34R1UQLmR
         WD3wxp3G3mR+5HPG1hZedELctHE1qu1hgQAWb3aTJ8lcOirYYDk2YwctDfCtrrqw4RMo
         +9Evz2rNx5txUKL7x+wJvpyRUYmvj6BKrFzUWX6i3RBLYMoCk07o2dXNWn+daL8tnb+H
         e/s9AkWW5eUi6eA8LgptKUWRvOuTvBiIwqvE3CCLAE8BL/1NMfUACAeZEseUmKGUQ4Cl
         mc5R8rrYak5nyTG0MkpbRn8sYVUez5HSfs51/g373aBv4pUkmVEoBkKgQJwc7H+4jpfR
         ARiA==
X-Forwarded-Encrypted: i=1; AL+hErHSJq3AEl8cztFptqCWpxQ1GdePvaCGkZ9a8FgdVUOzAAL5eZWcLNj5KiqtKvvuElfiuW7PrMeAm1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V7I/6mQ7As4FocpMREbZp7yukOolGB7zfCa+F0gpjncWMLglJ
	YNTrBsMsgJphimEOMFtkUnPrz3AFSlHqtrinylXOAlm8R9WYQqOUGUYJH7goh4C6ra4=
X-Gm-Gg: AZFdTZcuBOGTlPxUMIUeQPPIZy0vG6Zlb4kLfK+rp7c99r3csY4g9N87gtvLKz24ant
	Iwxv6gFLb4i6HtraSINIfqyJm4VWpwqJC7NlCKZB8ioGEZGpylVkg3whvzJpEoZLoYFvLDpNriI
	a3EAuHnwcsCw6ez6PYQj+U8vdeZsuNSvxTmpTSbjoG21FNGrttS0hF0vGvXhMmd99FuOUD3MjCe
	uTmZHnGI6wbdMM2D5a+sM2gR4BLBGAHb0u3gPScylfS6IQFCXI4cbyUdgyoz8F6scnZAojjXGyu
	U50+7oqeRjoqj/FqhckN3cbc3AKQ9b00tBL0kARQRFhuojWjAIyv4GLTCKRLSYiR5Fz+orDOre2
	jggwRizOZalSt6YVjpew2Z9BTlcW2GDV0MTEjCGGZkkKZ3qQ4GqHDO6eaXWGXvdgbjrliMVG3ES
	T7ZZ15uQG6C/H5egj94RxypprwmZE6SIm0qwGZScT7AkdSjpewP65AutfMyr9MjVB/1fyNUXEqH
	SFQYTc505c+DXkFh8JFOuEcblYMHkdfFuk772Y1neD26fkJ4Zf6Xi7SI3OA6tqkMKlwiaOcIKNn
	GLYPt66CedAdb95eEZNwOUe1e6Erep5yM1um0ZBfk/ly6u/v1JuY+lUqZ/+ExzXgxJ8pjzM4Qpk
	6mB4UyZnwWztva/ltEuL8tC7zF5BRclz2cz+8jZFgWTyMyu7okTPLzc/kefo9mW7uhbt7eQOTEE
	4gPWCOxtgN15mYDBtNeX3KM129E5J7kfNhZzS8d9oTl5qnOIpnl6jeZ+yDp6MvS5wGOA==
X-Received: by 2002:a05:6000:2382:b0:4c6:5d10:b9f0 with SMTP id ffacd0b85a97d-4c8dd42313amr5059218f8f.14.1796114390130;
        Tue, 01 Dec 2026 00:39:50 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm68859767f8f.1.2026.12.01.00.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:49 -0800 (PST)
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
Subject: [PATCH wireless-next v2 01/12] wifi: cw1200: avoid removing the debugfs directory twice
Date: Tue,  1 Dec 2026 09:39:37 +0100
Message-ID: <20261201083948.2283803-2-arthur@aheymans.xyz>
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
2.56.0

