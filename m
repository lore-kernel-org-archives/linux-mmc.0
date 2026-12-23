Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996221;
	b=ST2qnx6JdzqFWtD46erwQCAj40/YmbiTSDjGNqlVFmIHVaOLVkAEQvsn20jDZmM5P85+
	 Skwl0VDhLK5A++XbKIUkUh0TPY5aHUxeiQwauUADgx0kYTAZyd8GCE6B7eaDKg6gU6eCU
	 vv5CDR4pCHhteCsXO2X1XKJfY1j7UoRikRW/R+2YJKrFX8zEAGtbXjjKssmTBjLZQnm1Z
	 +iCvC7i+0LNWgdgTkgtosm3cDlb68jUI7VIqeV8Tet3o19KFBgFW2QwbDln9t89KJN0w1
	 YUb0E+nBNM0NaMwtSN7YreecLpRStGDfBYuU0x/kLqR/zjDiAegKQPu39t7nQ/M/5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
	b=cUgvAZDWhV+Fk/ZuIu1zZ8dzq+wnMEseiKRS9uZbNPMhBs7LBI2rAWglMuJ4oqhZbUBh
	 iytSo/BCAzRU5/T3NBCwrlBtncOCUf+Tjg3ogORanVJFgLad1qgNLXkpvapmD5lVTgFQ+
	 hPfjEVrxZjCJi0QzNnpSLPbyN+DDqvpCCPXgEQzExj77cYyKRyVtDBFCQAZA/MlitB4NU
	 ALNimVA2YVixubpbadsSq7papopwL8QWd9qEXmvHlPpVnVkrpAScHQg8hbwy90N7YBkes
	 2BwHQELP4bkPeCqjkwQRp81psLdyw8dWnPdQwsYopgx7ypC9kvRXOPgm/e03w9IVIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DhWW/7Qx";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D555A606A333
	for <linux-mmc@vger.kernel.org>; Wed, 23 Dec 2026 03:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D555A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhWW/7Qx
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso446311f8f.1
        for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 19:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996219; x=1798601019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=DhWW/7Qx9EwHj5py3HHcx6YOB4Sg+uSauiVlUyQqtgmmBcoAUrzgr+oRJnlc0gCsCs
         6SEAECV+qFt3q1PJjwRY2BTHlpBdHGR9wRPx+zCZry037g1rPIDwdfHviWp8Cs8Zum1C
         xq1VI9BjtLk7sAIIReD7G86S1+m0xo+H0DUU4FTNZqBoc5jBMfPME3L9fnm6MuaroVes
         n8rYYxcN5ksRBo9+ks2CJse7ImNkny4ScctYfI/xX9ST/wTkOCV4BAmaLf4sto3dPE8F
         KXfF6zz4OGuMptahqDMid1YN73EkJYw0JXfG31oIWHp0fFjap8ghJ+G6uoNSkovl1+n0
         Xf8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996219; x=1798601019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=lmocKvp8bnOgob02Eyr8FOPsl6sixf2aAnoZgBenw3mUT3IR2CEifdvsi7enBkvHlZ
         Ia0sMG8BtgnS73kQAbcNrm3gs3XBL2+b19mu9BJX0ISOK3GIXe0xKUbbPhyPKjmegmbI
         QH7S/B2UBVgd6boa8CZMGkL3IC8bdLOt9cLPpgkf1+XVbhANKdxuNvAVjxmswEr502nX
         6YFCys98EhLLfYYsCqyeYWkSugdUPGteFQ7WfrdpO0Sh5mzawV/4BZSrBbzZrBAyn0ni
         yHKHw7BYgGFwmfk5Szk05D8VN+OaIqgbcSCMMTay4EEXdI5Dc1JYflkffnVlUySNU73w
         OlRQ==
X-Forwarded-Encrypted: i=1; AL+hErHvLAPkVqaBCUET4GteLuBCZuV/sKxDZtWPUhu4cyrtdmC7uZ6pjfaJugDAcEFrMPcYKO8U6m9w9qU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtxkmtP02UCkJG0hBOUerfUapTl3xarqHFwujVUpWaPYl36KbA
	GQoW7FPKsLHb6Ay8E3f1XlascG6kpx6wrAbfoci3qzg00Hrdp9fsWc4X
X-Gm-Gg: AZFdTZex9eb3D4+0Lf4aXjoCxU6RneyQq2qLsnK/gGcL5aJsO+92jhnR4RPtZ5rXlwb
	pEeTl0epItIARIPtCl/BiuAxisn/7jPvR5KkUql+g3JjJZzdNaqe/MzIXv/xrwWbQ0JkXoOoizF
	lNbT/nZ8TtqcXiVbXnBAYLr/Jlcwxryslkth9WwBBxfuu6PWZQDia7ebNM2xFgbKVImJ6CfAZJH
	DlVN1KRT9hPso8fKKHxo5gh1iVKiO+m3M7+Y+u3Y7Z6riI0SN6xEg6Uc2uVpS7fxLc7iD+uG/8a
	qK9ukEdLO1T/yDL+V7EnBz22q0c58aBzgKM48Tt1UfegDmodVLuTAz8nbxSQIiKoxbEMsNlz9xz
	XBOcMozBEcEXJc5Vd8LdOGvv87jjOr/I6UOugrHyobooFnEo3rjXGVPbtzou+QjZ1YlgnL1BkRs
	hrvovpn9gRWn1CBSeWqUolSCeVFpoWBeyjgTnQLe8KZopvYNVajNQhHjgWecL/+I/+S96Drg4tk
	nVTdhYpjKjCEvRA/4jFmfHRG6Ieu8C5FF0Y/5flHYePxbxZDs/KPbZvscIMOfS41UiGD1f35oVW
	hxGZ7LZZJ7oMKlMa/N83eUJCuJflwdZvshdgeoHfKie/0R6b2HoGiaQeftre
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr7617501f8f.6.1797996219172;
        Tue, 22 Dec 2026 19:23:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:38 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 2/2] mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread
Date: Wed, 23 Dec 2026 11:23:07 +0800
Message-ID: <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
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

The primary IRQ handler takes irq_lock and accesses an MMIO
regmap protected by its own lock. Both are spinlock_t locks,
which can sleep on PREEMPT_RT. Since the driver requests
IRQF_ONESHOT, the IRQ core does not force-thread this primary
handler on PREEMPT_RT, and those accesses remain in hard IRQ
context.

Use the default primary handler to wake the IRQ thread and keep
IRQF_ONESHOT. Move status reads, response reads and interrupt
acknowledgment into the IRQ thread, removing the command handoff
between handlers. The IRQ thread still reads the response before
acknowledging the interrupt and synchronizes with the timer
before starting the next command.

Found by static analysis. No runtime trace is available.

Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 1ee0d28db100..83ae13106092 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -119,7 +119,6 @@ struct meson_mx_mmc_host {
 
 	struct mmc_request		*mrq;
 	struct mmc_command		*cmd;
-	struct mmc_command		*irq_cmd;
 	int				error;
 };
 
@@ -401,38 +400,23 @@ static void meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
 static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 {
 	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd = NULL;
+	struct mmc_command *cmd = NULL, *next_cmd;
+	unsigned long flags;
 	u32 irqs, send;
 
-	spin_lock(&host->irq_lock);
+	spin_lock_irqsave(&host->irq_lock, flags);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
 
 	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT) {
 		cmd = meson_mx_mmc_take_cmd(host);
-		if (cmd) {
+		if (cmd)
 			meson_mx_mmc_process_cmd_irq(host, cmd, irqs, send);
-			host->irq_cmd = cmd;
-		}
 	}
 
 	/* ACK pending interrupts even for a duplicate command interrupt. */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
-	spin_unlock(&host->irq_lock);
-
-	return cmd ? IRQ_WAKE_THREAD : IRQ_HANDLED;
-}
-
-static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *data)
-{
-	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd, *next_cmd;
-	unsigned long flags;
-
-	spin_lock_irqsave(&host->irq_lock, flags);
-	cmd = host->irq_cmd;
-	host->irq_cmd = NULL;
 	spin_unlock_irqrestore(&host->irq_lock, flags);
 
 	if (!cmd)
@@ -681,9 +665,8 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		goto error_unregister_slot_pdev;
 	}
 
-	ret = devm_request_threaded_irq(host->controller_dev, irq,
-					meson_mx_mmc_irq,
-					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
+	ret = devm_request_threaded_irq(host->controller_dev, irq, NULL,
+					meson_mx_mmc_irq, IRQF_ONESHOT,
 					NULL, host);
 	if (ret)
 		goto error_unregister_slot_pdev;
-- 
2.43.0

