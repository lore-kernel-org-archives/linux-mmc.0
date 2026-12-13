Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165159;
	b=XUJ2XlkOBzaL47xnqPgeWIOVxqEefUBPDqs9t4RH35j+iVpSEKd41Ea2b7dqLc2PmZ7t
	 99x7re2yMPSDj7kuijsUVt49iXi+npt2x1ZZ5xjPa427zABsjc5y+6i+rMtsZZSL8D/FP
	 QrRwec+4WvnZA5MgQbNa7t7pDvEuFy4EhcyDEYOquVEJavleBMFKQsK7eug2L6t/uEOjU
	 jEqTMWAEZC/Dqu5z40otr1AjSa0ryJmuRbrYuKiFp9kFAGXnwHEJ0GpKj5me6pgsY4Cel
	 +gPWxWYIZ06wrBt6MazazF7d1HCVRXhudJxaT6ufr6YDSc2JAJdIGTubGJunmEJQ9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
	b=ncRm0xNWXds5jAdmNpFGABvCMazBE8jphw1gwvI7ZEERdBgRSrDre6bSkyq9sJzE0WdL
	 yjcWOIdk5tt/YmKEIprtbOv0kyRoAHVEr1bmGowpeYoCxu+Dz+XVUEuOLCeS8D4uxjfNo
	 5XUPoqHqTbXMp6m01K5pENbfkPPZT8nMv8E4bnMjeSY+KsgWVlAIU11vhOJMm21YZayNs
	 9MS6hBojJQwMXdjsyl9yeuDxnUh2fTAOXsmVGQsMmYefJG+zcglirMeA2Zv7yQ7ERSMcv
	 Z78TNTqDEILBZ++vrTD4V8YG/mbVb+kCDe7YNyCcb9r4mKvSA9zeC/76NM6mgq6Eqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vkw1wjVr;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CAC606A327
	for <linux-mmc@vger.kernel.org>; Sun, 13 Dec 2026 12:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CAC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vkw1wjVr
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so444384a91.0
        for <linux-mmc@vger.kernel.org>; Sun, 13 Dec 2026 04:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165157; x=1797769957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
        b=Vkw1wjVrB5bpw6c+avgWKYRjJrjb+VxV0YJRGTSWSI6WPTqAk8Ay6my05TRwq7yXzJ
         dYiRR3IXqpqc7C+SzLXfnfcfI8A/Q/aURP1sVb1LIPd3U8y3hvxHuGQ/j8L4B++EtMaE
         MSL52SQqkO7D5fdxy+UiUmVWqt8PhVyKFAZLau5FsQxmAZWR5+6+y1ALxhsEbCTgRDrN
         WHHfX2g7y6WrOM4Ec7LwunroFp2QBZWpqRQcBeO+1UIA5o5D6gS51AKdwU2OPdLzgXmX
         LywAMEawZ3o0FKCWaYv5Ocze9HCVztaR1aMCWAcP4wqFM8gMxic8Ymitrj2qpHzpIhwF
         G55g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165157; x=1797769957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
        b=bhDjJssNVq88pTWsNswHdmR29VNnXXsKammQYj26XNbmdtUcL5SB87dI4kwVj1pNXy
         oIviBlkkwsKrYun0EZCTVllzfhbuxWzt86P1fKsGaza1UMI/Ir1a45zuUSVJKr+8A5V1
         NyLEs9XIPbR00ZQNenenwCKb16slU9Xy3xnvJK+HnhNaQ9YSvR96DwUSpvISXZpz65wC
         gD1As6la3SGQPJvbEKqC8D0bEuyh/ibbogNQCnyrJOqohsDeNLk8wozeeluxeQ97kRrI
         mvAB48o+OU8su2pu5DSaaWrfkOn6l4KQiDngB7zXJy/67wfbDatSCstNdY8kLxpi0bZx
         Cv0Q==
X-Forwarded-Encrypted: i=1; AL+hErFTWPWduMXXFqaeL4nISFNO9sky9PuuMnKtWVmrSeBsX68MxcJOZ1xEubrFEwiEBYhmQKWXPmGPYhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOaibUObPAyOh0ikVWQ+uVjYkUARPAwgmvE+HEFKU5CW6FV4aG
	HYOBai8xGEiGzuySGmmn7MrvLzsQGoepFMjnRoDPWGJadgtWhMGMbfP4
X-Gm-Gg: AZFdTZdxjkxarum7CE4yvvNcyRc3Jkt1hbEDrjbbKlKxCEDZ87jTgj3UJWKpA0Z6u8G
	2FW4YeO4nw9H/lE+lvuSpMjGofBMa6tgOdXiwQaxVN+5v/XaOBNSXzi41k11SuwlKCBNzeS+j52
	NrfnCv2mgakd4xTS1VFcq0vcNhTmdozM75cwV6fb8dBB9LNjgCeBzTWOonJAGQbQuIB9UMoXiwW
	cvZSWDdnCNSmvtFrKVdoGRWOAHgU11lthvFyyWjoFHvu3aqJKcCrT+Mka2ir+OLJMkKYn3gDCUL
	sn7aPe0MwlQNfNAnqPYPoNPD8iNp2SU1UC9sMciqAMF2VkZUlzEmk2m3EYg51mFmbrwT9Kg4SUZ
	grh2muZqUl6fj397YlG0gAijG/kyIi8N7kF/fIzBtBRwy14vDHw6d097L78LQk9uuuO7p/en9gd
	PV3iD5gzEbnheNQyK3ciG8/s7zEiEJ4VXNkyA+BoYU4PUOkZRe0o6g9GFsCU34zxJaB5pYk4FOw
	DbXJNyvjT6NGXoOWemhf80HJADWNOQko9ksjaXepvSm3iCQ8vo4q0a1ZriM1KRpKGPd/VqU5Ea3
	rLOUh0KyBZuOMwNsjxNn36dNarVEoNTvz5I4ZJmw
X-Received: by 2002:a17:90b:3fc3:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b8e05dfd4emr2777065a91.16.1797165157462;
        Sun, 13 Dec 2026 04:32:37 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.167.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536080dsm1344187b3a.36.2026.12.13.04.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:37 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sun, 13 Dec 2026 20:32:22 +0800
Message-ID: <20261213123222.218791-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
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

meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
in hardirq context.  It reads the IRQ status and command state, reads the
command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those register
accesses can sleep in hardirq context.  Set .use_raw_spinlock in the
regmap config; the MMIO bus uses fast I/O, which makes regmap select the
raw_spinlock implementation.  The critical sections only perform short
register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT builds
is unchanged.

The threaded-only pattern cannot be copied from meson-mx-sdhc.  The SDHC
primary handler only records error bits before waking its thread, while
the SDIO primary handler captures the command response and ACKs IRQS
under irq_lock; the SDIO thread then starts the next command or completes
the request.  A threaded-only conversion would move response capture and
ACK into the thread and needs additional guarantees for ARGU lifetime,
ACK semantics, timeout ownership and ordering before the next SEND.  Keep
the current state machine and make its existing hardirq context safe
instead.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Explain why the meson-mx-sdhc threaded-only pattern is not a drop-in
  replacement for this driver.
- No code change.

Link: https://lore.kernel.org/all/20261212055706.33695-1-shanshanzhang711@gmail.com/
---
 drivers/mmc/host/meson-mx-sdio.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..b3eafed1826f 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -110,7 +110,7 @@ struct meson_mx_mmc_host {
 	struct clk			*cfg_div_clk;
 	struct regmap			*regmap;
 	int				irq;
-	spinlock_t			irq_lock;
+	raw_spinlock_t			irq_lock;
 
 	struct timer_list		cmd_timeout;
 
@@ -201,7 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	send |= FIELD_PREP(MESON_MX_SDIO_SEND_COMMAND_INDEX_MASK,
 			   (0x40 | cmd->opcode));
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -220,7 +220,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
@@ -406,7 +406,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	u32 irqs, send;
 	irqreturn_t ret;
 
-	spin_lock(&host->irq_lock);
+	raw_spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
@@ -419,7 +419,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	/* finally ACK all pending interrupts */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
 
-	spin_unlock(&host->irq_lock);
+	raw_spin_unlock(&host->irq_lock);
 
 	return ret;
 }
@@ -457,13 +457,13 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 	unsigned long irqflags;
 	u32 irqs, argu;
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	/*
 	 * skip the timeout handling if the interrupt handler already processed
@@ -633,6 +633,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		.val_bits = 32,
 		.reg_stride = 4,
 		.max_register = MESON_MX_SDIO_EXT,
+		.use_raw_spinlock = true,
 	};
 	struct platform_device *slot_pdev;
 	struct mmc_host *mmc;
@@ -660,7 +661,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	host->mmc = mmc;
 	host->controller_dev = &pdev->dev;
 
-	spin_lock_init(&host->irq_lock);
+	raw_spin_lock_init(&host->irq_lock);
 	timer_setup(&host->cmd_timeout, meson_mx_mmc_timeout, 0);
 
 	platform_set_drvdata(pdev, host);
-- 
2.43.0

