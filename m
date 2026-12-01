Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128303;
	b=zY0LTkk8RDefOD4kAjARfP95dqaFH/nHz+vEYuPyHO2N9box8dsChlFlp2Kyc3bMH5y3
	 US3m8Trd0InOlDnQL7Tp7snkghC5/Y3tqrIwQ66LvfwcVHt8u4A/HowIVpPHHjslPfr7L
	 ULuYMVyQ0BkwvUeyVWlaQ8zvBJOnQbZX7ZRIIIP3ByzVK8GsKFrBdNnzY1y69J2CUlfti
	 l0PI4PK+SEJhAaICKecxgvDUr4VYdf9nXlp29ZSD5+hs7xusKAg1xtSc+Bmo7IX7iKlvc
	 zK919osYatzwDq3pJ/r0oZxu3GexvQbCS/YgkTQ0iperD4cSv3Qem7Wsit7ZDtOxP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
	b=rpNViqx0JIQYSmtCSFcAm96gULymY7xXikWia8EBokjkF4znnmLypDat10hNs9bfjCOF
	 EThGCAJuM7q0EWRcdM1wqUuMOCwipGJWEyb+bj1/ynPym/CY3J45k0DDCxCXwj19b6tJV
	 rsa5zY1CQDPf6mR6BnDm8R7d/FA3nSG+nzQWywacRrbqx78fkJ723CbBHtZs2A3V646Q2
	 YUk7+ArgejbLXklWW2FUqy96bZxUU7xiFjuhNE78ywnbhyLYKHH3TP3oiJB1mO7nJ3vkT
	 Lem97EnOUzcFbplk86pMrmjrBA2sbcrGzzd9XQUvzUbu6pQGCgNh6Juvs0jXun95tlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7iIdOxr;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103CB606A31A
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 12:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7iIdOxr
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so67759395ad.1
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 04:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128302; x=1796733102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
        b=W7iIdOxrGWAirknnJ4LXnkAeeY+8RFw+e/bSKn3CeZBnPkUPC5NSRaAcSCBUFwJfJh
         0l9BK3jg9r3ZMDIV9vfY0Yb7oTiMBCPin6Qurt/ticFPHg+odiB0IEtT6KvRXxqBFYZF
         NH21u+cIwrO7li8a8BpjIiW4Ds5EzMzJ+87cLvzhJRtHSDqHAELQW9Rrep3fySdMxgWW
         cDYFGxEaniT1aOFRLbJBgGewSY0fc7YoEAT3foFgTCkCYw+N2+icSBKV6ON8v52uw0mN
         ZavrVWn2+qqtykMR4h/rrHhkdmBkwx5Jkho1spbVfpIS8J/t5ukEY08qvqvxAViBNP1b
         pcjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128302; x=1796733102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkMq+AFvU0vVAaX09iZ+CvyDtf2nMtSbJcLgqILr3co=;
        b=ARTCe6Xnh+WU4SF+KK7h5mYA6boPioCQx7DwyHrchYtVHhy0N8J1Z9HgygcMCwFQ8q
         XbdRadMVv7fVPdiVKechVczkM2E1SSXSdxKfNzIz4IrVEZY/RgWgCtM8VcKtxu2HrANl
         cDCfRL48U3/1QCIRAPzsiwFf5RpixYzLAVNUA1/mW4ylA5G17zbYj76LfoQBHVFeNFpT
         acn2ISVMoQoGAuKXovu74vxNhSaeVeUi9yGgXooGgpV1OuDwGvgI8n1TlPYMIFUs061E
         U52r35MiySs43u1KgiHyrRMSfjdwESovofkMUFi6e6WjUm67ZgYJHKjGlDo6ilDpiWI+
         kqAQ==
X-Forwarded-Encrypted: i=1; AL+hErG1MwYb3myKjBHzB46TPNZKw3d+Z2R5dg5FnxCR96+0rpQU52D/tYmQ3jHMqZl9kGbAlRt62PxEuwk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CK3COHVW4wVSz1pRVnigJWjZUYxqmWvx40SmB8IhhCzfimTSs
	vSNTvhnf7Q55YyPcUkHl+RlSobUoqlt1iGjJ0GgFCPMbH6RIsUgr2JkT
X-Gm-Gg: AZFdTZeOd7IPeAvGT6KcbUkCqaaYrW5RMuikAfBG1WJAUcPMeLGJr0a8ODtUQkT1c/o
	txsYLP8D823i0lfF7zXjuZ38XveAdslo/nPL7Nl7sJT2Y4ma/aKgumrbiw5NCr10bTcqotwRISk
	Wn/7TwGzLlllXNgh1/qezkvDbDAz1CjWOa0Fv6CHyULBXPzpBa4uyRXPVrkfA2IBCPgejGyrj5K
	2WwzXp5cEcc7JSCdqiawzCSwMUU0kK35peO0Fn+c7BH/X0mUOigt2kuuYnQFIMCyNqepzUqpGnz
	iOYbEEmrNr6Y2STdkdp8cKeTS8wjWjSMitEwuAR5QMlhbeXVvNKF1lwXjgrDD9SIUtjFYK0hPYA
	eLq5vS7lt5Ic7+mqtridqJLhYpVHFdjavMsPqSUvuw8MuxG0BJEWkUb0HExhpoGIod+kPZwNAIH
	OWwCqh2Ub5hSPsD1ZbuLe5VmppNRbaMnaD3SFbTBFgobdcxxFpxCeQPJd7pWSvPy+bjfnWpxZvG
	Djcq1kEfAqFiwYWrBBiPveILGt6qbELVRNmnsqrCQcpCsw3hgLWDwCREpLeKxhBfvjDeY21sC1F
	WY7MeQGzSImemYr+rg4sGEyiXDv44k4rsQXdvgfPXCJcSja6vLM=
X-Received: by 2002:a17:903:1a68:b0:2ed:205e:eac6 with SMTP id d9443c01a7336-2f03f16993emr357038065ad.39.1796128302187;
        Tue, 01 Dec 2026 04:31:42 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:41 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] mmc: meson-mx-sdhc: complete failed DMA requests with zero bytes
Date: Tue,  1 Dec 2026 20:31:29 +0800
Message-ID: <20261201123130.814-2-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
References: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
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

The interrupt handler records FIFO and response errors in cmd->error,
while it records data CRC errors and timeouts in data->error. The
threaded handler checks only the latter before it unmaps the request
and accounts the full transfer. A command error can therefore report a
successful transfer length, and a data error can leak the DMA mapping.

Clear bytes_xfered at the start of each attempt. Wait for the controller
to finish or reset it before unmapping every data request. Account the
transfer only if the command and data both succeeded. Propagate a failed
ready poll as well, since the recovery reset aborts the transfer.

Check for an idle controller before programming the next command. Keep a
DMA mapping error local to its request so subsequent attempts can retry.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Link: https://lore.kernel.org/r/sashiko-outbox-192112@kernel.org
Signed-off-by: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
---

Notes (meson-v2):
    Changes since the RFC:
    - Separate the DMA completion fix so it can be applied independently.
    - Check command errors and idle-poll failures before reporting progress.
    
    Sashiko flagged the command-error case in the RFC. Codex assisted with
    the implementation and changelog for this revision.

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 85 ++++++++++++++++------------
 1 file changed, 50 insertions(+), 35 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..1f8f8f0fbdb6 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -100,9 +100,9 @@ static void meson_mx_sdhc_clear_fifo(struct mmc_host *mmc)
 			 FIELD_GET(MESON_SDHC_STAT_TXFIFO_CNT, stat));
 }
 
-static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
+static int meson_mx_sdhc_wait_cmd_ready(struct meson_mx_sdhc_host *host,
+					struct mmc_command *cmd)
 {
-	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
 	u32 stat, esta;
 	int ret;
 
@@ -111,10 +111,11 @@ static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
 				       MESON_SDHC_WAIT_CMD_READY_SLEEP_US,
 				       MESON_SDHC_WAIT_CMD_READY_TIMEOUT_US);
 	if (ret) {
-		dev_warn(mmc_dev(mmc),
+		dev_warn(mmc_dev(host->mmc),
 			 "Failed to poll for CMD_BUSY while processing CMD%d\n",
-			 host->cmd->opcode);
+			 cmd->opcode);
 		meson_mx_sdhc_reset(host);
+		return ret;
 	}
 
 	ret = regmap_read_poll_timeout(host->regmap, MESON_SDHC_ESTA, esta,
@@ -122,11 +123,13 @@ static void meson_mx_sdhc_wait_cmd_ready(struct mmc_host *mmc)
 				       MESON_SDHC_WAIT_CMD_READY_SLEEP_US,
 				       MESON_SDHC_WAIT_CMD_READY_TIMEOUT_US);
 	if (ret) {
-		dev_warn(mmc_dev(mmc),
+		dev_warn(mmc_dev(host->mmc),
 			 "Failed to poll for ESTA[13:11] while processing CMD%d\n",
-			 host->cmd->opcode);
+			 cmd->opcode);
 		meson_mx_sdhc_reset(host);
 	}
+
+	return ret;
 }
 
 static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
@@ -223,8 +226,6 @@ static void meson_mx_sdhc_start_cmd(struct mmc_host *mmc,
 		regmap_write(host->regmap, MESON_SDHC_ADDR,
 			     sg_dma_address(cmd->data->sg));
 
-	meson_mx_sdhc_wait_cmd_ready(mmc);
-
 	if (cmd->data)
 		host->platform->set_pdma(mmc);
 
@@ -382,12 +383,19 @@ static void meson_mx_sdhc_request(struct mmc_host *mmc, struct mmc_request *mrq)
 {
 	struct meson_mx_sdhc_host *host = mmc_priv(mmc);
 	struct mmc_command *cmd = mrq->cmd;
+	int ret = host->error;
 
-	if (!host->error)
-		host->error = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (mrq->data) {
+		mrq->data->error = 0;
+		mrq->data->bytes_xfered = 0;
+	}
 
-	if (host->error) {
-		cmd->error = host->error;
+	if (!ret)
+		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+	if (!ret)
+		ret = meson_mx_sdhc_map_dma(mmc, mrq);
+	if (ret) {
+		cmd->error = ret;
 		mmc_request_done(mmc, mrq);
 		return;
 	}
@@ -572,38 +580,35 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
 	struct meson_mx_sdhc_host *host = irq_data;
 	struct mmc_command *cmd;
+	struct mmc_data *data;
 	u32 val;
+	int ret;
 
 	cmd = host->cmd;
 	if (WARN_ON(!cmd))
 		return IRQ_HANDLED;
 
-	if (cmd->data && !cmd->data->error) {
-		if (!host->platform->hardware_flush_all_cmds &&
-		    cmd->data->flags & MMC_DATA_READ) {
-			meson_mx_sdhc_wait_cmd_ready(host->mmc);
-
-			/*
-			 * If MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH was
-			 * previously 0x1 then it has to be set to 0x3. If it
-			 * was 0x0 before then it has to be set to 0x2. Without
-			 * this reading SD cards sometimes transfers garbage,
-			 * which results in cards not being detected due to:
-			 *   unrecognised SCR structure version <random number>
-			 */
-			val = FIELD_PREP(MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH,
-					 2);
-			regmap_update_bits(host->regmap, MESON_SDHC_PDMA, val,
-					   val);
-		}
-
-		dma_unmap_sg(mmc_dev(host->mmc), cmd->data->sg,
-			     cmd->data->sg_len, mmc_get_dma_dir(cmd->data));
+	data = cmd->data;
+	if (data && !cmd->error && !data->error &&
+	    !host->platform->hardware_flush_all_cmds &&
+	    data->flags & MMC_DATA_READ) {
+		ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+		if (ret)
+			goto done;
 
-		cmd->data->bytes_xfered = cmd->data->blksz * cmd->data->blocks;
+		/*
+		 * If MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH was previously 0x1
+		 * then it has to be set to 0x3. If it was 0x0 before then it
+		 * has to be set to 0x2. Without this reading SD cards sometimes
+		 * transfers garbage, which results in cards not being detected.
+		 */
+		val = FIELD_PREP(MESON_SDHC_PDMA_RXFIFO_MANUAL_FLUSH, 2);
+		regmap_update_bits(host->regmap, MESON_SDHC_PDMA, val, val);
 	}
 
-	meson_mx_sdhc_wait_cmd_ready(host->mmc);
+	ret = meson_mx_sdhc_wait_cmd_ready(host, cmd);
+	if (ret)
+		goto done;
 
 	if (cmd->flags & MMC_RSP_136) {
 		cmd->resp[0] = meson_mx_sdhc_read_response(host, 4);
@@ -625,6 +630,16 @@ static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 		 */
 		meson_mx_sdhc_clear_fifo(host->mmc);
 
+done:
+	if (ret && !cmd->error)
+		cmd->error = ret;
+	if (data) {
+		dma_unmap_sg(mmc_dev(host->mmc), data->sg, data->sg_len,
+			     mmc_get_dma_dir(data));
+		if (!cmd->error && !data->error)
+			data->bytes_xfered = data->blksz * data->blocks;
+	}
+
 	meson_mx_sdhc_request_done(host);
 
 	return IRQ_HANDLED;
-- 
2.54.0.windows.1

