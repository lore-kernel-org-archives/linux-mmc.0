Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207679;
	b=Aug67sjKEH/vw2Q/d7Mxz5OjeTMLKmbm12fXj4RYLKm8snBYdN5gvt7kE4kDUStC41OW
	 /kjWEy+BPvJnCAcwUoY6Z/5VqMCoHY4hf3ni94NG391TmX1WzCzTKEOJhslkHfHCDOSkm
	 k1jvI5Fg8Qaqcd9SOqSNhHT5VJZogbBUFo/8Vr/0IX43x3k7vpOg4EjVpWP2G4Lh0Nw4z
	 XfVHckO2t9FTtOf6Xhkoo59lg9KxscInlZbVJy1jmZQbrxL7JTQBrniP8DMkovJypH4Rn
	 sTXJJcViwCDAQJphaUlrDkFC/J8EqFZZS1BeyhozZXQQmK8O4lSxYG8YrHeHoamLDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
	b=hKDj+h9lE4xKMQbWoWZifci3XqbL6so7ALkCacNblpUE1xafLLE8Okzq4jtpBliulJsP
	 DD37HYCEdnE9GyhNSZxL82BBUEujgLlHqOJtC3qQYJbmaQLQiQsE+cE+4Lo6hkUV1mjzS
	 RF5wsvjZfgdZjtPUcmCCQk/gsDf3KrOdaXlpW0wDvthfnVDYX8z37KfqyUuiqC1n3a3U1
	 9x9N4qADWUWYW6p+fyc+cc7dDnvvIFNVRPGgLWRKJx3J09WTTRAXF757ZQw3mHCm+9Sw8
	 oMZv/kCn/1CByBhN2/PqUNeOab5UuxplXdd2XhNfHvyN3zR3yHh1rjrVHy5LPbdd1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62714606A69C
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62714606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso157521395e9.1
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207678; x=1796812478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=Oubg94xVHVHoaQSmkf4V0jOdq1tbbl8JSKIcjtfqqNw5axpAhUtBDg0AZaeU37B9jB
         UiiIeD7BoHKwxFTqnu1koUZTFLHWg42KpJhFY7q+cgETtgrp9ztbxPEgPAaDlc/SF+vO
         zjBa3YVPKs/U0LzNMusgmrSxnYeWLbeBc4YmWK4Lwjb/syaMz3h/a7ZMMk4PgqjT6FSd
         5v2vgIK1Ud63ai12Nuha39WYumal5EPN5HBZH4NpMKjaB9/RiH/4tNC+PN9xe9J05WE+
         3BXAMCVB70suski7Ivn6tsFdM+gJJmeYAnyrM7pZpjIRipcN3VZfkxqD62XoJmaGdIKQ
         5Bdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207678; x=1796812478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=FNMu03M6ZDvWwMvoRsaZgxb+Of0quZKg9aRlvVe2epKqadX6qnTqn+mgAXOpEsNwdZ
         kP4SUAGg0czTq1gh0uHdK3eZgXWVsSF8gmjhsTxKbDqr4pMggOnfE2L7rSlLk5LoR3wc
         B3ZC9BA8DvEgpdBnaR0ZjeOL2pbfHVANO5hC0uQKg5lOiscjRkO+tjakpUjGmNl/5b+m
         agPyRTjHB26UxzjG1UNgTbiyQw01EcIeUDA8Z18IdoZ2AigX6Pv78INjX8vJBIRIBerR
         tH7wRrQN2UDkKBd7vax/7bjGEww0L6k9KyJhNp7rbOzFRyaej1ey64bM0V27h2S6FLGx
         XueA==
X-Forwarded-Encrypted: i=1; AL+hErGrip2d+m9F8DJGwmJmjU9yfvzv2Y1JB9tZavaIYRipgBxL8vLg8MG8BR75UD3QMwjStYqWnHqmKus=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QG8oq1G6s1KBr6wjAjsuhE6m4Uxa4DfFmhtUhNVmA6RvPE/nx
	8ZlSLqZewvEjbOrRs+j+i0GgJr76YMlaRO7Ct1TQ/IkXS2U7xXqd17QRJV7F37rnmUI=
X-Gm-Gg: AZFdTZfEVHPwvu0BwdmDBmblgB3r929kePLLR3lANGn+VRmvqo/2gwYmxaTb/3iAoZ7
	J6NODPlbDC2zNZYQVdDshhPQDZH/jjb/D25j7LR3w7J7Xt7Gb3c6Jb1vEcLP7ipaMdzM3NQgtSi
	QIzXT3kN+HIY6e9GuR00VhhodujAwOa+xGu3Rw6qYDXZRUNvZjQtH1YRbp2fPoDwUWimyJwaNv8
	mAV2XaNHiYrG/3q3D7zWUKbSIFy2pFrX3lrX2nRf+ckMoUlrxAIXqxWyIfmT5qO+FLSlkWsblUg
	NVzJI8CwQ2dhk6pQqsbgZ0Mk1h5R38jAiKz+fP3663Ee76/2oFAMdCm1VSwmmiMcvFKFQmc1jUC
	kkdpXex8OP1WYyrf8cinR115g7/JW3D+MKVfeLigiB/UMiPIZD2nrtPvajR5DER4OaL1PEM+Jtv
	z989xqfi0Zvww7OLzYto9KSkMtA5+alfYXH4EcYf8rEKB7BkWjIl7tJF1fP5TNHSOpSPJ0wvCRD
	I748d5AbmQ3Eweik653EHhi0dLJFenuhCualK7zlEHC+ZgylZWTlUxuUckD1oJJ4lGwODfReRNs
	0zeZzRXVgVv59JKYjUEXFuaVYCYiWY9d2iR0Jj1i6EcCIgv+9uDI9s+a6sc90pxvJw8GTzFXKFh
	tvtGfOL5sqn1TCANZmpALb61Blfg/zhfmh8+Y0hbx3XhDrZ8IJv/lUuwE9Omr0KBNUFjctzeN/s
	lWF9aoh4l3OahXM3eqLDCXjiZrm5mc2Im3xiJrWrxk1NyBHPBz2ftxzuUDGkl2lzckqV1jrhZRr
	e3k6zdcJAqAOEk=
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr810115855e9.9.1796207677570;
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm77011795f8f.3.2026.12.02.02.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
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
Subject: [PATCH wireless-next v3 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Wed,  2 Dec 2026 11:34:26 +0100
Message-ID: <20261202103431.3727508-8-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address,
clocks, supplies, and wire a GPIO interrupt instead of using the SDIO
interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 92 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 93 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..afb640ebad6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/xradio,xr819.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: XRadio XR819 SDIO wireless controller
+
+maintainers:
+  - Arthur Heymans <arthur@aheymans.xyz>
+
+description: |
+  The XR819 is a 2.4 GHz IEEE 802.11b/g/n controller connected to the host
+  through SDIO. Its out-of-band interrupt may be connected to a host GPIO.
+
+  Power supplies, the active-low reset line, and any host-provided 32.768 kHz
+  low-power clock may be managed by the parent MMC controller using
+  vmmc-supply/vqmmc-supply and mmc-pwrseq-simple when required before SDIO
+  enumeration.
+
+allOf:
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: xradio,xr819
+
+  reg:
+    const: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: 13-52 MHz reference clock (XTAL2)
+      - description: 32.768 kHz low-power sleep clock (LPCLK)
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: xtal
+      - const: lpclk
+
+  ana-v18-supply:
+    description: 1.8 V analog supply (ANA_V18)
+
+  dig-v18-supply:
+    description: 1.8 V digital LDO supply (DIG_V18)
+
+  pll-v18-supply:
+    description: 1.8 V RF PLL supply (PLL_V18)
+
+  rx-v18-supply:
+    description: 1.8 V receiver supply (RX_V18)
+
+  tx-v18-supply:
+    description: 1.8 V transmitter supply (TX_V18)
+
+  tx-v33-supply:
+    description: 3.3 V power amplifier supply (TX_V33)
+
+  vdd-io-supply:
+    description: Digital and SDIO I/O supply (VDD_IO)
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  clocks: [ clock-names ]
+  clock-names: [ clocks ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "xradio,xr819";
+            reg = <1>;
+            interrupt-parent = <&pio>;
+            interrupts = <10 IRQ_TYPE_EDGE_RISING>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0cf311e6c4be..6e7b5f6beba4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7211,6 +7211,7 @@ F:	Documentation/process/cve.rst
 CW1200 WLAN driver
 S:	Orphan
 L:	linux-wireless@vger.kernel.org
+F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
 
-- 
2.56.1

