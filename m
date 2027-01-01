Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842247;
	b=Me2uLHcdtvbpMrhMq9+ByCywwzNwWrgiW+y8jfFfGWuqm5wpqpa5ULAY/jgzdJLYHJJ4
	 qYN4PAyNc+LtgYhBel1mdvB1wVatytD5L8K8Po4ZCdD9nTRjAKQ9wLbZ3p6/4Tl6lFnLV
	 SVsEXmX1nkOy6diKNjIQembIDPziwaysVBKuBERjPUN2ox5ATFl4jVUxCEXQ7lqylCGAP
	 Bb1tPbrfmTaSqCrnJNWTb5CCUd7gGVt/GT8kRh2R/v0dtUPzjzZOAmJbwvztpdx2PrjGL
	 qCqsn7Oh3xfPJWf7x89TIvHJNQF/mHCIbIKrpaU+HyrjdQ1ooK/Kvmc2v2PD4c/T1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842247;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=dBNG+ACZLOW9hdRQqJL7N6+5T0g5imaiSpyJVP/njcg=;
	b=23/BT8PYrLh1bXIYPH6VuayrctIK4CjAHoWK2V429GjK+i59Te8xqxqkHEpA0P7tvwcC
	 LSB4NyyB143afqV7DXJPONoamAOTnqnTwBjmhjyw74Vy2xbWC+m32Mg1khmXIry5nLEAa
	 ttcyHfj+YoztQXFll6b8k0JBsNyDfrRhZc5wTgWmRv7F0K0qa0W+/d6XP1HNzTHQRPsVj
	 kWU9daeYzQg9cMYyd/iKvoZlwQ9hZlOyYpk5SSrvVmYaGVD6k0slMn33+3XmJuZicv/c8
	 yMPi6MAqp1TEejlMghQBbmCLKQSzUIGaOU0ZQRiLiuDQ02bQaSJGn2tneVsD6nPezcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=hmXx2Goj;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF342606A31F;
	Fri,  1 Jan 2027 22:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF342606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=hmXx2Goj
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 0791D4C442F958;
	Fri, 01 Jan 2027 23:23:42 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Chaotian Jing <chaotian.jing@mediatek.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Wenbin Mei <wenbin.mei@mediatek.com>,
	Pin-yen Lin <treapking@chromium.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] mmc: mtk-sd: Do not warn about expected timeouts of card detection
Date: Fri,  1 Jan 2027 23:23:33 +0100
Message-ID: <20270101222334.160331-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
	t=1798842223; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=dBNG+ACZLOW9hdRQqJL7N6+5T0g5imaiSpyJVP/njcg=; 
	b=hmXx2GojbPqDomrEEA7GHqdIseQDueuANxhq3/HnMcLf1YN9FqLCUm7m2fUdheqaXdzPN3Y9W/cl
	/+2Mo4/yzkeAVSrWE63kLFyAbsvf1GWF8DAixPvsv3wQzY26gwTp45IfCZNFjbN9aerf7CJ3DIXNVz
	4aWPv+lUop2AA+9/ocG0faZizg0hZwFk+QpNOB5IE5Wkh8N//345ys6/W9rA6W72ZDvvYVyK+673Hq
	QvwN+by3BoBdTf2vOGhBvXMkhxSqfVW0aYG3JYDeT2jyZd/UuSCWbdufulxgqvkbnzigvGk3WqZJaz
	/BSnmCnpjnthjG2BxgNOHQJh1HDBkang==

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

Fixes: 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_cmd_data")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tested kernel was commit 4282ca8931bb8
    with this patch, further fixes, and an out-of-tree GPU driver.

 drivers/mmc/host/mtk-sd.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index b7a45d56d897f..755dda5cbaa8e 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -1345,8 +1345,28 @@ static void msdc_recheck_sdio_irq(struct msdc_host *host)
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
+	/* sdio_reset() reads CCCR_ABORT of function 0, and writes it with RES */
+	return cmd->opcode == SD_IO_RW_DIRECT &&
+	       (cmd->arg & GENMASK(30, 9)) == SDIO_CCCR_ABORT << 9 &&
+	       (!(cmd->arg & BIT(31)) || (cmd->arg & BIT(3)));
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

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1

