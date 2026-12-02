Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207678;
	b=0H7e7fOa7hrDDNjJf1nkF/e55VcRZXRoEykoZz95B5sE+CB9wGKXVbY/2WOnfbKfpGBq
	 97J5u+sZlxRTPUn7O7tApUkvMAupZnK5urp6LZwdJP8G9MP/mCQi4q3su5tZ5uNbPuu/R
	 0OZRfgpJTSBHrdgPL+jfDTtLJrUXkvDw6LWDlQa+f0b0a7IGvDE8/z2AhzSB/L3MNsMCw
	 7b2kV3b4y8c9k5uQLsxnKOwT8jBXeIWSBktEh78ujgzrm5ueur35qabqIkCokQvv0psII
	 kKcYA+g0AjkV3ccTE3HdnVnAW22FPlPm86l8y6IIcY5nYp2wrEJgQBvPKXVG0rpZo+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
	b=EYKOKAti+DzprNMFGGdH6Q56fkxtlORaJQzXrplulrAnj+HGQNcd3MqAwMUCgvTIGdyx
	 goe76D0laJPCBxg65ZN7ORFIt7Vh0gpR20cAxsFxTTPOhkDcp8yM2sF+5qFXQXWv3Qce4
	 vdzvhRLG7BFewIwcjXUMbEd1sP7NhUaAVeHd8A2wga1Ibi1/Z5j1tshYKXzPbahF144PY
	 fuz3wkVmzjcDq6B/3cdkOXBFMxnyjZvapFS7LDPn5bv2Q6Jk/PyM3KRHPoTncxTK7yGim
	 DfS67kqorEQkl9m3HcEOlruQouVAIpzOo6bCvooa51vK6bLYxyQVLx+Evr0EVSMoTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703A9606A688
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703A9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K2PjqQav
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117820525e9.1
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207677; x=1796812477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=K2PjqQavhhkEk/9JLgDce0lNPtPVc9qQEcj5D6GXrP3+0nwgdYdoBRqULNlTeJ2V6r
         lYOY7MtKDfVeI5tVTJfXJi1OSMFpzdbyUgn6NckY4ultHLugAAys9bTzpKzEg9bdKSgM
         FY9lwOeD2dAQSjUE/gItcZKRmt8XZcp/NAKHs/D4MCtSCZixp0dKFdPqSBi36wtEl4Op
         dB3Qi0TzNTxrRtekvF5hm7F4v0kvrlntOiG44n3JNxYADKU86VMoafPx6vPszrmDtf7g
         BECnnvV3jXrQXc5KxUQcqH7O8shsZ6vq4ApJl5POFeyyaIqGIBbrNQszUF2Z0aXhMrBy
         8k6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207677; x=1796812477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thya1A9sHMffPzq0XRE/GBMycEJumx0u4uG2JSU2Hhg=;
        b=0XvP7IBL/8R5cyr0ugjh6hWlX+/Zozy2RMz4ezULO3k22zKxXzJJO9czydTgmYf+sz
         Z3BMWJdzK0eEme1ssJ0ubiTiR1q6kz0iVqSPrDxDHONZ4Qvwbe6nlZkCk/D2SOlj8q4f
         4VsLqubSQPWzkY4rJStj6d3Jphimp5QsZ4g49cjFrobqcT67fVvNN/Y9rOQqFmpHCLzn
         hO2AcSkxbcLUNpej0XGFFmMGzgxdmdbsTs6UwyLb8MJMd0PWaij3iGKjhiQJ7t5WpzyC
         kqpF2o9h6EKY2CYw6zDcGkeiteSBcIy5owy+0NzpEqSucyPeTza3KBF553WTY3Hus1jd
         hw3Q==
X-Forwarded-Encrypted: i=1; AL+hErHt2AfOfVJuDh7W26tDKw7nYY2B+ExigYAVw7UQIz8AslP5S2lQOEpAXV8ownGr7n5LXsC0u08unHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z81mVHZiQl+JmClhNRKrAuJFiy3+bBSdJ9No7vJ0IPGuTSnr4QA
	V1lAz3JD/BqSXH4yd99Ys9gjJcXFCUwUQVLe3g3pOn/Q2mjylQXiLxIYS8VleXSUdP4=
X-Gm-Gg: AZFdTZc05o3f36feBd3ssd5Rbv+YE1hGt8H9Awm3IcdfvOgxmn2s993UxCHbHr1Zj73
	htprM1slF88rtfTtMrdgk7o8JrBfifxKIen9mXgKL7T7K98deVdSHnfyIVHEovxyErb5HljpCk0
	XwcurzmTtOQLb4FX6/9IS5ARqDai4jd2GLt2Rf4sUTl9r+Ic94gmVxIgg5XyNbIA7XwG8rfo/4G
	NVx2BDhEV4Hv/VC0E7cFvWM27xMVWuwmDQ6SdJnwr1dx7utVIkzTXHK29/Mji0GSzSPVUm2AHl6
	fej0swSIl5tgBFAuh6jl2NcK/yx4dDGTT3+oD6CreDGBuN7X+KSUNaXMY7vuXu/AFZaap3kMVoA
	odzFwVRkHzJtQZLro7UerMkbqRI1jiUZwfSb90pLIGcJBif1PWAZ3WhgK4Ic+cSbp3NlxWteHyG
	8Q3WrupNU0AZouWrg3c3i5DTxfWvtNgUmMCHt4geEG9G937JdlsMQX5eq+ng2jFWicrpHptqqSM
	AqaK2YcM+3phKabEAUQSaclY7S/lXraNxYFtR79QdPRSP5cugJJmPR3+MHxYsqI1QizIVZVfjVb
	XHDdyXQb8mQMPjt9dJ+7R/BOzIRm2rKrPzfQibQIaoT8KMQEZcA/FU+8aRWzCZV/OiVpUu/TQZL
	aKm0hlcjwdl0Sx31qTIfklqPGm2KIvtpXDPVVQNrVg0zUEzo7bONrH3P9p0uVcJur3gI97irKJ4
	JzV8G6+1qLoVBCU6iYbL8zDWmEVmuSYlf5VklMM5+Sqqb9Ji/KMTPMTw/+GMtupt3miVlaB4Guy
	xyC6eF5CTtDdz4=
X-Received: by 2002:a05:600c:468b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bb8881b511mr814485625e9.18.1796207676862;
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1713304525e9.14.2026.12.02.02.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:36 -0800 (PST)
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
Subject: [PATCH wireless-next v3 06/12] dt-bindings: vendor-prefixes: add XRadio
Date: Wed,  2 Dec 2026 11:34:25 +0100
Message-ID: <20261202103431.3727508-7-arthur@aheymans.xyz>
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

Add the vendor prefix for XRadio Wi-Fi chips.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..8311091bdfaa 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1959,6 +1959,8 @@ patternProperties:
     description: Xilinx
   "^xnano,.*":
     description: Xnano
+  "^xradio,.*":
+    description: Guangzhou Xradio Technology Co., Ltd.
   "^xunlong,.*":
     description: Shenzhen Xunlong Software CO.,Limited
   "^xylon,.*":
-- 
2.56.1

