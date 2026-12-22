Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933051;
	b=1w2mOYm+JvYie6/MH8Ggs9bqIualBuzvMV8Xmx4/5G/VvZpQ/k9EjxWa+IIwr5MQ3QAz
	 FgrLfRKVN1oSHOia3qcKLabqUdhqWqFIn01lKjBrq2V8NxG9e5SQi7PD2IF+5toSrCypK
	 M+wF1D7A6qfpH3jsE3G9dHtiBvnkWxy8wZebZ7XNi+h7qbB5e2sIjozqa56aMpngQY3V3
	 8mNV2sndbQDT7RQtLZ34nC43ggkdVZ80ujN/DjLXqxD4drkxsZZwVDd3zES/iCJ8TYkmG
	 9Y3z8QXTzjivKxHyP2eIIGWIdU8RH5M/24NS37HCqshfaG5HUIXln9INi1xgKVNImNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933051;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ozS2sWgzpik7eT7oG1tVAD/KrsvWCz2XqhgEKDXwPCA=;
	b=l1YpFsr2ktxJXEZwuT3NoBmWk9muDUzgnR/j1BFwgUEXAEA2Vis6vDoNJ0yVYl8yo4co
	 VR6u+sgFkf13Ai2GlCjDlDXbWbvpupqdKvX03ul1gu6uddbaFLVMVhrrr0pQqcV6du+lH
	 tvx2gopo44Pzr4g1jIMro4b6tp76O2B+NuYdfEP+XV4YdGDZT5CtDBX6N2O3TqLWx2ljw
	 WJU1GS2/2v7yNN7l4HDdN6rxP/P2KBeGJnbsWgvTUEbFTVN9NEBaxNvFvjtHehqosLI6K
	 H1ezBDKKY6yCAgoSCgyfv3d6u7JmA5khWRL9DFN75qR0RbXn637PB/k41S8nSrCv3Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+PsLJTd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A87606A31A;
	Tue, 22 Dec 2026 09:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+PsLJTd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797933051;
	b=1EGY5QCEphm0O+q3Z/aStad6xV/yzVOBz3grHwdLZDaIqvb56jG3y0J2gukHBUvT3G8j
	 6m+Y211ANTD40MkryR+jgQraW/87tcizwfZPn5bt6pWypeemIsWmMiDe/Xfq/LX9xIBLE
	 IT4OLBggZ/HAtLm73Lv4+6aa6WvwBbuXWBXeVnpYMPymdiSrosDl1RxVd7zMREcRw/2ya
	 lxJRYa0v7v8mImdZdRfu42O5+04ShLk8wPMrXH0rIeQ0H/KFGr3Ftqmxms9tWcAmKbgWP
	 Dk9cjFQBZDxHPOAAIH8k6VHec/m5cFQX384qCKEqd+LMHfNxD72RZkhdYM6aMZIYAKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797933051;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ozS2sWgzpik7eT7oG1tVAD/KrsvWCz2XqhgEKDXwPCA=;
	b=b6S7qgUpCK+SjCPNYk8ejTbLO/AhBlEZz7fM4m1Aa31oiUzTKOHFVuFxIAbr+TOMaXTE
	 ULHF/eGlqwhfjWvDBNZL20exinJOvocy8ZUJpr53F7A9eHd0n2nnOaRa4QOZ7kGGJk41k
	 r+UX70lhZy5wwWvi70TjIEW97Q2XPaLxCEe1r008OqhlBwT7st33ANNAKNipyGEgiQxb0
	 NggEu3/60xDv36g8MgBPSH3+AIW05WIYTayefGJPHUdjOPydzd2hvbRdflvHD5nw+lNZ/
	 6MGkRX1t2AWTCH6fhXjZzsR8XcSwkF+qiEcX1ok/MTwR89/ohPQKJ7NYudiXWSP8Szg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B3E31F000DB;
	Tue, 22 Dec 2026 09:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933051;
	bh=ozS2sWgzpik7eT7oG1tVAD/KrsvWCz2XqhgEKDXwPCA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L+PsLJTd+6x1EHucLkrumNvQ/vNMSZuxP6bsbjvN6K9eKqaHI1ku3GB/EdIXkMiS4
	 VxtWyWDnrCMoy051UvYAEJTmhEVDOETAjRBTAvAeslFjhCvczocURITfk2w4vZy8Kx
	 HlKxBo7HpVTWYKFx8Lbf5mw+2rANWjC6rmidY9DW1lPwRloU1yqAMgvbbdOOlrEPp7
	 Q7EjKGhIhwrehqXkdiaH8L1aVxBJzImYY+8lNSAxXNNMwS2a4f6dqw3NarFwfR/Ffz
	 uQNix6eDRIqdZg1ww+uEOOKqgkMmekiu4t3RAptUuaPPOctHllKzqeLfhqj987HFWq
	 xIa6imCZ3rpmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D8865671B;
	Tue, 22 Dec 2026 09:50:50 +0000 (UTC)
From: Rong Chen via B4 Relay <devnull+rong.chen.amlogic.com@kernel.org>
Date: Tue, 22 Dec 2026 17:50:32 +0800
Subject: [PATCH v2] mmc: meson-gx: Add reset for Response Mode Error Mask
 (RMEM)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-a4_mmc-v2-1-f0fe847ece2a@amlogic.com>
X-B4-Tracking: v=1; b=H4sIAOdHKmsC/2XMQQ7CIBCF4as0sxYDiI268h6mMTCM7SRSGjBE0
 3B3sVuX/8vLt0KmxJTh0q2QqHDmOLfQuw5wsvNIgn1r0FL3SmkprLmHgMJ7487u0KOTEtp5SfT
 g9wbdhtYT51dMn80t6rf+EUUJJY72ZNChR4t0teEZR8Y9xgBDrfUL1arg9J4AAAA=
X-Change-ID: 20261120-a4_mmc-dd4b9b36cb00
To: Ulf Hansson <ulfh@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Rong Chen <rong.chen@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797933046; l=1820;
 i=rong.chen@amlogic.com; s=20261116; h=from:subject:message-id;
 bh=7dC81XOKrXGCyv9Nh5foFQM1eruslkR0ghYs4wKXEUI=;
 b=D+R4/LCepHRi2uq0b4zRcqQ1n/XtLWFaajaqRIIIwLM5EIQyR5vFiFEkFca0IBDiQCo/NKHH5
 WIr965V1eIyBRSPwljQsp25sPM8PmOBVKHHTCvzPK3jjPGWk5Rksq4O
X-Developer-Key: i=rong.chen@amlogic.com; a=ed25519;
 pk=vFtPE1jHKfpAuk10u/dq9u25ZzVsUM3t2Sew8vz0YWc=
X-Endpoint-Received: by B4 Relay for rong.chen@amlogic.com/20261116 with
 auth_id=1539
X-Original-From: Rong Chen <rong.chen@amlogic.com>
Reply-To: rong.chen@amlogic.com
Content-Transfer-Encoding: 7bit

From: Rong Chen <rong.chen@amlogic.com>

For T7 and older SoC families, the RMEM has no effect. Starting from
the SoC family A4, RMEM acts as an interrupt mask for the device status
field received in R1/R1b responses.

By clearing RMEM to zero, we mask these status bits from triggering
unwanted hardware interrupts, leaving all device status validation
to be handled by the software stack. This prevents controller hangs
caused by spurious IRQs under specific device states, where the
unexpected interrupt would block the MMC controller from completing
data transmission on the bus.

Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Rong Chen <rong.chen@amlogic.com>
---
Changes in v2:
- Clarify that this is a real bug fix with reproduced hang issue.
- Add Cc: stable tag for backporting to stable kernels.
- Link to v1: https://lore.kernel.org/r/20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com
---
 drivers/mmc/host/meson-gx-mmc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index 49df33bbd8e5..9d9b00b199b6 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -113,6 +113,7 @@
 #define SD_EMMC_CMD_RSP1 0x60
 #define SD_EMMC_CMD_RSP2 0x64
 #define SD_EMMC_CMD_RSP3 0x68
+#define SD_EMMC_CMD_RMEM 0x150
 
 #define SD_EMMC_RXD 0x94
 #define SD_EMMC_TXD 0x94
@@ -1086,6 +1087,9 @@ static void meson_mmc_cfg_init(struct meson_host *host)
 	cfg |= CFG_ERR_ABORT;
 
 	writel(cfg, host->regs + SD_EMMC_CFG);
+
+	/* ignore status in response */
+	writel(0x0, host->regs + SD_EMMC_CMD_RMEM);
 }
 
 static int meson_mmc_card_busy(struct mmc_host *mmc)

---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261120-a4_mmc-dd4b9b36cb00

Best regards,
-- 
Rong Chen <rong.chen@amlogic.com>


