Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028792;
	b=c92gmrvH3o4E8gLDGhC3W/11fcMP6RyKQBmSoEP/0K00WiAlSS7Px98YvSDGH2PXnhYg
	 1MCbrlGZKkSynW63M5Lh58aBuKXbQpcNLZjiWNIQd+k9tllUgLqd8jPtyzUKmgzAKsvLq
	 TFQ0UGwrFs+L3Gg956bDihpTuNdTD9XmkP1BkgdxMjp0kB92n+9lKuMF1U8808SvqD1dZ
	 B/t+p+jIk5M02B/CWNTUY/3WagNh8rVGKrykA5k8ldZn1y8CjrZ+9KbCVYGxQXzEgXDpJ
	 8Vb0HbX3+UnpKxQxe11St+RyCttrunPAC8LsQI7orlvch5yFU7A2c+uTrn9tsZfm2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yn4tjwz8mQN8f8iVMUXl3/YnHOEjMkIk0BHuPr6E0ck=;
	b=tk48SN9P3YL/gEWzx5VQcy/gHsCqVV8BgEQjhqUVVDyk4hUdVgilrvOMOuhBn0+0svgi
	 DXNuZWpurnNfOiJLqZ14t9IG1JDF4ZNoIzJ07terG/WVZ4zK0Tgfs1TzaSTLl+5kP3g7U
	 K1GDD1E2bn30fGPuAJ6s3KAfgRCKIMGnKpaBBN1rxRL94nvd8GDQeEEAPUbcAhqJr+5CL
	 /rtdAjVXkjpur+XkJHoBXBVCGttDB/HZRdD+YvFEpPGpuLktdcmALPIRatSokcUa2czaU
	 ZQq3ePd8KLO5jW5kWz7c5et7r3dAbtDEJCGnsgKtZqfjREBQelySqfMv37enpeGCWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKgHfe91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC11C606A31A;
	Wed, 23 Dec 2026 12:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKgHfe91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8201F000D9;
	Wed, 23 Dec 2026 12:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028792;
	bh=yn4tjwz8mQN8f8iVMUXl3/YnHOEjMkIk0BHuPr6E0ck=;
	h=From:To:Cc:Subject:Date;
	b=oKgHfe91sRss3XK+52m+WPMwSCUHzfMKB0RaI0eZdsHUB5LnTe+32c4Tu1lDvLkwN
	 lrasyRIEJcE/TsKP7+8U2TvgHTd3Oh57ossaNxpCeRa6BYCCZSLQ7J7lANoaIM0cG4
	 byM2cH8P/AldulSIuk+Q0jOYLuKsVhCdyuMVWVj4yj0wf9C946I7WD7HtCPPCd+emU
	 wl3Eolg1HK/M0Ik7b8j1ccxyyT/w9r/yOGq3w7ClbotvpYq2lPsxVPIECUpFCxzjka
	 kgCO8aEXyAprb2l3VrcLppmCwqVxzrZmZvCjja1Z3k6gzE0wueS5ZwzPkrOf1ijtEs
	 AOlDZHsJrLK/g==
From: Imre Kaloz <kaloz@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>,
	Robert Richter <rric@kernel.org>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mmc: cavium: Do not enable eMMC DDR mode on OCTEON
Date: Wed, 23 Dec 2026 13:26:27 +0100
Message-ID: <20261223122627.22960-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

eMMC DMA reads in DDR52 return corrupt data on a CN7020 and report no
error; SDR at 52 MHz reads correctly. Cavium's 3.10-based SDK kernels
halve the bus clock for DDR on every OCTEON, so DDR there is no
faster than SDR at the full clock. On OCTEON, set MMC_CAP_3_3V_DDR only
from the DT (mmc-ddr-3_3v).

Tested on a Cisco vEdge 100 (CN7020).

Fixes: 4ce944074e5e ("mmc: cavium: Support DDR mode for eMMC devices")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/mmc/host/cavium.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/cavium.c b/drivers/mmc/host/cavium.c
index 37a88f2a0c86..e5490da2db10 100644
--- a/drivers/mmc/host/cavium.c
+++ b/drivers/mmc/host/cavium.c
@@ -1034,7 +1034,14 @@ int cvm_mmc_of_slot_probe(struct device *dev, struct cvm_mmc_host *host)
 	 * Disable bounce buffers for max_segs = 1
 	 */
 	mmc->caps |= MMC_CAP_MMC_HIGHSPEED | MMC_CAP_SD_HIGHSPEED |
-		     MMC_CAP_CMD23 | MMC_CAP_POWER_OFF_CARD | MMC_CAP_3_3V_DDR;
+		     MMC_CAP_CMD23 | MMC_CAP_POWER_OFF_CARD;
+
+	/*
+	 * DDR52 returns corrupt data on CN7020. Leave DDR off on OCTEON
+	 * unless the DT sets mmc-ddr-3_3v.
+	 */
+	if (!IS_ENABLED(CONFIG_CAVIUM_OCTEON_SOC))
+		mmc->caps |= MMC_CAP_3_3V_DDR;
 
 	if (host->use_sg)
 		mmc->max_segs = 16;

base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
-- 
2.47.3

