Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114398;
	b=TBBquJpCtaFxSrCghO4pv/s2ei6z3xLWx1exr5FyNmuV/hDqQNC7JR/KdoceVEf7C25n
	 viWGMjpdfaQDOl8mlvrakXTI+4shHvUQRDtbSylEn/VpTtOPDHeoYm/UxAjxAai8yVoxa
	 3ZqNabFpPDSw/oK20klfjWejy9/YsTEmX9ZbZc2br9hXTR1KMyfJvtY8dcfV6PCN/1jGm
	 6/IQGzNWS4U9vXoxelXSscf7D3UavcHeQtHtOJ+jmEIv7P06dXmoG6Ch9ECvtzAvvtCMm
	 SYSZpKV27+mzikksVozCUYS5IlHNYhU6tsEZ+w5Vmaa9oInVoFARa+4U+6AwyJjPUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
	b=q8NpdwaLNoNmhu/t6Jy/mO/jgFFYq7pi3lNjlSQw+hevh86ZIepQvi+y0jZ+tDSHaMuc
	 pp1SUrRTXrV5DR/Nz6ILnOhA4XCUNY94hJV4sUTmteXUvKpfqeE7VzlvHG9Koodi80TV0
	 5f7Ynkk+9eOn04IZho/X5cBYU1yX9SE4kQ+pzXY4VHs234PFl6V0Jc57xQ3SRZ0IgsgzO
	 yueTYx3yu223F8EX5qBifA2NVWYMjcFYdn4U/Xh/86uMGLQsTNu2Vx91gOQ3uQem1cs4B
	 aLISL9WnQxw/fhwhVO8V0Oxgc7HTWSKXLecmJljkxEEAuyKVa2kA1RZFvP10A1nfQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C1060A3801
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C1060A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jF2IGwJ7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso81309915e9.2
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114395; x=1796719195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=jF2IGwJ7itJd96njNw1zcqkqjNYrp8gbNv3tWGnUJoEYmx2yfdNecURdOyHCIlmts4
         09x835KbycknGzBtXtU3IISXWZbdhVXe4Jq7bfnSKWBhQ7PWu72SC0T6SCTOJTzUG2jL
         45oDatFKQ5VWGckqbS6avLhbf4LQfgJR4J5fyy/HUy8f/qCuYX694qAKSMEHom2GZu9/
         /YvdqD3YHqM/Mrfkl754CZcPNnxG3OtOTX0dD2Hs+pecb5Nj3HC0sVzkKa/LdjGzUfoA
         9TkkJsZlvrEz/9Pm52X/xF+gswQPUEv5K20tuNJcEq9lCKa4vDNSLv3Z41ahD932CYVQ
         jwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114395; x=1796719195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/AA68Og80ie7XPnbUqyYluUvROrVmKIGl/cglWlnJC4=;
        b=lJKrCJfJN53L5ynqEf+vkeuMIU1GwTmUaU4jzzyFbX1eiTvVlDSj62WlTWAmjrq8n/
         tNbRN6Jop8bCl3KtxXzsvaFG2wzZpRzTSPNfkDesrvi7v3wWXLzm/j8rO/hB8MDwMkUV
         WH2sNOvwNDzEyD4DHfC9SNSgX13Y28FlcqFUF5KWxVNOHpdJ6WTg7EswdmyXn7HlEj5f
         pz/h1OYeVBsojdi9FHBPAuFB2+isWZiFbkks+5ar9jhwqHy8oSPY69j7cw10O6PRtQJ1
         fzvJOTQWQKzwebHlA7lSgz7yJ7NYWA/tUFkWQeIt89ZaHqnVxHDYptLYSBtI8lnB696O
         MzLw==
X-Forwarded-Encrypted: i=1; AL+hErErSrlud/kp04MnUzsAGwJYcgb2ER12LjL+Fd7qIalw1Vz0lT1Mezsko8qBh0K/zAtB5t4MfK2R0Mo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ubxJASQv9ygA+EEjdjdJ4c9FWjWuSJ/uVsb/SrU9HtsBxa/62
	9Y5q+wMmI9/ILpzN+qPkM7a5w9EidAP7o0j5WrSkmSpKItXUAt39aT+8xGeMWhN39LI=
X-Gm-Gg: AZFdTZcpg8hb3DK1/GfkA+7ITyLS6UOsNwXX39TkzJHo1ORXOUPSkuctBrEq2uAdrH9
	IVmX7ij/b1iUFMYqNm1YHGdDH5S/pLoiPMbBoqp4+g1WQiVeSWZgAlrjyukCvdbgfOPf334c+ax
	Zf7m4bAIPsKgt1j8OJ8WsSxTlwG31ftJtc+t8kRTs/c3ydSeF8Xvl8PBpCL/okv62vQ8GxHTS2e
	xweL1+/snsS1gI0KX8VOWsFIreLrM8nhXsSJ/7IekCjKNuJeuPm8qLlTMqwLtgS4rp1hBfv2LuD
	HeS1NhlSo2KLhoA4Og2qBumD95uC5vFtuz35XJShjrANP1/zwu1Z+uC+e8Ld63JpVQiCmyc35HV
	mj+5LlOVUQYB/+se5/SiQMi0MDao4Ogc27zs12XZfQ8Ja27UAbL/NqFqE6IQKHkmOM/GrqBwsGV
	FCdf0FN6/1qaj19o1jAAUEAh32ooB1a9W8kTeN/dfJQ2iu1JCsfiz1oWAwtxSJ6Or8XYYgyEwxZ
	7VqeaYDPwmJuRP5bF9ZG0OsptgqEZg5y3rlovizTIRo7K9uYJmk36FYwyycREAKfycEYZSxz5SP
	ViyUmmdYIX2UBW41DeftH0qYv0Rao5dFLZo5a2ICtFSYuR06q0Z9yI6ru42/HbR3gAC56uMODuL
	gI9Xh3Tp9LPUVL5Qp7DIenP9T2El6p4Z/1jSYoia2NHAYSIjzPevmXjMARt25J3vCrypK3ozg3s
	hdaUiofRIcfAwYlgv6VoawMdywlAQRGKWKqNFJTJwrZPqnGGe0Fh/V0CJdaQOXtvlnfQ==
X-Received: by 2002:a05:600c:848d:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bb88811da9mr746605055e9.13.1796114395340;
        Tue, 01 Dec 2026 00:39:55 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960125085e9.1.2026.12.01.00.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:54 -0800 (PST)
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
Subject: [PATCH wireless-next v2 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Tue,  1 Dec 2026 09:39:43 +0100
Message-ID: <20261201083948.2283803-8-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address
and wire a GPIO interrupt instead of using the SDIO interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 55 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..64cd8d5ad0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,55 @@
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
+  low-power clock are required before SDIO enumeration and are therefore
+  described on the parent MMC controller using vmmc-supply/vqmmc-supply and
+  mmc-pwrseq-simple.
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
+required:
+  - compatible
+  - reg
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
2.56.0

