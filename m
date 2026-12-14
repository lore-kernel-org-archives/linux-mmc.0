Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272472;
	b=HDurirpT8zCDQa3MBcoi4Nle+xq/lIH9so0Zb3jiYiN5GnUkXYm10PB7DFizOkITG+GL
	 VVkoTouycQfj52CiHBD2raAmKUdPfZWweBkf6NhAOTrhXDh9fGOeP1nYJACDTT0vpbcn7
	 2eHgiLpMuatTryoFlnz8gqzBn+fyC3QX3A43b4+i0AHRBxfor9FYgjOS9b7YrxoFyG+Fl
	 49Uh+CpbpLr7NIpvNw7kA0yUZ5kUaX/5BZHKQhYCELRw12PU6I7OKu39aZui80Jl9VIYi
	 GQ6BPutHKyTcuaOcUIFndmuKTmUR5XRYBbvRkDeRCIrTZw9svXQWAtszKU7yWmJ+0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
	b=CoZV3ZPpusfuSoS5W3gkegL7Jof5ZKGQQI1+PMXGtV2ixl/nDMm2996MC/dhyugB7foX
	 nzq5heI/5vgWPn6R1M2Nu7N+aIAIuW2ehBJRmJ4+GcYcsMi6y4AaYqzVEi9Pety7wtmMn
	 WqQ8JC+uHLXAFxz2yq0AKUpsjrS7WpuhjEhFH2Ed0MEFsLqBrn4qA5o8/6hTt0Ngl3KpN
	 Y6E+AEK0Cg22FmE9pMF7ywHtCgCs7keYDS+lvc8zWdYKXnycY2P3hIZ286qKROJhDFsQk
	 t6mKc/fg7ece47w3tLvhZBcETtu4SSHo7RRcRyIVQXlSjwB2LojubjhYBg/fAvGVIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rBf/48Rr";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB3B606A327
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 18:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB3B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBf/48Rr
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so37721305e9.3
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 10:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272470; x=1797877270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
        b=rBf/48RrLdhiizlkfYpJKwTDVdHjdEmVtcDFonVxJ+VGYSetu/YcSDSmd5aQ24kexx
         tCNS90yF6ywclJlOnjYBt/JQ+Xf6c3yu5DS9IyhptQ8opwmq05Bt9s4cWt7I/MyGGTfj
         W5ZqctUaXbaHVPZTAwtIqFaTgWiJCO1dQFhRi3eZrIWN1vcOVfTT+PcPWZOyX09IFI24
         qOiyzbHR1utRP4Cz3vWcPgm/8ap2qyR0foMc868ejSizcCy6EGA6VjHR3Uwv2zt5lP/d
         QcRq8+w6nB6mW8Wt+rAvu/sYRg+lWfTjAa2lGs8xQVtd5iv/gZevZkH1YQYSGQUeJJd1
         mAbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272470; x=1797877270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZgKwZ2asAPzkxHRiInrtd0a7JN1bjeBEi2NeVskWmSE=;
        b=nMjWqw1C0RgzjIeNDFk7/PUcp/yOVUDJ4vnGRFk/rJgv91dmU74vJoQ2pjdaKD+yFy
         LTlJAfLwFtXhGhU3FfteG/EfbzQ7/DtWY1ycUQHmzhwd8cK+LjIaCHdEoo8VwQslNv44
         Ylp47u4+ESPt5ifZjgPH0nj5JV6u5Bfkks3l/tkojZ72Eq9fSRsqdB+M4ktuBumkd2VE
         w2XoChSVtLM1nsS9ZHlcXAmKcXZaAJ1WY827EGwxXRrNIjbzxahe6jjPiOIMJq9tRUR/
         jahCX9bvNyGHwGAw5aCmegdqUQbPf9hs5sH3C5/gNRfQ+plctMUAjjHIiaTe90XfkJt/
         PkDA==
X-Gm-Message-State: APuU4Z86DZ/d4Nw4gGLEpeHCqusuWFMAVSBUlb51o21ZLmhZtOVnc1Lf
	/4IBVYrmLK/U7mrrMGLSGWp+JAuTrqogNu1cp49byjgMxUuBEY6bPQk7
X-Gm-Gg: AZFdTZcf7q/59KyuPrbGMkaZAfd/Q+A3E3PhqouzyL7i4caxR4gJUX7fpV2Jt9zvobQ
	vxGS0wRpyysCyHZZPiJImeWrOBN42Gtpu6mfiS9qUJotfl02kZT/VkDZt/TPWM5aGbDTx4Ohzw7
	MU0D3rc3OLB0UvEWr7PdzVKOhZLCHwIXaJYeGnzzpDUpwrmVpsRCcGkVz2hkK2WUZGy6qSb+d2t
	j59kINmpAOyyQs9rKkKbWvmhV+cebxkEn/p9OSy3s4ohoGSOH/i1Z3NbRT+6wmkkxeRkZHDR2zx
	jOqZqfQEYpDR1CiNU2rMeebSYHzSo758hYfdM9LHOjKAQrK8oxITJjH1gkbenkXN+lcGVKGHJ26
	ZUyelgUpJVOPewJDX36OLuXbATfOTyqikjbfhceR1YmtVIndjz2jmTGWVVgdqNlv/zF6lesQFBQ
	VuTzeRlVB99Tfl4ALuTAFYgupcwmsc1aa+p+17HpBHE7dSO+/3+usZFdAbSXpfeYdyoWIJwYc3W
	nQ0Y8ul2jUZaNQyjFo2hShEbaVFbNHcs8O2OirPiXgxhLwaUr13+IlrfXTwmb9tOk0ovxrgu5kI
	lscivPQ2y3jYCmYL6LUHO85ezP5m/rlHq8kffwNBsBKRkbgupLq0lyxZYbDuPewNxw==
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc36816e5emr131105135e9.4.1797272470214;
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:09 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:08 +0000
Subject: [PATCH v6 1/3] mmc: renesas_sdhi: Add macros for RZ/G3L
 SCC_HS400MODE1 TMPOUT values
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
Message-Id: <20261214-sdhi_hs400-v6-1-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=2000;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=k6XKtZMcL3pYOfd1FUcuLH4SH0XAA4ICj0qURM/wJ4Q=;
 b=5gMvMiyVdY07Yby0jK06T3pLNsG26mj/6Z8vsjypQ3klYrBM6vPkQCrSRyCgtQY4mNOuCZS0S
 HtbT28l24R9AoSN44fltw8rPPUiYDEABzpYfHytbvcPm5SKQhEVBMq4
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
v5->v6:
- Updated the commit header to mention SCC_HS400MODE1.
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

