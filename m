Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.77.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927677;
	b=oKVoTt60xaDbnK1lhI79cLK8rK8UaeqBlApVlJ82/zb3DvJGyMFqk2GMYCXkK+dOMyKS
	 5O667SH2EnMZA8tCP3Cio+45oLw5c1zixPia6SkiRRIjZpGXjFKqkgJtvj2egY+WzmUd1
	 n9lh+IH4f0reXut3d/h5EVtFr4r3ISFfqC4zJFjpqBeKKMWVUsEJF3QT9xg3ayLHy7V/j
	 EGBYdDwIvewX+UN35ZtkMQ3Ald6rLNPTkB3eDFFVu3BXB9HmzPs4IG8Kdn3hWSg01Iu58
	 iFmeZFAvDC4vPLWAsyeiHybeDxryX2DtzYGyxERfC3zUqb31ghtq5zvXQFap9IOiZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927677;
	h=DMARC-Filter:From:DKIM-Signature:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=u8r2j5dUnRRV1DHlboUPmSPRioK6fuwl/uotc7xvtNI=;
	b=KditRg8pqu6kiz/qyPUi0u9TEO3kKwMGrWj048hpA4m/agh7PP4RX0GV68dWCu5/w9Zl
	 xPVUq2aFdNWISWcOXFBCHuzSPd4L4y4exPnaAWUNamSIZwpPt3ZJeDFJcBdu0WuEzHw/P
	 QKn5DTliUZppekkhhWxp3bMMIVSG4S2JlguufMgFVbQ0Zdv5iLQDt/wFjxNCfA4kvAjq+
	 lugJ7a3tM+1SkLnLBHXZVCfQ8bKnqCs0YQWpq/V60xO2grXnYbl81e//WRMWn7vsxxrdV
	 pl0AgB0MnRx3yBn0GTpMIJr2M8HBbIDEix13mfmJXNcQ1XQiJ90enM5Nc0TifOtdxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fris.de;
	spf=pass smtp.mailfrom=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=RK+UfFV1;
	arc=none smtp.remote-ip=116.203.77.234
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0B9606A31A;
	Tue, 22 Dec 2026 08:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=RK+UfFV1
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1797927667;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=u8r2j5dUnRRV1DHlboUPmSPRioK6fuwl/uotc7xvtNI=;
	b=RK+UfFV1L8BF74LU6n7J0Y2xkyv173xrmgDwya2q39oSletUUFJEOrPaHFA4v9640fnJBC
	QSoI8PRTZ4kUA54mpVq4XMzwwFHchhAdjyUXtmXCr4IkAJ6mIZvJrQHEE0XfvjdjyQjDib
	ewb9/ts1oJJyU6UnVuIJww7iVafJwjlA6AOWCJUgMc8LdxoCibybVN3VjdElb4BpkM0lgT
	Jz8s+VGE6NJAUxJz6yZ+vG9in9yECHJOkHIIFS95yynuGY262z9fdJgNoLhnNRXRQMbEZy
	q8rz78ccvOHpMtscBjpPGAcNGu55tK8d06qFwYXvbak9eTr8OA+BHC14P/RulQ==
Date: Tue, 22 Dec 2026 09:20:41 +0100
Subject: [PATCH] mmc: sdhci-esdhc-imx: Clear eMMC boot mode on uSDHC init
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-feature-esdhc-imx-clear-mmc-boot-v1-1-518f4fde4c45@kontron.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ6CMBBG4auQWTsJtAqJVzEuSvkLQyw1bSEkh
 Ltbdflt3jsoIQoS3auDIjZJEpaC5lKRncwygmUoJlWrtlFKsYPJawQjDZNl8TvbF0xk7y33IWT
 uOq1bZ/QV9Y1K5h3hZP8tHs+/09rPsPnbpfP8AMyhzAaEAAAA
X-Change-ID: 20261222-feature-esdhc-imx-clear-mmc-boot-77336fa34e05
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Haibo Chen <haibo.chen@nxp.com>, Ulf Hansson <ulfh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Chris Ball <cjb@laptop.org>, 
 Shawn Guo <shawn.guo@linaro.org>
Cc: linux-mmc@vger.kernel.org, imx@lists.linux.dev, s32@nxp.com, 
 linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.com>, stable@vger.kernel.org
X-Developer-Signature: v=1; a=openpgp-sha256; l=2803;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=f+xQa1OnZDDY5IQs6s+P7bd5Yj9NgvvJF3cHTMjZFkU=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVvL6OWVtNWOW07/1z9e+9w5buPvt/M5j9R8nXvdVqtNe
 MuLLV91O0pZGMS4GGTFFFmk+C1e25rF+sgfq46CmcPKBDKEgYtTACaycyrDP4UTt24yKZwUV//D
 eXTGC6Eb/+0+cspUsL5XME2cVxZ7ZQXDX5G4rb6eZ9W73n2S5Qxy+nvdS8xxpW1l+PRV5Teer16
 zmB0A
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216

From: Frieder Schrempf <frieder.schrempf@kontron.com>

When the i.MX boot ROM tries an eMMC fast boot on a uSDHC and then falls
back to another boot device, it leaves the eMMC boot mode enabled in the
MMC_BOOT register. In boot mode the controller does not complete any
command, so every command ends with "Timeout waiting for hardware cmd
interrupt" and the eMMC is never detected. The software reset does not
clear MMC_BOOT.

This happens for example on i.MX8MM boards with these boot fuses:

  BT_FUSE_SEL        = 1    boot configuration from fuses
  BOOT_CFG[14:12]    = 010  boot from MMC/eMMC
  BOOT_CFG[11:10]    = 00   USDHC1
  BOOT_CFG[7]        = 1    fast boot

If the eMMC contains no valid boot image, the primary boot fails and the
ROM falls back to the SD/MMC manufacture mode, which boots from the SD
card on USDHC2. USDHC1 stays in boot mode, and unless the bootloader
initializes the eMMC controller, Linux cannot use the eMMC. U-Boot
clears MMC_BOOT in its uSDHC init since U-Boot commit f53225cce406
("mmc: fsl: reset to normal boot mode when eMMC fast boot").

Clear MMC_BOOT in sdhci_esdhc_imx_hwinit() together with the other
register settings the ROM code leaves behind.

Fixes: 95a2482a9baa ("mmc: sdhci-esdhc-imx: add basic imx6q usdhc support")
Cc: stable@vger.kernel.org
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 drivers/mmc/host/sdhci-esdhc-imx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mmc/host/sdhci-esdhc-imx.c b/drivers/mmc/host/sdhci-esdhc-imx.c
index e972de42b4447..83f2e0b702b8a 100644
--- a/drivers/mmc/host/sdhci-esdhc-imx.c
+++ b/drivers/mmc/host/sdhci-esdhc-imx.c
@@ -51,6 +51,7 @@
 #define ESDHC_DEBUG_SEL_ADMA_STATE		5
 #define ESDHC_DEBUG_SEL_FIFO_STATE		6
 #define ESDHC_DEBUG_SEL_ASYNC_FIFO_STATE	7
+#define ESDHC_MMC_BOOT			0xc4
 #define ESDHC_WTMK_LVL			0x44
 #define  ESDHC_WTMK_DEFAULT_VAL		0x10401040
 #define  ESDHC_WTMK_LVL_RD_WML_MASK	0x000000FF
@@ -1612,6 +1613,15 @@ static void sdhci_esdhc_imx_hwinit(struct sdhci_host *host)
 		/* disable DLL_CTRL delay line settings */
 		writel(0x0, host->ioaddr + ESDHC_DLL_CTRL);
 
+		/*
+		 * ROM code leaves the eMMC boot mode enabled after an eMMC
+		 * fast boot attempt, e.g. when it falls back to another boot
+		 * device. In boot mode the controller does not complete any
+		 * command. The software reset does not clear this register,
+		 * so clear it here.
+		 */
+		writel(0x0, host->ioaddr + ESDHC_MMC_BOOT);
+
 		/*
 		 * For the case of command with busy, if set the bit
 		 * ESDHC_VEND_SPEC2_EN_BUSY_IRQ, USDHC will generate a

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261222-feature-esdhc-imx-clear-mmc-boot-77336fa34e05

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>

