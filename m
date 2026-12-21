Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835605;
	b=3B4FFpvihWJHPLQ9Bwva9FZEbbrRAWjdxEKhgRft0tphRz/ctt6PLKbloMPXLQr1Ka0C
	 fH115lQINEVBEuulUXHlt64PLbxlLFxsN/E+w6dIZ6N5ac4rRZT/k6c2UZY+gksNsSXGM
	 qu1EOHPHDqIzSusVek0lcR3ZlS2Cnac6ZlKPWImfZ/EmayMfyON4VGRG/L2I+Op9lFoTl
	 0W9+XszI2gscD8u70NdbB6ik2y1NrWhW/wFbrK0nlEKvfYs9HFw9zr3JzGBaQKtgU7Heq
	 R+ZhSwhje1tzLboZ1FT5Xx67s5tjwsl/XOQO6mYFg+C1NepNAFpmxV3w8493l+tuWMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
	b=rWe5YONbevZWAnNtKzJEA8pbpW6huyfcNpTSaVmR6G+WkczBajslLtvtKmJ5loaOZqRb
	 dqNKexf9EOuQ2KbKkUW4pPt8l79fR/6SXlVTWD6oED4Eobnqxx0bE5Lz+kj6/6wqzbnAU
	 m8AkFK1Rq2lw2A7HinR0Hn8UK69N5V2T/MbgaI8wRdJIHrJfCX/dgy5tiPvnUFWJhmALT
	 k5Kir0IPfn3oDYejLQqV+QWxh5A0OwCfBUMBVJ67JhccTMMpcdqUxIPlnsFSY30yPBCXu
	 3Zf+/WLVXG2rxBfIrTp2j9mhs1YUxsSyni9ZkP7DzNVG1AkeJN3MXfmqxM2yveFJ2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xod8wzWG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C777606A333
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C777606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xod8wzWG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3117f9b9e64so171575eec.0
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 22:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835604; x=1798440404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=Xod8wzWGS8CaJI6KREdAv1zt1bxw4BBOXgaiYze3C3Ms7HivqX5Kp/Jl94HqPi6rlT
         aBSH71I91eSe5JBhVU4hjq130lrrxmk7OW0Do8mbVzZd3lF4hlIwG4NSqPe7X+70BhD5
         RnvTEOQLVFqf+t75ZI8k5UIWTMZcorV7VCHHY34L9Nb84qriKEJ4N83VGnRcIKAYaqnV
         h8b7kRJKjvZDXq5UHvdN6upfTABKT8zSE7088ry5I+wVAMG3vG2qpi4Fnb87J+U4R1TI
         cENx4MI7gk2HUUwLBY3hooTaVmcp6tPrmk5OBAgI/QtHq+4zCJvA1suI19vDWat5z5TP
         RLUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835604; x=1798440404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iY/fhEDmiV6a4MqqUbwVeXCP93cUEfPj1agRPY36BYY=;
        b=MtdoYUKimrUgpeGOD73pHwCtgqU6o9UBFTHgUmTyOHOHVckcfLd0Ry7AtGgxs1KuZt
         3TS6jUWzWAfFTJfXFr4l2RS7YrMDVzxJKVYiNJ7pPNQQlGEMo5joLfhsxioi6w+bM7ar
         lHwz87u3vQWTxYEHohIJRv0gYotjr4CibpTOBLyPe6v8ximJExCBbPjxPnkhZU+W4C0S
         +kYpffSzZCBqfPu/WzHr559i8lOAJaFgFBA5F6vRCzy9xjEiupNI9BKcVVx+qjt+mrhH
         iyYc3Ep67LKjAwBXf8y9D2M+YtI41xUjjzkbhxB7w/2FQycYL5MMfDdequm6KF18Qmjo
         Z3/A==
X-Forwarded-Encrypted: i=1; AL+hErEXeS7bxTWiGYYAp1oAiqHRCjpbzm9I8de5ghs9PWMNaOdRKh7AMG0jZ7Agh83AJuVhRFChonW+kUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0XAt45lbS0nspDA1FoNiyobdQsGu1VC9HVbwzXNoPsxW4gxPM
	QLdpBoEwHfnA3QTZ2ZGCUynlwQ9abBLMzsSZoMqGlSH/UzOfSsdEwHtn
X-Gm-Gg: AZFdTZcNMlh8Owz/5ydDc6oTyUZRpiRNNndE7Hdrp/Cu7vfbOjMQv4yE13VpuCbs5wG
	fX6lyf0OqCHIv326OKhdhU8Mx6nji8bzottfKPtzPegOqmeJRo2QV1upPYmoLQ2ufmOypm5PsgK
	bGUhADds5C+hUBhb/4bf4XDFNPaptU22DiAffXi6am6zANMeykBLMSk63rWejw603EJpqveuMYb
	lv7Px7hTJVitntciRMBY82zauHtnTdyHtwsm4Dm5Xjof8aqvQD2Z7YE3fmuIUCTBkasGtYKs1TK
	bkH0h74ASfBFLQ7ouYDaPshuyg7ASL9KABdzvOHZqXUAGGUm8kodSLsF2jtJPtlLCfMNdu0HTc9
	STzGFeZ5HUV1SOx4fwKeB6kfVYuMkbv3tz5joS0j7z87FF0Sh0HPC031jleLgspcYxa9hv+NLqD
	Bfh3opnt64ctCwhPeQ1KsrZjXB3PRrmIlxFNcsot9y7NO/HjFb2xLyAM5lScI9qQSmfkZlWH18J
	4+CwRLXEry5l+HfO9HIkogc2ILZf1FZpI+YO4+hKbPzRxe2qqJ1QgDOQtWowIY2QbeZk9S3hkvM
	PlBkvjtmG1AbpIUcjP2Lcm/SZlam/bF07nzqFUN2OeRrDb5oKC2dWH/fMPU1+DO15D8=
X-Received: by 2002:a05:7300:e402:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38a99bfcd23mr9062597eec.0.1797835604105;
        Sun, 20 Dec 2026 22:46:44 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:43 -0800 (PST)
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
Subject: [PATCH 2/2] mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip
Date: Mon, 21 Dec 2026 14:46:17 +0800
Message-ID: <20261221064624.129757-3-li.richking@gmail.com>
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

sdhci_set_clock() calculates mmc->actual_clock from the maximum
clock and the SDHCI divider. Rockchip DWCMSHC ignores the frequency
select bits in SDHCI_CLOCK_CONTROL and uses an external clock
provider to set the card clock.

For example, with a 200 MHz request on RK3588 the SDHCI calculation
gives 187.5 MHz (1.5 GHz / 8). The clock provider selects 198 MHz
(1188 MHz / 6), so the MMC host underreports the rate by 10.5 MHz.

Read back the core clock rate after re-enabling the card clock.
Keep actual_clock at zero when the clock is disabled.

Fixes: 08f3dff799d4 ("mmc: sdhci-of-dwcmshc: add rockchip platform support")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on a TL3588-EVM with RK3588. With the same DTB, compare
/sys/kernel/debug/mmc0/ios with the cclk_emmc rate in clk_summary.
In HS400 enhanced strobe mode the requested clock was 200 MHz and
cclk_emmc was 198 MHz on both boots. The reported actual clock
changed from 187.5 MHz to 198 MHz. Reads of the same 64 MiB eMMC
partition returned matching SHA-256 digests.

I used OpenAI Codex to help analyze the clock path, prepare this
patch and run the tests.

 drivers/mmc/host/sdhci-of-dwcmshc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
index 66ce9d049ef0..9a649b3f5fbb 100644
--- a/drivers/mmc/host/sdhci-of-dwcmshc.c
+++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
@@ -910,6 +910,7 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
 	 * which matches the hardware's actual behavior.
 	 */
 	sdhci_enable_clk(host, 0);
+	host->mmc->actual_clock = clk_get_rate(pltfm_host->clk);
 }
 
 static void rk35xx_sdhci_reset(struct sdhci_host *host, u8 mask)
-- 
2.43.0

