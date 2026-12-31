Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739174;
	b=cKYlyEdWxkPSrc29sdFUhvgvFFWCD4EiAFRBRoHSCLqabn3fzkiW6gwekZiGkk1UlHkH
	 r0yhpgYycHxKizo9XejZtFlh212TRQ5fEUm6iO02uHt4zceUqUF8HeJ0jsYl+K7sDt/gj
	 Td6cJCpK55XR1GuW+zTJ3AEL+XSe+ghMIsH78jsYTbDul2UZf+E9xVLzi+gNFGp8Sns9D
	 5hpSiMXSsDaQXU6mmhcTcqI6APFSCo9bRhpSnm1xTPEwGIElpG6Q/uW0Dcl6fLYT4y+zP
	 IS21iObgwVeKFXqqO0DjML3/4jID1JVLDCx+E8lQZ8ZZ4kQL43CdMeIuZ3m4QZwQNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
	b=FXBhcdpa/PmxZfa2Se1tOnjChSzxwIeGkzesM+iKDEpH6Xi5brjyHC6UKuHywsrKzjOX
	 taM1b8dYxl/wte1F/RxZP+fgh7WppSt26xe/3od1bwa1PgYcsVX3Sb4WvE2qVht5g6z0i
	 3ozUCxZPhI1j7Kfc6GvzGXlqWOOiAppv8iFBVPsAG+BpJDXwo/0frT3Qdxh0w09pMWNTI
	 yw5ebtkr3bfRW/gSzAJY0WV2Rm4KgIE8OCCkrh6Lhj1EOkDzztFV8/I5KxiSuDK45Ylm7
	 nIgD0VyQ0n0I1sN96/IKUpcWsoYmBKa4Kaz1RgTBg70Nv40iD+zOnr3NPdfXIVFNwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b="wKuHfe/1";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71E0606A68C
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 17:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71E0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=wKuHfe/1
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so58367685e9.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 09:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798739172; x=1799343972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
        b=wKuHfe/1h1LbMqTFfIZbOlWPWivv7J4zv6dhBjVmipUJFNmeBvihHcMH+3n6HLD311
         UjJ3uNgyZI7anc2OwsbE9kYy8IhWyNP9xXmRPADZ4oqNQtRKqikb8RIwy/lJnfZ+pWfG
         qqiS1WA06ZoEARgnSyZJ0JIYOMcvjWh33uZizTNKE1hkml5IShkao3/SL4C+47c2UID4
         sI0YrP/VndbqeH06paSNyG9HHsd1MZn1SqD5AQL9wlOqNGmLoWw1tXEP52GQUnLdV2bm
         CD65Rc38yiLQKdqeB8jEskk/nFVxV+xGN4IPm7sSaRjPS9+bJ646O+iMHi82cGFeBmg4
         sSpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739172; x=1799343972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Skw9PYgooJuKPP0t/y+4EjJyT00/V5+a3r8lWzuNrbI=;
        b=wP+b8zPyiiDUlu7UhudohSeBuwCJfJpWOca3MPPLCJ0tSiemExZsZo9yclWmb7TGTS
         naaUyAmwvic53bO3DBzBe/WAXjlWZgzA3FNb2s5R3tLQbqUN0eByca92OUAciCz1SPDw
         hRttEUmIBrP718tvDqNu0jRlxp+5+QCAZ3b7FLdY52RWzYwNh+toPSMt5+Tj9GL/Djcy
         gDe5l/NpPxIQzUVEsKX9HxU4X/daul7leYLjl/GxywU0llMm/DzE0NuT95NCqS58ZfVq
         eI04RowwsAzMFqwucU6dyLLCj1NT26DvHUU5PxF9OFdbDGITy5XyPSMwlFFLIAkpLFGW
         2/6Q==
X-Forwarded-Encrypted: i=1; AL+hErFd/ShmXz2ZAOzPnNN0XwRl22CoeDDsOh9850ku8yVVMLg8AOG+DFLrSOsBxWoWBEPiTYqb0u1uXu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGjOl6hp0yZsPQ0vLy1mysQi700AzFgFSxPhWVzY5QjveenSSW
	aF7fWdM/bb26Hxq9pKoravOaDe8Au7fuzodrIalGVy6FSCuykkMn1EPSPfj0nSdhneY=
X-Gm-Gg: AZFdTZcn4ltwnT1wcp+cQg4t8iO9B6mE/vTnZ8eDyIitXCFtl36mb5Fte90kC8+gK50
	t6InQ8NOJGrtfLvKn+628H2j0hu4LHBW8UES4HueEcUsBVxwzJfEWojkyUFLkHPg85bcu7qN5+b
	GTEQxit8tA99fpZaGvrBbJKsv/t/jESve0K55UdTZqginGfZK8nbbF71P47TGnn8YC3+Os68sGF
	R/6aBQylgpi0MTc4haJibBHlMOqkJPbkpG9JCeQ7ZiR0umWvtkpJ5kctaXi59W7c5MBL+XIF2LT
	F/WV0Wj95HcQYs19XhbOAAFWRyuzeXQD4rqNj/PX/ZISrOSmNKEsCkVMX4ro3Z9dSKu8YkIWHuU
	75e2gzHZYh85uMPTId+Rmxym9HBzMzdoCf7dKQPril8MnAUpvAKfqSDWHL1rxEKeULs5mV2ZbWu
	Yt4LS364UQuU4f7jq3Si8AoOGQlny9U4zBVkE2foZl8+ERpWCtbtJ86cqPJkYe94T5XJ/PTBAv/
	5eLZ4Fk5YkhSQWZUVWmMddqGEZjXNJnCdgQVIaS+pvsltwHqwocXtxGz28/ZTvzxk59ztq5YuqB
	P27whyK9Fh/GxHYJpDLPc2R3n04ULqKTI0AJ5H5Fcl0dzU2x/Dd6HXl4gARRs++4ZlE5tF+x5/H
	7wo7jtTguSepqxHAGI1fEkZiKqm713xf3MW2FQL142CML9XV/9BKI4Aa7NrGzIlD7f0/E5oyxNy
	QPit8mdu8MBw1QabrRRXk4nKu6NmQV+o4Sbyqh1K1oaPui
X-Received: by 2002:a05:600c:a08b:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdcf8d692bmr441573805e9.19.1798739172230;
        Thu, 31 Dec 2026 09:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm954853875e9.5.2026.12.31.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:46:11 -0800 (PST)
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
Subject: [PATCH v3 3/5] mmc: sdhci-of-at91: add LAN969x support
Date: Thu, 31 Dec 2026 18:45:08 +0100
Message-ID: <20261231174601.1011498-4-robert.marko@sartura.hr>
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

LAN969x uses the same internally generated base clock layout as SAM9X60,
but its SDMMC controller stops responding when runtime PM gates its clocks.
Software resets then fail to complete and the internal SDHCI clock never
stabilises, causing subsequent I/O requests to time out.

This behaviour is similar to the "GCLK cannot be stopped" erratum
documented for SAMA7G5 in Microchip DS80001016.

Add LAN969x-specific SoC data using the SAM9X60 clock layout and keep
its clocks enabled across runtime suspend.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
Changes in v3:
* Set pm_runtime_disable_clks to false instead of setting keep_clks_on
  to true.
* Explain why LAN969x must keep its clocks running during runtime suspend
  and reference the similar SAMA7G5 erratum (DS80001016).

Changes in v2:
* Add LAN969x match data to keep the SDMMC clocks enabled during runtime
  suspend.

 drivers/mmc/host/sdhci-of-at91.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of-at91.c
index c0e73deed3d96..f7cb10edc616e 100644
--- a/drivers/mmc/host/sdhci-of-at91.c
+++ b/drivers/mmc/host/sdhci-of-at91.c
@@ -160,9 +160,22 @@ static const struct sdhci_at91_soc_data soc_data_sam9x60 = {
 	.pm_runtime_disable_clks = true,
 };
 
+static const struct sdhci_at91_soc_data soc_data_lan969x = {
+	.pdata = &sdhci_sama5d2_pdata,
+	.baseclk_is_generated_internally = true,
+	/*
+	 * Gating the clocks can prevent subsequent software resets,
+	 * similar to the SAMA7G5 "GCLK cannot be stopped" erratum
+	 * (DS80001016).
+	 */
+	.pm_runtime_disable_clks = false,
+	.divider_for_baseclk = 2,
+};
+
 static const struct of_device_id sdhci_at91_dt_match[] = {
 	{ .compatible = "atmel,sama5d2-sdhci", .data = &soc_data_sama5d2 },
 	{ .compatible = "microchip,sam9x60-sdhci", .data = &soc_data_sam9x60 },
+	{ .compatible = "microchip,lan9691-sdhci", .data = &soc_data_lan969x },
 	{}
 };
 MODULE_DEVICE_TABLE(of, sdhci_at91_dt_match);
-- 
2.98.0

