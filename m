Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380979;
	b=YqNoIiC2L2T0GMsfOXH/pjNtg6QCJ3rh2UmV3fkZgfUPTyNjTxc2MT7mtSTiPKofcF5Z
	 kG0YSB+wH1c6Voh1mhnGpJBsOFYtBgdLPa6I+s6FBWmbpoHwGzHgUG82HrtD6SdaaU/1Y
	 cz6PtCbuCKYM0p1V40Ikto92Ti64kW/UTO8ZNcHULe7oBfZvOW3mx7ACSkCTFFhidgYcn
	 8yNa5DzkE/DRJ1KnIKg8qV5zewALOlAFZPoPMiZoylPVui4X505qGJKmxiGseEBxQmodx
	 1et1jptYrpDlbboY0gKV31S2EvFF5RpFZ49dMBe9mxXAn2RQJQa1cezZM7qi+QZX47w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380979;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=7r8ATRLIZZ6bSt96Xj+Fzj+7/1dVZil/X3WpdxG8mXA=;
	b=aoVbnfDeHpvqsbVCxKg28OIrlt5CyWdXbu7pVoNOTew9+LCFXQW4WH8MVqa48F/YdfXQ
	 9Ij8qvud4xBRBZ8CHpybbYY/VIpRzuOmiuGM646U3zWOTq1YdfaTyiJUx9HrjrJXJhcGl
	 RcxERsvD9JovLcjAJdJVE247GnP33NMhXSFhLL2R5uOCF3PYnDAoW3C83CTqNZEiRG+Xg
	 iLI9G5mGrz5z+02auwliZYVEtNe6YFyWG0nlxvaB+MxW9Db78NUH9fE9xp6rGgG2KY2Ak
	 GJ38/CHL8MXZL5RhY+f9cCYLEV75SiUHSz4/wrKJIq/pylBWRvCzh/QmUsly+EOq7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n4BPIhob;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF178606A33B
	for <linux-mmc@vger.kernel.org>; Fri,  4 Dec 2026 10:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF178606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n4BPIhob
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7D35A4E41883;
	Fri,  4 Dec 2026 10:42:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 49022603C4;
	Fri,  4 Dec 2026 10:42:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4929411EA0951;
	Fri, 04 Dec 2026 11:42:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796380971; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7r8ATRLIZZ6bSt96Xj+Fzj+7/1dVZil/X3WpdxG8mXA=;
	b=n4BPIhobC1NJ1sDf6ix+jpTQwTzpZaMOKLLj4JtwHiwuzv9eP5iJJXM3A048xOY8eUgq1h
	GkXl95kRWeM2Iwv854I67q3hOgV7Qf6GCDzigjLGrdaPha85domhXnIGPXIuW/WooU1KGK
	DxH+3Nxh3p/Zh3wD8GyPU6IQF2AENp9lMXrfe2VSzo5ZHBWfbd4xSXmsg9nnfbHVcq9lqV
	Er7ujZxB4xhVbDe0QL6ZaGBdl1NA6tXR4+eS8GnePkCYK6TyDbk0JQ4Mqgh3BbInMQRE3G
	tbP/qnoWlPioqKmleuiEy7eaAk21gw7GEI0GKMESFDTNwsPE4wfj5Z67RVweog==
From: "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jisheng Zhang <jszhang@kernel.org>
Cc: Terry Zhou <terryzhou05@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org,
	"Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
Subject: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy property
Date: Fri,  4 Dec 2026 11:42:45 +0100
Message-ID: <20261204104245.1188981-1-richard.genoud@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

Some SoC integrations do not connect the Synopsys DesignWare PHY to the
SDHCI controller. Document the snps,no-phy property to describe such
configurations.

Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
---
 .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
index 9e663e24defd..9cbe4da6f757 100644
--- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
+++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
@@ -87,6 +87,12 @@ properties:
     description: Specifies the drive impedance in Ohm.
     enum: [33, 40, 50, 66, 100]
 
+  snps,no-phy:
+    type: boolean
+    description:
+      Indicates that the Synopsys DesignWare PHY is not connected to this
+      controller instance.
+
   hpe,gxp-sysreg:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     items:
-- 
2.56.1

