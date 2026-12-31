Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739175;
	b=sLw3eaI14FB+xxl4P7FgXROizTtdGYhhUlxH6JyZGWCS9AbuoCUYoi5Iu8Rz/zx5KA9/
	 eYD7ue0+IxtkqM2G0ZpKqwIrt1nS6tri1V2BdxdVLwJrCD/S/jA00KquqrSunc0OjAtF3
	 FJNWUg1RVjGlTioxR7JONJiswBQ3+rBYSRNXnlNX3NxBmG9xh6M0QJ9nSwssvY+TC3DPJ
	 oRrPpb2pLZQBwyySS0dfVEmhZ/SK8V1tcsJwIdmAo7ZHU86v43hIQHCI6xS9hqnl0wAOS
	 bsRVUVrX2asuf+qmAaCoGTuo/Pmylbgrcd3rlpErixltgGS14u+FXH0FQB5xuCnuuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
	b=FfDVmKugy5I4puyl5ijagfKXpj1e38kDYsfa39nDiunuYRH5hBdZ/WXTDUQ9txzcnldj
	 eGnNzKDz3nITUd4j5umz6Xvt1l0WjeYvBHXQg+bLntrjpqykewTVXb2cGW5W6FD5kZlT2
	 EZN5lrRm3Xpza7wauHmy9/MwAgri+3LU2r2urKI+W0vAp2wGt2umBzxA6qMqn/X56JfJ0
	 aU6xeTEXr9b9LBlw31n56znelQPLLBL0ip0Fx6P5IGpgvfImRHsf8tdz9VQcSEcthDdIJ
	 HyFF3l/7QU21LbvzX91BO17N9YEs+otSDqm3uDFl8C2Yo/kVBkiZBL/9K2rqUCdJUBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=nAW9DdZS;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C3606A31F
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=nAW9DdZS
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so65662765e9.3
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739173; x=1799343973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
        b=nAW9DdZSNjeTq6hWcpz15rBdpD/wOuCTwfxuyz4tv61nezimIG6Q9vKPLMPDBXDH46
         Sd2NBgtMDwZkfbNRnefDZo+uTrzPTqpT80+M2sGcDiUZKtbIGJL6V4YziX8K2GQ40ZB0
         nQQ/U3i5IVc38zFUiRCEsFLLMDjBGBpl0h9r9rJDFpTrjuKD1sJJCqPqWETniTFOo9ln
         Kh3mHlre9kQp6+CXc9rD6CD3ZlmD55tF+ryE3u+5sGEf+QX1fonzVT/6WQPOglAtFlyo
         bvtFmURfunaKr/Si0qhrGmKwlP8OUWEsQ2EerNoiD4ChKczx3pF/kZO0ui7zyBijFmq0
         VsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739173; x=1799343973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTTVB4M6hzf61wk2Gvrozww/jEIK0mE+dWXX0SKeY4I=;
        b=10vYKECCgj9+z7q4BT7FGlM9vwYIWqO1zP8pgfZfvBk3u0xrPl0cBYSqRP0lRIk2Qe
         ba5pLxGmZWftIQC4nUR7PO2OV8yW3dyOXbADSxnqctodVTWQzwNgqcpyhkaCp8vAZ0Yd
         KrjXJQkLOGqktYOBz0jAnMc9dG8TurrkqXwGngH1XNFAQv3+GJUWWnjCglXA1QwaGhyP
         /2aqGAcV3v72+SCSLgbLdpIlvImVDrtEBec+7p5TVk5NQ/Sp+BkWG1COgy9HLVzdX2EY
         uypi4ftp9TVQ6vE4IoUeU2KAMUyGkZkqnZSIU/riJ3tnNIt1Y82QvKcKZY0W+ownXWUQ
         tuAQ==
X-Forwarded-Encrypted: i=1; AL+hErGy2sv15QF9QNXTh9ioVw/CNteCg9vA20gH1+S0sm8Kow9Y624lsuz6KyCw43dYq5AaH5CqkJfl4Mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvFgW82w2QGzj9PN/uf4y2JAWDXIOw+njgXoiCi7RS/5GLt/PV
	cCbL6uBYJLW8T2jZBbpzk0M1YYgVqXb6n1aZ8Dm6dH/L/l8W0raAZqieBWO6dRtzE90=
X-Gm-Gg: AZFdTZe9qWL+LhpRP2pv7vgrlNVkXWrx8opHBL1cmG2TE5pz+a/lcedIq2gyK0WaQL0
	cq4SzRlDx4MQA/p+DKj0Mkydl9qwu5cm9mhwd4+xgBBzXbULv8qgeu2R6ONYHL+uYQgpXCjHbpa
	8zdlhvTSBc6jDLOdjRIO/exeRNCBQgD5R/iebcnJoZ00Z7T05SKKYAautIeAhzOWY5SBTAxIrdA
	FeBCpRxv+kaXLig4wai7BBF2Fstl0CFGvGhg5kLjthht50FTK4ZcnPOrji2hMvSeBMm2MUZlHoa
	dd95rRJkO7foVBM+Mw2JtOqkp5OQfr6ycMO3hSC0C/nsN3uK0zN76nHc36j4pb0B74HQ7U+aqGw
	nmck45kRJ4+cjZT4z2dF0GA0eCudvW2dnW75/yn0xgWV+DJF9rw27DPY6fGsmWmlYFG1JFuGsdd
	FJ33PcyiAtoWRby3dMpYECxe6o28Hx51L0Z0fd6zaEcxWaaDZ6igEpdFBbTbhptqb2z3VJ5Pyc0
	Qk+IrbrYWu48ebVzD20NXc0OwRqqiOd7+sliEmwsynFYtXQejX7BXQV09eyIkXgkAYrXM+yysT2
	KBZ0J4+VJZFrCzf6u+94PbgW34F9cp4sUb08wf9A8dnyQ2yF1xtTVJLY0B8K4mYFTupDXGJHWZZ
	YTpXqDCunRboU6h10Tn7rZ7BnR+s8VZ4MZfwZfCXTSLkt8LsvOGbpxc4ajzaMxSS5NysSxevgga
	GpPNgH5yEi/haPCChAADNlaNFdb9PDYlRy5zUZljgMiltG
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr460423315e9.32.1798739173252;
        Thu, 31 Dec 2026 09:46:13 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:12 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	aubin.constans@microchip.com,
	ehristev@kernel.org,
	adrian.hunter@intel.com,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 4/5] arm64: dts: microchip: lan969x: add SDMMC nodes
Date: Thu, 31 Dec 2026 18:45:09 +0100
Message-ID: <20261231174601.1011498-5-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231174601.1011498-1-robert.marko@sartura.hr>
References: <20261231174601.1011498-1-robert.marko@sartura.hr>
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
Changes in v3:
* Drop the SAM9X60 fallback from both SDMMC nodes.
* Write both SDMMC register sizes as 0x300 instead of 0x00000300.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Use the fabric clock for the SDMMC bus interface clock.
* Configure SDMMC1 with an exact 50 MHz generated clock.
* Move the SDMMC1 node to preserve unit-address ordering.
* Explain the selected clock rates in the commit description.

 arch/arm64/boot/dts/microchip/lan9691.dtsi | 22 +++++++++++++++++++++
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

