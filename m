Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750340;
	b=tpWeXcHOgddmwMLeS4e/LdHVp1sOSx1ifyZmeS+LT94EUFSSk1p3NhVDdenAHD/yyISO
	 5fJuycrvvYxwuYGPI/sN4MIZBGzpKaXMp2bjJjhvKC+lFMc7KmR4E3dFBk2un7ubbz4aw
	 UKoFjgyHgVyKe6op4m76+upa/GhhDpvFX6Czb7wbDTb4s3D+s/9BXINJLDSpsUxjJWAo7
	 3s5YgB6Q0RoVJMFJQcB+rzKBJq7ojEztBUOD6oc3LPGhrp5RHMGQqslcVrSh9EL5sF+j3
	 +IQQNxnEZcrJFpYrKAC0tiMWALdSN00jle1WSVp4cyqLzVSl+NNrfTSHhjWn9GPzEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
	b=ebAbKOdpJ9qk6syhW0rGCJi97meu/od4yhYz4rPq9Ead22fp3q+49WS4as7H7z3VvcpY
	 97ViJd1EjJM6fGXmfPfGUQoU4xRCjjX6t5cap11ES8z9/+Cr7ZeAKlCk7pH7PR6/15fzG
	 7+dZq+RYnwK/e5D/WGi7s62F2bPFJjK/+u7G/1MJ/mmUFB4iN26rrFfCQ5xWfvsFSPVo1
	 7C8JfhxgKMhJ+sQgmVJs0UjNq4ErtgxNzJwFOdh7anjixofVA8J4poNErvjAeSISRfvNm
	 pZkcOC9YgVBLf7siQbHDZFW6OpuUgCIkbHppXeOqeJK9H9Zbmzrfm0B9k68E78qgsog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=pgPNaThV;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A783606A685
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 20:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A783606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=pgPNaThV
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3261259f8f.2
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 12:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798750337; x=1799355137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
        b=pgPNaThV8A5Z+McRf0J4dfSU12waxDx0H156iyqLawSAzEUDcFsUnCxlX4vexbQibP
         +BHA071dfEtaXoi7Ipm6RytZX8iPaRrTyeerXHMU7MeUnUOjDKpFL8Aa+nRwF063itxw
         IFib0FnoZMshytKXlrgTnxcLLieaeSZm8MbOwwYvODILELEGkka2jCn9hMyy6AeVCkWj
         eNqvllxnbKs/WTPxLwWFzxeMWJ/JyMRcQO8aNH3QoKvwd9mhL4erGPJhE4P54RRfXScm
         tQHnmOdWx1b+DMesKnCcZsOCZcOHAZWHK4g5GkW0BAGIDQ9PrBfVMVqd1dfWjzz/hQD8
         70+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750337; x=1799355137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q9auhw2UdMDlUNoHt6zkIyEKB19DE7dqZF41j5AbTW8=;
        b=N0aZ3bSztRQbw4zHGnoVIn3oBKubz1yc7WjbV2v1KsFti8oRNFmWqiP44HFXLU8LAz
         Ol6rCx8UZReAahmKQMPVZp6Kkj0BuWiaCG1ygS14klsbT0+dsKWJ3VMSFmsM8n1kitdS
         braYXvKQMHmMM7QPGnVHGy6Spq5nej2yR+RPggfpIbJ9FBwodMjsXldxq0WpwLRzy5B5
         sPpEa6QiSju9lgw1Wtzx2q6eOOrA2C0+U98PXadH2frkPI7tFUw3QisRQPp8VyG0VRiV
         eb5uzqiI0tkafl3A2frcw1TZxzpe8YM25Wvo8LF5p/PTq4M9J8GnXfIj4u8KCaDeruWP
         Y/lw==
X-Forwarded-Encrypted: i=1; AL+hErFSI1LhwI8qAc5/Vgx3XJNgUNQlDeHfPJ0BjZg0Ks+yb/c9ES3XuMd2sLvv2xAnc5vsh+9J9G4kqWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG/mKa9QyaGFGg5xmI1JVK2ckx6ZFeAYyY6+HPjLuunCSm1qz8
	k/P5cfIUVH/E4JYIA9rxZzjxWoXIz8CJvrXkkACuax56R79ZK18EFm1b7mmJQm9IDpc=
X-Gm-Gg: AZFdTZfkpenS1bL0AMx+1Ohpl3cTawJ0h0zB6qAJFNu17R6K8UayUQ1lBdwefT6osC8
	02ZZVNzrYbk1u9Th4vTLWJHi1I8/tsUp3OuLpGN/yW/OxU1cKprcsjSCU2aSthLpBXQ7JNDlIca
	mX0Z5n6Da7IqMmIqS2QLnc1UNXAWpLSCOy/+fNI5fW1wjsovXCrskgIsegxg2Sovbgx+EuzAqpm
	QPSjlf4q8pZAmRDIiA70C1eDBqZc3sIWsXOWoHW6dylOwSuxMG31s997zFdrGGnhOLUtA09cYel
	erVuoloqK/pIeVPA8auiAHo6D5/ZM5W6KmNM15TR8vXHqATDPloAfceeNbbzvc4xEfOlQwYByKa
	eUdU/ttA5xzeMsrPMY2tCI9A45sE7vgX1i9Mb7Y0hRfkZkXZGOmTgMQVx7EsNh33mk4xqO4MY2x
	1w4Ul+ZGC3PnPhCZQ3CZOW+4hicSSPNOrRRFJ8gwi2KJqv05c0BCEVb8swSjN3AQsQaYqldmhUC
	c7QaM2dh9OIi5W3wHmtKoz6iXOIIyg745LPKIftBV85egZa4yFHNWdg8BYcVrZvOgyRCaC1ajfw
	hZp5gimThrYbzBXfXuzsJfkLClFtg/cdLPNRuvg4rbcujPetBlOHGeeTNQdX7IyuhxZ16Q0vGGm
	jRFoXHC1gL3/4AN6TmxEA54oAObxxzejO3BxNljEGRWFVue9LylGfZA4Yg3oOExVKjz5kYFpu9b
	eS4Ctr6IP2guINDEIgCMzUxxlIwp/uVOVZz17K/KE=
X-Received: by 2002:a05:6000:1883:b0:4ef:f89e:1d2a with SMTP id ffacd0b85a97d-4effb7b5f1fmr46213407f8f.7.1798750337654;
        Thu, 31 Dec 2026 12:52:17 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm70883289f8f.6.2026.12.31.12.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:52:17 -0800 (PST)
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
Subject: [PATCH v4 4/4] arm64: dts: microchip: ev23x71a: enable eMMC
Date: Thu, 31 Dec 2026 21:51:18 +0100
Message-ID: <20261231205203.1472700-5-robimarko@gmail.com>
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

Enable the non-removable eMMC connected to SDMMC0.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
Reviewed-by: Aubin Constans <aubin.constans@microchip.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
---
Changes in v4:
* Remove disable-wp, which does not apply to eMMC.

Changes in v3:
* Add no-sd and no-sdio to skip SD and SDIO probing on the eMMC bus.
* Add Reviewed-by tags from Aubin Constans and Claudiu Beznea.

Changes in v2:
* Remove the unnecessary maximum-frequency property.
* Expand the commit description.

 arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
index c0ed3013e877b..b15a1f0e84044 100644
--- a/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
+++ b/arch/arm64/boot/dts/microchip/lan9696-ev23x71a.dts
@@ -476,6 +476,17 @@ flash@0 {
 	};
 };
 
+&sdmmc0 {
+	pinctrl-0 = <&emmc_sd_pins>;
+	pinctrl-names = "default";
+	bus-width = <8>;
+	mmc-ddr-1_8v;
+	non-removable;
+	no-sd;
+	no-sdio;
+	status = "okay";
+};
+
 &serdes {
 	status = "okay";
 };
-- 
2.98.0

