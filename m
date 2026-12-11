Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002600;
	b=tSFV9RGfDXHrlLO4ImCI+QaWI45v1SgTr79OwETkaKzFPe02cQMcg0XC9G9v9Wd9OZMd
	 dZU2BKK49VzaqUz5xv3z1VdCMVeoBiC6UOBICBgKYG8mNiqkEY/1gyIuT1HrO9+vLAwnI
	 r3ZFN/bi6ddx7XhYd7ppFa9znN5Hj7n0Ck3CcuBPrEC65VMIXo2pv/+qPywJbzW+QND9h
	 5X73+LxZbapR5JcGsKu+m2/sJE2merk+JgUCASc7QBpERbQKy+b7W70qTo/DIujHfDFPX
	 iJ93yiVF4pINSKNjzMMGm60Z6tLxeM7OqNN2evzaQmcLM7nxdTWo7Qj5jZSrCmm5kNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
	b=SOo9/KcCYNSpZF0n8wW3bB0eucc42QOc5L9Y19OEm838PHQWTJzrLTx8Ga0AO7DfxZoz
	 lalBSzDdTxIrDrUGA6SS505Wnn3LPjEEruruoMVN2yaz+lFv7hv6IHb6uqbXYoXie/ZBC
	 FhV7+ta9XQtdroXDjaZDRFmGiX+9OpVsRNk1Bu796wwLd0oghGfJK/UuRpaci2avxblYL
	 xKHFN+cBYzYJpe89SIklq1G+wAn1q9RpimbWmYOdTjD1nnCkiVyYMNhzVNR02gxkiZNW5
	 1N6U3zemA99fEhaOfreDROSkZV3aEVKVe3f9vPd4dSgUxaUFOdxXUVGvXvJL6yPKj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygpd2RIw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AD0606A338
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 15:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AD0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygpd2RIw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso4719605e9.0
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 07:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002598; x=1797607398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
        b=ygpd2RIwK4vsrP1rh6VqNM7MbUHFuBqPRfpVgWI4jy/NzOif2/+GYnziSnVivp5lKJ
         ug6R/YC75CcvbBy1if9w91LYtcNPpgPwVTnPC4KyfSBsVWoHZRvH+nBeoy14PJ//3cNq
         oQRrfGOkzAGkEsrOqm+qohJ+pmLsqcV7hmYpjxHvrMtzq+kZwMaD2fRzL1HNTEVE07wR
         Bl1VWuTag6IkCOw4mYRnxQ+4sLHpH3AMhNE8ciNImWEXPz37Blt1ZU7f+Wfi9q5iQyE8
         ZDULf/uKuIEZzdYhh5yuCCM9eR+FOcpoegQW1vzidDqGsn3soqJ2TKF8JAhKUFH2NyX+
         K2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002598; x=1797607398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CN+JPGNojvnE422DJ+1Phc5RBTpj1GkEe4vWoASPm4A=;
        b=CkD1xql94iUZbPxGLsZZJmH5JIgCfu10gmHAHyko+isB/DTVM2PfwawL57twIQlZhL
         x2oa173js7WeoRui/qY1G/KDif8JFkO9urIcdZmAgbXAXJKMWV1D57XKG2srXWru0zFe
         M/7/S7iyFl86Ih/tqJnELUiOJQeOC3tiFPdVEOElP/dfX4LdoZlko1wTJjdE0BL+S6fc
         boDvOZ7rd0NTPighw71sYPufdT3l4JGITSKaaISJyKDhpk3uBhHnk+0aUsWdtbOPU++J
         m5DZSPxTwQt3/AQYEQHBXKPLE68xIwD52+5Iin3IOKzOFg9NlkuRzSwK7tF3Dc/Tvj75
         Z/9w==
X-Gm-Message-State: APuU4Z+JB9rlb3XPcgaPxDf2qyCrfmkN661X0r93Bctcpx8OFmJDNSWo
	Flr/iwUQ7QDeBqomaoM+wLWXOxvZs/xXuOHgizlcNOV2x9vGtntYWJkQrH1tjg==
X-Gm-Gg: AZFdTZfuZuxmQxljy1X06E5R44v+EAYrvUa3lnvxan/6SrR3w5PQjk4BH5kkqa/tPo2
	nBVBPc3ISZp4mZX0e5T62YaRd41G9PoISgPZJ/Lfkzz0I8CDPrC8s0jypP2Whobo969dX1UxcrC
	G9A3WuOBfV3jPGP3kys+8hCdrVZvIgRm9qDLFQJzyOsfHw8PtF6RPAc0QSucapGCD6TLuzFUBfB
	+q2Dar9Ai1fBOyMUtgKBfsPgOQF3+pCGdCYY0sGdMED4aHObYa3XmVa5Q4Y3eyVGCQnyYaiip4g
	Bp/wxh0d5Ig8zR7a7IX/5NDAwD36DdijPbn9KOca2INXgO8BppZFe51YhzUGhtcC6bIYWEVEP9s
	DtMJIpfZgw80oIeVaKLtJVm/wZL8K4et2HjT0vwXXo6MYimxzzOhcTH9+Avuu+Ip7t7mona3BI5
	g2Y7fexPS+stpzaRL9qTOOKPj0WWPKmj0G8CnuDHIXKxJdkBt68UFjyqioRpKbwyiIX3Xl3P5OJ
	ew+TfmY0k7d5TIGb/kb7DFlACrcGhAa34DIdamO8gyTIGK8SDSirc1V8NlnGBPR0PWbI6EoeomZ
	9ZEvntxdOuQJo10sXcM93UddNsaR9tcX8+O+4L/HPrIHhgJ/vzgHIT+58ZPxJ+ITUg==
X-Received: by 2002:a05:600c:3144:b0:4bb:ef0d:80ea with SMTP id 5b1f17b1804b1-4bc27a4527fmr58930545e9.8.1797002597625;
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:6b2c:c0ec:6fdd:b788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm41615075e9.1.2026.12.11.07.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:17 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 11 Dec 2026 15:23:13 +0000
Subject: [PATCH v5 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L TMPPORT2
 TMPOUT values
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-sdhi_hs400-v5-1-d885ad14bdf6@bp.renesas.com>
References: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
In-Reply-To: <20261211-sdhi_hs400-v5-0-d885ad14bdf6@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797002596; l=1935;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=W1vqgETJxTRxnayhClzH3mpV92WTcnlwUx3GSAq66xs=;
 b=x7ZMwNX0P8w+YSOLNV5qltl1dYvfKedefVfifQHMJ9couDF+IKk9eR9SsoqCbqIFTXb4Qtyl0
 ddi+8bes3YkDrJlvOaFhKXtk7/139mcIj48+5cHY9LFTQn67+c4TPi3
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Replace the magic values 0x0 and 0x1 written to
SH_MOBILE_SDHI_SCC_TMPPORT2 in renesas_sdhi_set_hw_adjustment_delay()
with named macros RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V and
RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V, making it clear that the value
selects the TMPOUT setting according to the signal voltage.

No functional change.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v5:
 New patch
---
 drivers/mmc/host/renesas_sdhi_core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..17ac01ff5e82 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -336,6 +336,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
 #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
+#define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
+
 #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
 #define RZG3L_SDHI_SCC_HWADJ2_3_3V	0x3fff
 
@@ -375,12 +378,14 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
+		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
+			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

-- 
2.43.0

