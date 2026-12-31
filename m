Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750338;
	b=dVTvJGJ5FmxAMcQiG9aUdMczUNzN4syizgNyK3KTZrxNS5GKtSbiMavww2MIcD+PJB8r
	 yt6p5BQODLljb01zBrf273ndTf47zu9CpRp1Rfq2m96jrVpg1aOZMGzgKYBBXFu7+LHL2
	 KU0aO91LD8oLKM5OqFsk6Ac4NUv2VtKzFSYkDCJAhlXFl0722CwuGGEN5sT2iWvr5N9XG
	 90CCulGVSAaDkEdK6LyqdMb7I54d4FTIzgXamTOf/WsqPSbC7wFASb/DR/BehDpSsncoU
	 KbxJPJHwEOTqhC7KGXX56vkrPAZQy8HxJ69UD+vMCiZl/KXrNWg9CLYc1+bp1bXZWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
	b=zAukrKdkMyJSDG/ZCi6sradK5cXSawhW4kDe0JPlu1Qe2hKM3vXFhaWbnASwRHUgBe5/
	 pPqhq3kDkAqG0bPqMJ3EjP+yjrD5mitnPNzLOnRSpvHyNS/cafkpZZF/LRBezxKGdjWIG
	 SFNmt+KboKofU//SsBI4Mnrya8HOhdvMILvnGrq1f6bka58SWZW4G+g9uV/ljpUImmzoE
	 9efe+VvNMFtLk47sRPWkJ1vJzL7Y/YLkSr631nfWJMoC5Pijuv0aqq2AFS/fLFETDnK0+
	 +iIv2XnHTNiFrt5K+NOkLbV0uy1vhZY7WgAHK+N6ykIOtr/e6wd/pykTLf9b+fVirGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Ictu7pam;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C13606A68D
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 20:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C13606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Ictu7pam
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6644389f8f.3
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750337; x=1799355137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
        b=Ictu7pamNi0E70YJWQfAOLC8u7CWhw49zaIO84DlbviyqbTcy0fb3mxNbFtx3xWaL6
         ckqo7iXa8QTtGw+v6lhBhtM/6vUy11CW9qRfYa94hhWVVnkzgp+8sTl0YQeB01dTgzjN
         9x3krkSWzqKNKZYnuo6HmrhiCXIvvj7K/6hE+f2QOa5MUypy3ul5LAFLVwMpmcs0PzJZ
         TjnBpwrseAjR99UU0COi3AC2YYBMmDF1lq3GyhmELW4Naa8JnQiOTs0aZgRjo7eygJ0U
         MPmkVYMiX8TiitQaR6my9wPF4O9ngSJJBCpHgtHZIfJtqyILDA/xWLnchU94/x+dXo+j
         6Gvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750337; x=1799355137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZKGGYEzxD1yyv+C+u6THZ/sP6SvkWIinz86fdZ1Ygms=;
        b=Y7ErURbnuTmYgpFbpdm+N/5cAmu3qbuVG2w1Nib8feGqFF1QWGZEbtim9uc5eqlh4P
         TpYT8ZLudGzKppfwwYQfEXTikXnnL6VECX0kc9lFgyNl9ykATqxxkG2WbWZ/xCg+GaQA
         +0rP5qMiAjTg6hCcxzf3f9FF5GiJikiuZHpbxZoaFgDouBWWiwv03DH5sUjdgF0Mn4u5
         E14rdQaUYSlrnYQeDeQCnK6QF1wCdrR2ty7KkIaljZyOg76mqxhuaZN74SdEuViGIzG3
         jACpktHDpicYAElgIusym7X1HdckHhZkkQyNvdypSddX7a4Sl8RJ3aL+sBt7ff1CsCD9
         jN8w==
X-Forwarded-Encrypted: i=1; AL+hErGfrviC9tOq8KpavMxOrX6ZHL3jTpYHsnoGLUBXse3/BgvONx8GrQzyedl94+DUPMP0Plnotj5xVhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/SrS0BbX7PSNZ0Chs65CgsEYjDUHucXw+Pz/ZIM6CI5pckI3J
	8ZBj2W4rwGJzPZq4rckSWVupn7EvQKQvayx5mAgRu3rGFG9ywCktuPxV5Qp3PvZDv0g=
X-Gm-Gg: AZFdTZfPrCyme07wyjiecE6w3UTCs+FxU8Z/PJx4QdHhmcnWMztOwTYxY7pDx9Hpf3x
	jq68QdRadc2he08uLTm6gu8CedZgJSHfcuQwYgzj9ZbHsnFJ5bS2NPlAlUW4WWcmNFstcypLxUN
	ekNzjRxs6uAC0HW/74eQPEG+vp0Cw0OHU2vnVHGMF0jA5Dr4youyy+2orU+yqkeePtxKSpuc0NJ
	fBtzy0beuR+2yFKojEXVBwY0LGgrfPrmcD/zkAY2PdaUwkajoISfE3nsTFMIAwcE3Oiqn2bKCE8
	JIsHUGFkOJFpUJfmfCXNsZaYlQ5LFu64qtwGImVRiYHgGxcuA/Yqk81dMlT++mRXPiNY5VhgTCX
	3XvdjT7M4cB+f6LT2KCTltcya9Ci4TSNg2C78GgMnkvvm05X2KkZLiUByAl9U8bWygsk/YCyI+5
	LwOYYEDL5y6/s+iPuMBajfNnq7g2+PlTDOLD4ceJV4BkY+SqfP5Hkhd3Br1pSKqyv4lUjnf3sXE
	EjBeGHGK2v44dnIJWQ7dbSAIhq0jmebCoHnXuPYb1YlZcebYUoIu2pIjjzjqK3GmPxWN/L4jsAD
	DUSqF735e+F8Y2RQ+TVf0xRxF9XOi1RIdxvQ8xD+W9Gd1GNm9GBMpPyAmKIQjIO22DB9ZyU10aL
	0+xqCIOGQARlGKhmQkdiVmAUiSy5RgR/qvq42K+bxzXYOdnXkD9+Qi6fRppmvTKMLVspjtnW86b
	34Rp2IpUaOIF+6Hsm5HvIi1WnqAsK98WyPZ1uY2Bc=
X-Received: by 2002:a05:6000:24c2:b0:4f1:5806:86b7 with SMTP id ffacd0b85a97d-4f15806874cmr35185275f8f.35.1798750336743;
        Thu, 31 Dec 2026 12:52:16 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:16 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
X-Google-Original-From: Robert Marko <robimarko@gmail.com>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	adrian.hunter@intel.com,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v4 3/4] arm64: dts: microchip: lan969x: add SDMMC nodes
Date: Thu, 31 Dec 2026 21:51:17 +0100
Message-ID: <20261231205203.1472700-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231205203.1472700-1-robimarko@gmail.com>
References: <20261231205203.1472700-1-robimarko@gmail.com>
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

From: Robert Marko <robert.marko@sartura.hr>

Add nodes for both SDMMC controllers. Connect their bus interface clock to
the fabric clock and their core clock to the corresponding generated clock.

Configure SDMMC0 with a 100 MHz generated clock for 50 MHz eMMC DDR
operation. Configure SDMMC1 with an exact 50 MHz generated clock so the
integer base clock encoded in the SDHCI capabilities remains accurate and
the identification clock does not exceed 400 kHz.

Keep both nodes ordered by unit address.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v4:
* No changes.

Changes in v3:
* Drop the SAM9X60 fallback from both SDMMC nodes.
* Write both SDMMC register sizes as 0x300 instead of 0x00000300.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Move the SDMMC1 node to preserve unit-address ordering.
* Explain the selected clock rates in the commit description.

 arch/arm64/boot/dts/microchip/lan9691.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9691.dtsi b/arch/arm64/boot/dts/microchip/lan9691.dtsi
index f28db9c6b380a..1e6daa415c136 100644
--- a/arch/arm64/boot/dts/microchip/lan9691.dtsi
+++ b/arch/arm64/boot/dts/microchip/lan9691.dtsi
@@ -414,6 +414,17 @@ qspi0: spi@e0804000 {
 			status = "disabled";
 		};
 
+		sdmmc0: mmc@e0830000 {
+			compatible = "microchip,lan9691-sdhci";
+			reg = <0xe0830000 0x300>;
+			interrupts = <GIC_SPI 64 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC0>;
+			clock-names = "hclock", "multclk";
+			assigned-clocks = <&clks GCK_ID_SDMMC0>;
+			assigned-clock-rates = <100000000>;
+			status = "disabled";
+		};
+
 		qspi2: spi@e0834000 {
 			compatible = "microchip,lan9691-qspi";
 			reg = <0xe0834000 0x00000100>,
@@ -429,6 +440,17 @@ qspi2: spi@e0834000 {
 			status = "disabled";
 		};
 
+		sdmmc1: mmc@e0838000 {
+			compatible = "microchip,lan9691-sdhci";
+			reg = <0xe0838000 0x300>;
+			interrupts = <GIC_SPI 50 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&fabric_clk>, <&clks GCK_ID_SDMMC1>;
+			clock-names = "hclock", "multclk";
+			assigned-clocks = <&clks GCK_ID_SDMMC1>;
+			assigned-clock-rates = <50000000>;
+			status = "disabled";
+		};
+
 		reset: reset-controller@e201000c {
 			compatible = "microchip,lan9691-switch-reset",
 				     "microchip,lan966x-switch-reset";
-- 
2.98.0

