Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886147;
	b=e213uR0f7uzt9hSCpbFNxGc2SgSb/m+6qeFVqu6nFKiohvQMfQR9s1lekp7nWhe+UKmr
	 GeKN+ZoLQnpjqWPAgTBYmdzLCzS0RPusZGLIOxOToChk8qvBOmNMVs1O1cxkG5IAWbKDK
	 rK54D6+8KA1dPIigH2M2tNauFNymsIP30fgCC4TrXsqO/BlvDrGpkZ4sAXEE+Ykdr31cY
	 ezl//q2M9zCn3tI7LmR05Ignb2T+hNaIjy/ysdLGQ2CcJh88ttQJ6KhbdvLMFvFSbZhbH
	 zB2otWB/fx3lnEulUxlmes43gmzWSTt/iH1ICNR0JnHMHLSMKzq+/qdRK9rCVrSO/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
	b=mwW9dk45xCdEUd08Ootl+ojVWVMpNDl5evu70cQXwKHfiQpDztNvqaSDMAC/+NqDpbJ6
	 aV5gBAM5ghFM13YqLsxAZsRs897eV5VSPDvmh8JsuqdqgniggwEl2YB0qo+27k842QjaT
	 AUu/74kDPyCf56u/EYYHs5oH/l0rss6ZdrpfZp1F138rTBjcT38qTcSP+yv44/ApBC7qG
	 CQBVzaN+/aB5AnVZtMoSY7ufoM1ejUVCRpJFtIB1zpy3lquHRDjz88/VURQFxP0FbHzgv
	 NLyUNhEaYA800UGqbZzQwmxvMbcuMJJQhPf6wDa02lRsDIAc4JtvVfFUk5dsSnIYDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4v2rbF9;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B209606A680
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 07:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B209606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4v2rbF9
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f3d84bf925so556775ad.1
        for <linux-mmc@vger.kernel.org>; Wed, 09 Dec 2026 23:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886145; x=1797490945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
        b=p4v2rbF9gu8uCGSJSOwZ6oRjiRVQrET0xDFfy7Hx5I7STNTP6CnislLdkbcNCmHRo/
         +o+ld83cvlXs6pZA1NWiiT+4bCqRkYIVwoQD74KWCd8g8swzibn30y1YNL2buO9/k5al
         RhMJE/xuIOemAfKMMsZcXmVf0PsEKsB9OAUAhVFVw/IqIcl8s5movsRtfwf6mk56eQFQ
         LZ0/VJVDx06zPnpAJh52pqZ9F8+vO/tFEWzT6zHiandX0Qbcq9WZw2BVHhHs1rU2/Lzg
         QdKHxBjRNzjSzXnhbCGH3mBFUoJ1NmncuyS+2OrUSwr5uMogwo379p97e8adRHXXoP2l
         a5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886145; x=1797490945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
        b=rsNr3wNVggGKAynuB85/ARlUYVqpBQ53fKYd2GRdaP1Z3O/dN05GmS7cYr+yTk+kJp
         jaSRBWvz46xMEPgzBQo/ZJutufK8mMvI5WA6s5E7dShYxqLfzLSRUicUxQKq0WTbVlq7
         ZcOK3fqI4IRpGGDCWuT1pdHwQthHLyqiMA6d67sS57wSNbzwDb+9vma14szGw4t/0lio
         gH+MbBWHyfJZN/RJmIwmGFWXhthdNV939oEjaK7Rij6teyTU24R+tNV5Y+OOItqWM5J0
         Cfu/LygU1A0RIYmshETcUA/1k+AEEKOC2uC7sv86OFEkt33neD5A5Ijxhm/mmLODrG/8
         GZBA==
X-Forwarded-Encrypted: i=1; AL+hErG97WtSjNtVaqzK5NNv0jCL/ltfmgy6e87na/4oFYOZplSt/SXAMbjaAyLTbNzn0MaqpCYqqaRT/xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf9Z4n/JDhKQ6TxroQ42iCJAC/2YnC6mZN26S8xteHvrYGhL2n
	LK/nZKjN5Huxz/lZBIQy3UbNIVwsrToyNUxXKPRpXnZPZcSuYsZTYTSq
X-Gm-Gg: AZFdTZd7EYtszS2owICcoKWyYLs0ram7T3kJt6uYcS/ArdNx1Fyon4IoZ98sOanV4N4
	K7lBuo4eC/weNvYD1nLGq++0FqdLojW+NKCjgDzoZZQ+LAw5MtmEY5faWY+FOAWt4NkvANPS8G7
	z1bncYR9CxCStPfNwucuahfvAmiobJyzKDGnzPlaW7fIo8bEyAEEFnELUfdlzjqpyxbWzlo6GwI
	W44mpvPZc05VuKoLYZR0E+OfDpoA54RwB9AOQceztBjQjsNskE3pbq+NQc4zxblwiD6X6lqpbLC
	mEznL4LcAUGg+cRJhDBOHsm3gFc+MJalOCsNC77LOPKNyiHIOkoeQUFG+c1lPHWz5oDSm5ObdCm
	2efxq5YDGG7emSuK3l4R1ojtO0rpyCP76+xuuIpq+LylOcA1hHs2VvHzLKEH0Mitm0iBLlJE6ar
	it7Xt76yQ/3x+JQ/bbo/5AcnMY80VOcblXPDrt+jZ6UdFOnKoaSdudvXs8PiZlTJQsFxXoB7tT1
	7azTQC8jB06Vuk+Tvuc1eja6V52kqHmHpnTuMvY97uuZ8Of6qLJjTkTnIhR/SeeuH/b8T/cJjpU
	nsRWDf3xt32E1orJ1fKwcCiql84b22rGp8zyaTYZKRrHv0sllI42yhlaqkihHhOk190/ewPpIUe
	73NvHcoaLnCHC7mZtLz9ApmPk10l1kmzUP6xG0/Tx
X-Received: by 2002:a17:90b:58e7:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b89d15c20amr1151789a91.41.1796886145418;
        Wed, 09 Dec 2026 23:02:25 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2543802a91.4.2026.12.09.23.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:02:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Thu, 10 Dec 2026 15:02:07 +0800
Message-ID: <20261210070207.367475-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161130.Qz2Vnt0p@linutronix.de>
References: <20261209161130.Qz2Vnt0p@linutronix.de>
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

The IRQ is requested with a primary handler and a threaded handler.
The primary handler reads the ICTL and ISTA registers through regmap
from hardirq context. The regmap uses spinlock_t by default, which
sleeps under PREEMPT_RT.

The IRQ is not shared, and IRQF_ONESHOT masks the interrupt while the
threaded handler runs, so a separate primary handler has no advantage.
Move the status decoding into the threaded handler and request only
the threaded handler. This avoids regmap access from hardirq context.

Keep use_raw_spinlock for the regmap; it is not harmful and keeps the
MMIO accesses atomic-safe.

Suggested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary and threaded IRQ handlers into the threaded handler.
- Keep use_raw_spinlock for the regmap.

Link: https://lore.kernel.org/all/20261209034654.237594-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209081634.ZQ9pFasM@linutronix.de/
Link: https://lore.kernel.org/all/20261209161130.Qz2Vnt0p@linutronix.de/
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 32 +++++++++++-----------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..85cb7f5a9914 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
@@ -534,11 +535,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
 	return val;
 }
 
-static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
+static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
-	struct meson_mx_sdhc_host *host = data;
-	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	struct meson_mx_sdhc_host *host = irq_data;
+	struct mmc_command *cmd;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +547,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +570,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +825,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL,
+					meson_mx_sdhc_irq_thread,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 
-- 
2.43.0

