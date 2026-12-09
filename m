Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788027;
	b=bXapWwFQE4UkB5bUQOmxkd6w+oKuzMJN5yONLECUkm4e7hUcRzqNGigxyhkVI02/dnVp
	 k3VIRLLZ/SzPTPNn12npTicobFKYdCbbODrAa9xSFt+tuJaHyUdEupXxF45bWmD5CH7a+
	 VSRB3WZoRiUxsMczq4EdNsLfERw9if55slDe+lNyl4McglMK4Wnd3FKLHO/s7Ili/vjpi
	 btR9WY7lAp+iJxYpDicT+uLaT5eSIQmhsuqL5GT2rJLT0N64/JUXVuexhsuMmzNvLeF6J
	 hRv0up8PbUgoOMmM9zUeHZpWdWlPNxtx5vhc0HAA3zrLV5y9QReMGY1i0onKZm5yhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
	b=Fh1lT5jgeK8glYYjsFQdFtA/XkvZM217HBW3Qe64JbklcraRAmGkydADasm3gVsUbueE
	 6IW4296+vuoyd3vSBWxio1FPylVZC5GG0f6DTAb9skhFHA0RZ9Aof7UswNth/Df7SGJTV
	 SpYBsif+exLDn+o39UNx3GzKacw4EIfavPIpL55JcgdjbEsxw/OIeaJydb7M0VK6JdT6m
	 deI0JrDy7Dc6JoqwlxeKtBceP2Av2G0Jo+xhZPeXogmWvoqsnH307freNn3POYzaZ28Zi
	 /JNe1TzQgi91zi+yBfqDOl5HvMi/s4DeLBbSc30myiCYArD0shFU0bG1lHgItsRJIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2lfi1rF;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BD7606A31D
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2lfi1rF
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so258707b3a.1
        for <linux-mmc@vger.kernel.org>; Tue, 08 Dec 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788027; x=1797392827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=u2lfi1rF8CqrFfSoN4D9oNHytU6gwY9hk2pmZlaO/wUu/QcNghg8ozR1BREp1/6U5S
         JxNm78H90GQyT6e5gJAZwhnHQ5A4SivlbPUnjTeAiGLJ1Xt6YC7JqbtMmHFGw/xvDAMf
         9Xzqd0fIaEFuMW3FnqbCNgS3rxdlci1AgAMT2DA4tKE8jkYorI19nq3f7TAdGuhlzd+U
         o+ufBdS3TiKJrQ10R8q7gAbUWcA6cAC+ogn0yGHT/W6lFZBYnslp0ejYh20m7VYNeWWz
         nIXTeW0/zDfRQ45Kc2PXyo4++d6XGfrRTrcdM9iemhowzlG7Aa8B5IjCShO6N+k9+pNT
         DC7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788027; x=1797392827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=qHnAgk1GiY9XYNkCGFQ5jJpyoO7QMDEppqUSuw8AzdyPhNP5dVd5gOlV7htocnaI4G
         gDpXUOGK982D1AY92XmYeMFLTNCohpyLurKbXDHV6Dah0fkSMCwGReX29vIUjae+xmgZ
         Kx6XRWjHzSDoj9GrS6n3CxdgzuXyTyfEADvuDfeR8duxhoxGPSf74UeQThjeNT8jee3m
         +YPNOfftXLyAbRksa8oySPTzU5crfJKL3UxROmd5F+8w7yYeCibSp6nISSliU5xIGrtN
         4MfQwcIOSw2vVaWg/fBeqyrm8Le7qulMu8LmCUTAz9PYtABuO/bSCUZ6/3YyO8ksb2D8
         Wylw==
X-Forwarded-Encrypted: i=1; AL+hErEopsWydzVz1CmMraMDWc6rB7U9gLUCdkSKTxHMZ+6YtdfFwDpSJrDeE6jRMHti5IrB06eKkwUeqho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZQh97WOXM3BdLwNpZ9HBgOnOvecG8RcwEf/jYn2csxELzZ+Wx
	Cq4pW5aPCb2pq0wrozxfsgBM+yaXUZUdnAwjIaNbLeI/qeZA0qkCy//C
X-Gm-Gg: AZFdTZchZzKyFV/0YISQXTp3sPta9KNDUNiSgCm21HV17u1YZXBsJpcK/CWkoSjv1Oc
	PNHHUPS6Aj0GCYUVBg3cQgBqzecLxEHCxeEeouTTtS3/n+d6PSdQOSskOBmMnlzSye2oPJ1wkA/
	jc6lkleCTuIlI9qfbolNsvneEuVwzEsvfQ2r5Np80fx1YN6ggsPceRA2Lb0JscFf7bFLT8ucH+p
	RZTEmolucPQ0q+dO8JtpSr0LDhAduLCNMuVske+MDln1CVoXSBdgfRRy6obQaeiHl/en2PzidJt
	pt2r+rosPqB/ABgdUuc0rEfekmor+FlFG3oQ/tX+zueLnqPqLINZ/rMq48m0mqjdZISIZm/WC5Q
	yT4o6R1SxKoxMoHoSmtBeLS14kR04F32rnAQeC83vByFoLGs9vbkye5fPb8tLKyiDP5lSt7BtUd
	kP3/cdY87+trfAsqvCgBvfII+ileIDFNuNXA2DWHnBGJa8jXJ8j6RgbW37C33YFEPYVeXEeLqz0
	sI/byTXtoYEvBW4kl8cs4lvz0EgVJQ29Y+O17OB6N4AxpuOHTlCuyx+VEX9uMsFfOeYJGaShmKV
	BkQzfXea8R+N9p0om19MfHSUAg==
X-Received: by 2002:a17:90b:1345:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b86f59470bmr1565223a91.22.1796788026759;
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([2a14:4900:2208:6a2::642])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa8cfsm84835a91.8.2026.12.08.19.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 11:46:54 +0800
Message-ID: <20261209034654.237594-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

meson_mx_sdhc_irq() is registered as the primary handler with
IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
PREEMPT_RT, so it runs in hardirq context.

The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
use a spinlock_t by default, which can sleep under PREEMPT_RT.

Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
There is no functional change without PREEMPT_RT.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..059a5f2b2949 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
-- 
2.43.0

