Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835601;
	b=GLrsS+aQTQLSJqqZs0iJ31aLAai6ES+k41Tw432QW9I657mybIjkk+Dc6NuNtUr41ahS
	 nUDZBhFuzXc6l4bAl1QgopqQYWycJWqAh7Q0TgQgrktWbA7zRyMpFuHCgu6WA+HVmeM0P
	 B8XnJTntVb69b7OG3lnSKB6fHFXWpBBufT+x14KNn9pseDDB8C6jIwZBTvUPkistXFtZS
	 bDc8Vq1Jg4M2eEuaP2Jfdy92Jwe5AolPHne8kXgruaeTbjA//EFfwaxijlQI5KPGWw1wy
	 ZMmufNNjforf9xbgZiZmQtzx4u15N0I5I1ElSBv0wWpVXQg7E7RSa+VnxExRkbNtYmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
	b=NUh/RHow5mjTWXdMPqm6GImua2KxAW8etMrjAnKjAcdkkhclQELKNXRrckm/35b2Vg3B
	 Y0E/8Y9qQRV6Wc62p+D9EyyJbP/orLWfxIYlJOjKmByo+3DibDI5xYfTcIXbRNp6qiCDB
	 02kFgjwJAVvGXASOYQw1i15/z79MkJyJQA5/vgBBZneMYIdqJ7XWlZ+vqzmqx9VPbDeF2
	 zQ/txAxXyWgcBbNlZMOUOqANjDuGcGu4O/qkh/gF5fa+lI/b8qrD0t9tf4nUnRPAMj9aL
	 rwVzRMsyXjXKrOA5WLtU5GjtNv0zp7n8uli/ax2JuWzFHVZ/HNq6sRj4AonuY6KDz0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UCcTxn/t";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0F4606A31A
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCcTxn/t
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so1270741eec.0
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835600; x=1798440400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=UCcTxn/t0B34wlLSrqcq0gci+Q2efoHHkWz5VszjBmmQuCtZCEZUbcMQrXutvckA6R
         Hv+iouqZubaKTa5j4ERkg3zxURpHqg4/zN1A1OIkNyCrDkLvNzJUaer1U8cTQlV1K6yY
         4SexatSksWnwaO8lQ4TBQLVWdf4K/bsE1tURFZsMUA9sHOhMVkyA0vfCpWC9VEFWfxiu
         7VXFkLl1aJ/EnqqZGd1x36fZgdVAobZkpi1TzRXIM1J6yn89zm8Wa6BttOVbsLvgljwL
         p6LixsnN1zPsXtvv6kSV7DhVs16fu+j2kfvh9Ev3/j80YjBHfkJmJ8K1NHtiaahVvJ4p
         g6Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835600; x=1798440400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=41I7+FwRaevIki8WN58yzbvMK3E0QAms8HeDBI/bKr4=;
        b=fcyubJZUPymuFJPoDACQvycog92eqQkmANnJZck1H4l+7GZ2c8V/tshUSfxHX+Ikj0
         grOybD0GTDjboyj9uxxzzM8dBNk1/JfRqOg0Kx+WyFll4hOZR1Jy8vyMOzB3RxTIyzvn
         5rLZ+9LMKNKHoS5ybfpXJHllSoSz4AzbEHc3zko4U0L/GR4rOyum6ZEqMKVaCvzPck44
         /8ckeq7G3jJ1guBPqj12bk9ZbMCswDkWowqrz6vT50C6QSWzr9B4LB/I9FXMCThUR8OU
         vvOYoZ0zYh/rRXgA0rTReJ+qyBfnh0C1c4dqixTylprCBBPHK+zGLw7juphmjp91sgEW
         hSWQ==
X-Forwarded-Encrypted: i=1; AL+hErHNoPx147OGfMMgfrmo8iwMe9JiUqzCYZtl6ms7Lo2cGTBAZuya1c3pXbElkz0v2Ucfz9SV8lvDlgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAl/HbWuS+M6mkghjDhThQst99j7Aunb22s6JEZ5xL25YU6AFP
	NcTVyeSFwi6TNcimGp0RIBWmlwEvkljI1A3GFWzcPEw1CG3C5z49BzVk
X-Gm-Gg: AZFdTZe74MyTALrnh538xzaWA2nQ2WH7ijHSLhTA1Ib/fVoPstsF+blsbW3wIt+PwbJ
	1tYCGAtxaRR5or3kwTqb8B2PEwXy/6S0Y+a4O8DKJhnSZHyyOtSnJCxxd++4UxHB9cxYezlxkDa
	JpmJcZvrn5aJ49gcS+N7O4KOXpuqV6v+VYCo6M61ss4SArRZc36awwREtDyF9nk42hqTaiu7Gty
	P537EoqpKifEvr4mIF/9wbCfTg9zTtcWIAKAYM46yMbzaHQd3zTfk2AOngyRGM6ChmUKPS8URav
	livqhYkb2eK8aokoj9mkIA+9N6DxJ6sqOrSk/41ggugEEPqNp1r4iUc5uW0juF6cnwbBtimiVLT
	gHtt3aoAFcSxeq6me0gic03bVGMX8f7UvWfkZQUj499ABy8ooghSn5tR2YqvDZmZdFA3bXhBWEe
	2tmv9WD5bL6GuBOpuGDL/j/s6mMWFXtRJ0vmYHTs9oACk4aJ+8fKmNIsN/dwYzafccsJUPb+MbO
	i/VFJsB9xjvzdigS3j5xl5wO+gJs8cmnxdsZRZtKhiyrlMCV7px3l4xJ8oskwpmDJzkzQDZti21
	yORFGB27t6WI4LNYtyexcjMsV/jwo39vYZHb7RcjqozHEQ==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr9703257eec.27.1797835600259;
        Sun, 20 Dec 2026 22:46:40 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:39 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
Date: Mon, 21 Dec 2026 14:46:16 +0800
Message-ID: <20261221064624.129757-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221064624.129757-1-li.richking@gmail.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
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

The Rockchip driver reports the maximum rate of the external core
clock. Without a get_min_clock callback, SDHCI divides that rate by
2046 to derive the minimum. On RK3588 the maximum can be 1.5 GHz,
giving a minimum of 733137 Hz.

The MMC core then raises the initial request to 733137 Hz, bypassing
the driver's special handling for identification at up to 400 kHz.
On a TL3588-EVM this selects the 24 MHz oscillator divided by 33
during CMD0 through CMD3, well above the 400 kHz limit.

Report the 375 kHz identification rate already used by the driver
as the minimum. This lets the core request 400 kHz and the driver
select the 24 MHz oscillator divided by 64.

Fixes: 49502408007b ("mmc: sdhci-of-dwcmshc: properly determine max clock on Rockchip")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588 and eMMC as the root device.
With the same DTB and temporary logging at the point of issuing
CMD0 through CMD3, CRU_CLKSEL_CON77 changed from 0xa090 to 0xbf90.
The mux selected xin24m in both cases. The divisor changed from
33 to 64, and the clock framework reported 727273 Hz and 375000 Hz,
respectively. The card enumerated in HS400 enhanced strobe mode
with CQE enabled in both boots. No scope measurements were taken.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 1ec3256e2db1..66ce9d049ef0 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -439,6 +439,12 @@ static unsigned int rk35xx_get_max_clock(struct sdhci_host *host)
 	return clk_round_rate(pltfm_host->clk, ULONG_MAX);
 }
 
+static unsigned int rk35xx_get_min_clock(struct sdhci_host *host)
+{
+	/* The external clock provider supplies 375 kHz for identification. */
+	return 375000;
+}
+
 static void dwcmshc_check_auto_cmd23(struct mmc_host *mmc,
 				     struct mmc_request *mrq)
 {
@@ -790,9 +796,8 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 		return;
 	}
 
-	/* Rockchip platform only support 375KHz for identify mode */
 	if (clock <= 400000)
-		clock = 375000;
+		clock = rk35xx_get_min_clock(host);
 
 	err = clk_set_rate(pltfm_host->clk, clock);
 	if (err)
@@ -2060,6 +2065,7 @@ static const struct sdhci_ops sdhci_dwcmshc_rk35xx_ops = {
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_uhs_signaling	= dwcmshc_set_uhs_signaling,
 	.get_max_clock		= rk35xx_get_max_clock,
+	.get_min_clock		= rk35xx_get_min_clock,
 	.reset			= rk35xx_sdhci_reset,
 	.adma_write_desc	= dwcmshc_adma_write_desc,
 	.irq			= dwcmshc_cqe_irq_handler,
-- 
2.43.0

