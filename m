Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055043;
	b=OxrlCrlG9JfEuv/ebLjJg4Yg04lAHPzSHgJQzqG7ABiYXgc71CyCTnpVaLDj75f2XgNT
	 kpjRoXrA5MjHw4KAoLdwaOMXdxaIFZ8nXmxid/Zxv6nzi2yh0X4+Eh+HuXr1K1NJ7C+st
	 +UcfD9NMqos1nom34GYWoWdrDJwjhpLTtroSeuVJA5U3dQyvJJDN4ogdygQMeFSIVqBx4
	 +ZzWVYuD4+1YvWuvFExEfk/HnJPgUoBQdJQrQq+X3sa35Rp7rwxyF7GWKeDAGUCuXnHL8
	 IYW4ff0sgg11PGwJBpyV7tD0+yL/hXB5sBduaaReAmgSfKDYbwWu6cWY26cIOtKWbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
	b=h/SDxloUkNNPxPPI+Tjqx3+JuN/5IDehQfcpy4qD4qopfUwmt6OMUocaDbClRY+YwErM
	 1y3WI3aLuxeSYcYzd6aWfQghuue6Lj9DWvu3Azu/XjdgrYLN1He5vRZyYVqZxdDSsSgPP
	 pu2zDnr5TfpZ/uNpi9rU0L8s17mZHeq9a63as8UROMUQepzcH1Z+i6N027snn+TxRe/MB
	 kHJXbxCqbeGD7B3ajsMIROumsP6TY8d1PgJRR9hrm4Isb9SozJL4asGPpToFWTvBLVnxu
	 N1EZnbRUTs59acVXB+PMlMW38XXiKVoT0iMZvRePpMiVUqOP0bPFOjMJk/nOjrMTwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDnkjxHm;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B54606A31D
	for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 05:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDnkjxHm
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1897021easo1408357a12.1
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 21:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797055043; x=1797659843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=CDnkjxHmJgaI+R0RXyoPR7/VOM+2ojwD9lgu8dHwRxrdMUkZ9SHJCqheb9iVNigYsD
         H36UtFUDKvT7A0hdTyNHrSdyXY8y3xg6rED5ouVdjLqO4yhLAdn9sO5gNRftgjSXGBs4
         n59gbI04QWmJay2yUNdvHAr6AgAEcbmJsMMfP6jPIA9FjDMK0XOXlLB21JA7rIQJ9fRt
         GmUCDcHcEpWmbz7mKH08wvkhA+E3CerpQdaF84yAXOnJBRvG59LLicGSUd+D8Zz1kVuu
         BmwOE6XoJhw45qdJtU/AUVoh68Mzy1pTjxekPHOqoM337hxWNVpSmtxBTMJq0SY0lGCc
         6Zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055043; x=1797659843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbgQONY0VvcIDe7QsRku7gvtCj3NAHaNTOPiZRzUbqc=;
        b=d1vOn++hm0K2Q7jb+TpmfYaLTb9H38IjmZEkWfCIiyaHvMja85ShIDCFlFqwGZYQyS
         2YYGSI9FPx2kuiKXn0ccqoFhzNXXUwVmy4GIPl9vuf6KVXE2EgcqJpbcTgG63BbjCpDj
         t+CEfoZVQB3SIz+Q9KxMO3CFPexa3jvp1BVGRbcrncRkDxh+a5P2V7/gbft55rQ4WcgL
         Co9eTExc1Y7bxxjaoZJmw6OLBD5vauyt6FkiTLyfcBtDJSoO7UTqhNKkcUcTtGiVmVTX
         cxXCNpO8T84Dy0jjIybWDwunULnftzUv0TbKW1YT9Cn3f0fuOLeqFTeKMkdR+7vQRrUM
         m2XA==
X-Forwarded-Encrypted: i=1; AL+hErGITpFmeAH3fjXMkjpbH1nZBoqsDS8uvK44TInQOnem7jBlZliTeAJTf63P3sMtaUwMYXSvrDvC7VI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FqngIgX8qskIE1rYOIuSAPNkAh3TMaHWI71Y4OQpw9LHfd54d
	ja/fXEkBQ6Kw5MLfHvKpCupP5oKiPIovSIme5BG8ruA1QnuUmbCSeVLe
X-Gm-Gg: AZFdTZd5yFXYGT+V67mR9WCWIDleb7L36v+xLvYpdgLohN6TbJJQHayMIy2bh6P8FqA
	kHFmCJdk2Uyi4YfKZYxYVjhsQMDgY9VJb1Hq1BklN/RXETbM9AH23esHCT54+IAbWoRdz3Kpo9o
	/qe9wexJ3gv34D2jweUUGJAgR8UE1StdUEmlgkpsVWFY2UFloidHiHYcoGXTIcwzRb4kpT6Hx06
	YW3scHXuuXOuwH9EuQpGnCkn0f1yD4IpwMjjaXrrxKe7f19nheDs2sabDn5qits95Z6S7P2+8V1
	zXD5Zqsuh+tqOaOjuWaWqaHL2gwryFS48CjdupHKoazGw9GMHGAw8+kX+UkyCdjzGyab8cs8W90
	BX8nNXkxUCCCmsvLMFytDWLE3YeE2Ih2eT756Dxuvaq+izk1D28xagt2PFnW4skwvyUVsJl8yzS
	cO3H81KZchVeM/WL2RFeHEf7ZA+mSd4fejMMEH7zu9xQj4tASUEZa/gbrv7KTK80Labfdpz41lP
	v/iJp8LxnTO4RbxrXI0xdUfOyehOcky3uxk3vpUzIDOLHF4Nz978LLRv7t0rl+JtDEqZwjaLH7h
	uafPCKkY0BWsvjJwTdto5TyexQ6uIA/DjVY4MCXNblq32m4VUkTow6lrfulMYp2CWervZHOEKeb
	ST60vyvtOYe5H/VvVtvM8iA==
X-Received: by 2002:a05:6a20:c885:b0:41b:6817:2878 with SMTP id adf61e73a8af0-42340b23a57mr43558637.12.1797055042573;
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-163-163-222.ap-east-1.compute.amazonaws.com. [16.163.163.222])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c871d3sm2858598a12.19.2026.12.11.21.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:57:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sat, 12 Dec 2026 13:57:06 +0800
Message-ID: <20261212055706.33695-1-shanshanzhang711@gmail.com>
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

meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
in hardirq context.  It reads the IRQ status and command state, reads
the command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
register accesses can sleep in hardirq context.  Set .use_raw_spinlock
in the regmap config; the MMIO bus uses fast I/O, which makes regmap
select the raw_spinlock implementation.  The critical sections only
perform short register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
builds is unchanged.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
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

