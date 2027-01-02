Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890777;
	b=whZjQDfbO3+tKsnMifT7ZTIRaNpgPdtmiQo/WZ0cACJes0PEOi7AHEskSIEgalIEqg24
	 5X3/2Lmql1WkSEnIhVSoRyhowrNAtv7VjF8reLmpoURnOoFOVJkIHyyqXOQNfNSF0K0P0
	 3i8CsqkuYtrHAEpYJxU5lbLf+pfWwZj3XmddX5pbdiNwRJA5AFCfKUoiG4FIYsIWvs6oz
	 OQSxf6k9h92KkO1P9wCsq1lP1/7IaD16USRnMUMuAoKRt9aFH4nUbTRuvLEjIu30J2fQA
	 iY/hqK4G4Pd/wRiZX/iW2CjZccNXyv36sWTi+bCShcbr8pAakV5IvJ2RlEx1ZKdW2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890777;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=DHNHllbbObhdvMf46D/68iMqHD8suot7D6XRxSUeJm4=;
	b=1zcT3wM6N2lWU+uL/a1vPhJHuJYFUODOvIqzYQ3K3USNm6vs5Ll4JUHU6L6CKxfLTqJ+
	 zcJ4TxqhEzsJxSWNMUkO7O+PdgDSNTH2d8wREhTf/G/W7dpQ0tJwXZBvBK6RqIC6zhnQM
	 qd96a/3/PDRX3sCK/SuOhC2FvKflHSP4UotyYyruMcNKAntIpAG0NZbiSz8egmwPBK6VV
	 7xJLuwpD2fxhyC/AlEVlAS6xgmFpxgTv2qzi6lm4sassi0CG46gqyIELDwDtPkDqjHNz/
	 GEiSz6H862n4aCoo/MNTJFaH6TAmv3BOdIHTamORA80kWxF87YsZ0HDwChRq5nJbAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=iW562mvT;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB73606A31F;
	Sat,  2 Jan 2027 11:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=iW562mvT
Received: from abreu.speedport.ip (p5dc554f8.dip0.t-ipconnect.de [93.197.84.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 65CF04C4DE3C4F;
	Sat, 02 Jan 2027 12:52:19 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Chaotian Jing <chaotian.jing@mediatek.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v2 2/2] mmc: mtk-sd: Do not warn about expected timeouts of card detection
Date: Sat,  2 Jan 2027 12:52:07 +0100
Message-ID: <20270102115209.173009-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270102115209.173009-1-pmenzel@molgen.mpg.de>
References: <20270102115209.173009-1-pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798890739; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=DHNHllbbObhdvMf46D/68iMqHD8suot7D6XRxSUeJm4=; 
	b=iW562mvTBcpMsQ6wLxjvUykyk5Xyx5B3QnX28PBc0BTDq5UKgSaf4K362ZUqEJenN8RKE8CswUs7
	sbRApHwr4KEeBpLTYI+geYoFXxAhOGvmC8v0Zw7ekEO1rlE6ZzgUV7371furhSrB02OEQI4oneoA7g
	cfuNo3Xbir6nO+bfNf1X92pAEBMfcvx0+T98CzYIU9eCamvwt1c3/qorE/skmaWYj/6FyNM4xdEE7l
	RtQvhD4N7XLWfLNY7eLYiKNx6kN3f7zGI0aegT/obvxOfbntwIIkDclrkvTnj0z5oiyU6Ottrwcv2R
	nEBl2YxOzuWBuibDwIHHE1zjEjf+XjTw==

To find out if an SDIO, SD or (e)MMC card is present, the MMC core sends
commands which only some of these types answer. The timeouts of the
others are expected, and the core handles them. Since
commit 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_cmd_data")
the driver warns about each of them, for example on the Acer Chromebook
R13 (MT8173) with a working eMMC (11230000) and a working SDIO Wi-Fi
card (11260000):

    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=52 arg=00000C00; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=52 arg=80000C08; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=8 arg=000001AA; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=5 arg=00000000; host->error=0x00000002
    mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=55 arg=00000000; host->error=0x00000002
    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=52 arg=00000C00; host->error=0x00000002
    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=52 arg=80000C08; host->error=0x00000002
    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=8 arg=000001AA; host->error=0x00000002

Device tree properties like `no-sdio` cannot avoid all of them. A slot
for SDIO cards needs the CMD52 reset, and mmc_sdio_pre_init() repeats it
and CMD8 each time it powers up the card again.

So, do not warn if the only error is a command timeout (REQ_CMD_TMO),
and the command is either a broadcast command with response
(MMC_CMD_BCR), which no card has to answer, or the CMD52 of
sdio_reset(). The type tells CMD5, CMD8 and CMD55 apart from
MMC_SLEEP_AWAKE, MMC_SEND_EXT_CSD and the CMD55 to a selected card,
which have the same opcodes. CRC errors, a busy controller, and timeouts
of all other commands are still reported, and if no card can be
initialized in the end, the MMC core says so. The debug message in
msdc_cmd_done() still covers the expected timeouts.

Tested on the Acer Chromebook R13: The warnings above are gone, and eMMC
(HS400) and Wi-Fi card (SDR104) work, also after suspend. An occasional
timeout of another CMD52, which wakes the Wi-Fi chip, is still reported:

    mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=52 arg=90000002; host->error=0x00000002

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    v2: Use macros for the argument of CMD52 (Roman Vivchar), drop the Fixes:
        tag, as only the log changes
    
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tests on the Chromebook were done with
    v1, on commit 4282ca8931bb8 with further fixes and an out-of-tree GPU driver.
    v2 is build-tested, and its condition was compared with the one of v1 for all
    2^32 arguments: They only differ if the RAW flag or the reserved bit 26 is
    set, which sdio_reset() never does.

 drivers/mmc/host/mtk-sd.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index b7a45d56d897f..1fc43e6ae4a50 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -1345,8 +1345,32 @@ static void msdc_recheck_sdio_irq(struct msdc_host *host)
 	}
 }
 
+/*
+ * To find out which type of card is present, the MMC core sends commands which
+ * only some types answer. No response to these is not an error.
+ */
+static bool msdc_cmd_is_probe(struct mmc_command *cmd)
+{
+	/* Broadcast, for example CMD5, CMD8, and CMD55 without a card address */
+	if (mmc_cmd_type(cmd) == MMC_CMD_BCR)
+		return true;
+
+	if (cmd->opcode != SD_IO_RW_DIRECT)
+		return false;
+
+	/* sdio_reset() reads SDIO_CCCR_ABORT of function 0, and sets RES in it */
+	return FIELD_GET(SD_IO_RW_DIRECT_FUNC, cmd->arg) == 0 &&
+	       FIELD_GET(SD_IO_RW_DIRECT_ADDR, cmd->arg) == SDIO_CCCR_ABORT &&
+	       (!(cmd->arg & SD_IO_RW_DIRECT_WRITE) ||
+		(cmd->arg & SDIO_CCCR_ABORT_RES));
+}
+
 static void msdc_track_cmd_data(struct msdc_host *host, struct mmc_command *cmd)
 {
+	/* msdc_cmd_done() has a debug message for these */
+	if (host->error == REQ_CMD_TMO && msdc_cmd_is_probe(cmd))
+		return;
+
 	if (host->error &&
 	    ((!mmc_op_tuning(cmd->opcode) && !host->hs400_tuning) ||
 	     cmd->error == -ETIMEDOUT))
-- 
2.56.1

