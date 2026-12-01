Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113325;
	b=4xIRH04CAIYDZ3+CcIm3sqnPptkkWq4o0D2Lr6xjUI32dluv7liNHhS9ia70KUEyoy6N
	 lNs0ABqaQcsh2/2lv1N5GuZstIBPfPQfYoZ5wvMbJSGy6zCY2ExX1TMxv1xSDmioFTx2l
	 qTuk8Gvq6YI8hzFsHZdXDoj4njkoq49gapwzOtdHa69awHQVDx8Wt70b4SoGMFYYjty/W
	 5ut18EZ4Ta5VlSAqOvLyYtwg0rrczE9WRU9/uPuq4sefmqvk0buz+OKttxo7M0r1WnruQ
	 8Zty/EOPmBpS7lZ3MgTI8KjrNkTZM70rkAHZCULn+6bSRTus0D91JGUty1u9Ko96vmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113325;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8mNQk+QGecAj7BXdvihEyfXoFxmQzu+a29FVZ8oMDx0=;
	b=ks/pofZwK63sKexfwGaUCMKN0AfPhZYhvZiLwT0UKaJ6f8tJAEyDZJRWg5rEfmf8WFrE
	 YYEA/saY4ihAA8ypRhUeDm+vT88MlziMVHk8iO2jCtuz1Xp7cej1+LXNdn4X1766exA+n
	 WrQRiCcToDCJ6/A11gRZdui9gvi9A54NrcMwYbhMAiIkbdMeowDN/RoPbTvcZc0YxweKK
	 /UBMzUnZYPzYTv+Z8nIN9H3CSlqW+gMjrCZv/nZC6OdTLa/6uUJlYktZY/+oNTR6FPy66
	 fgEP6v2FDa2hHwZPttTzwb4ufD9M7Y/ZQ47+LwHc/2ieGAvfNSEsxGlkC/Q67sDOMgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOzcEk5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C1C606A320;
	Tue,  1 Dec 2026 08:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOzcEk5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466641F00898;
	Tue,  1 Dec 2026 08:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113324;
	bh=8mNQk+QGecAj7BXdvihEyfXoFxmQzu+a29FVZ8oMDx0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gOzcEk5W3hGT5MQNpBw/BR2mKYKmAtAwwzeeA7laKAPjfBsEXKe3CM2dviDwxDc0U
	 8q/uG2o8kAkO4/D3bhGa7UCtGHtlBm2HEZPJjz9/GYTjBN3J968c0xvv4lUCt/yf1/
	 /Sr3WoX4rm27CBFAlFQSF9K+VID/B0MIVtsQgmg0BmrLXSeLMoPjEf+fYJo8gJQa1z
	 gnu3w8WT5p8MzJCGbAquQjNKS1HZBuG7V4mF493td8S4RNLezGPdLUjcEwYD2GOa7g
	 WTYteIsAbjn4PHbtubQjXTWRL4+ewmVEGU2fDbPkGuq6XUgVHcl/zakKyEWd0sPQdM
	 ShUIAGRALKzwA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:57 +0000
Subject: [PATCH v2 5/8] mmc: sdhci-of-k1: Configure PHY mode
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
Message-Id: <20261201-07-k3-sdhci-fix-v2-5-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Long Wan <long.wan@linux.spacemit.com>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, Vincent Legoll <legoll@online.fr>, 
 linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2246; i=dlan@kernel.org;
 h=from:subject:message-id; bh=ZkYsQfWPOIImyDSKDMOSkBKvBT8nGeck/0pqcJ/ObpU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOBzVNbGrEKvsNV26OV6wGw2LNGS3+7vU/gI
 ceIC1pKvRyJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DgRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0/bBAAh0kFPlSpMQMF2Xh+eLr4NBmJPwn8/1Pfs1x5CDrxfFgofaslRRZea
 2TWJfj8CLTJqKcLLTyPUQsBIjjrPTXVoo4eEQ6E1OCaQTJ3w+jOgrI4noiUU89uk64LDFQCOs5g
 14tose+WdZljY507BQ8jXSh2zVXNosQxSVFdipYvN+JWyJtsv21m5ytSMLI9mr+0oIQlig3JDg6
 b/a3AOtvtoEWM4rINtrbuPlxm6nKDbMLT58luhYE4SeXueyXlsO2v3yz9XV8iDNXXOZk+3CfB33
 g+8LJBpt8KfhiJbN/SK1hOxWJdqhIaXZGhEQmDS3Hv06sz9jVUqy1FOGwau11iQvti2hIPUw4Od
 g4y1Di1wpMsfae1nfbvL7vKSDWwBVYYV8cmDN+wCG3aU1YSczjN1mhyG78z5j/F5MuJcM04uySG
 KcE5O4CdvKhzKucN7dQTci2PIy1zYKgt337bT9KIsXlpceINlW3sPHJhlrkj2HKP91s+nPzSqjX
 YyErQkdjyM51b/BRIu/sNWcb/oiyltf4b2QZtNRf4NM+HGQ/7LconuimkyAuu4X06JQjc3FoKMv
 EccbJTNtGnRp0B707eKZ5zPZnBjEK4DJWZOM3WeOpBM2tvtmsymOI7z4txxBnkDhzIOej5XB31N
 RHCON5JRl2JYqKa/0OBbCIcv/f7zIY=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

From: Long Wan <long.wan@linux.spacemit.com>

Apply PHY configuration only for eMMC hosts which enable PHY function mode,
and configure drive strength and bias. While for SD/SDIO hosts mode, bypass
the PHY mode and select TX internal clock instead.

Fixes: f87b273e4b6d ("mmc: sdhci-of-k1: enable essential clock infrastructure for SD operation")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index ce0c58e0b3c2..6e8d7cc381e4 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -170,21 +170,25 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
 	if (mask != SDHCI_RESET_ALL)
 		return;
 
-	spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
-			       SPACEMIT_SDHC_PHY_CTRL_REG);
+	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
+		/* SD/SDIO: bypass PHY, use TX internal clock */
+		spacemit_sdhci_setbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
+
+		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
+				       SPACEMIT_SDHC_OP_EXT_REG);
+	} else {
+		/* eMMC: use PHY function mode */
+		spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
+				       SPACEMIT_SDHC_PHY_CTRL_REG);
 
-	spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
-				  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
-				  SPACEMIT_SDHC_PHY_PADCFG_REG);
+		spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
+					  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
+					  SPACEMIT_SDHC_PHY_PADCFG_REG);
 
-	if (!(host->mmc->caps2 & MMC_CAP2_NO_MMC))
 		spacemit_sdhci_setbits(host, SDHC_MMC_CARD_MODE, SPACEMIT_SDHC_MMC_CTRL_REG);
+	}
 
 	spacemit_sdhci_setbits(host, SDHC_GEN_PAD_CLK_ON, SPACEMIT_SDHC_LEGACY_CTRL_REG);
-
-	if (host->mmc->caps2 & MMC_CAP2_NO_MMC)
-		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
-				       SPACEMIT_SDHC_OP_EXT_REG);
 }
 
 static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned int timing)

-- 
2.56.0

