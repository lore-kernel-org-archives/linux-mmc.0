Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403170;
	b=Ur+K7/K/ak6BBiJer26o0HRirCzcQiTf6WOjyybCrrCS+w3QHx7JFfFcGEYdjjFemtzY
	 Zkb135YKTiP22+DDIcXJ1bpU3ATLu58EieZVb1xZFOIkU5xiFXBvJgLU460WEq8Iwjzrq
	 tx4RCTRPsMkRMgBL7QqauJShJnVpUsOKy+v3Pjf3c0N00du2JogPTJUq85GQASx1lLlxZ
	 251zpdGHP1pg1iHeG5hB/vrm0mIA6BSsbyMukIQ9EUyWx6FU0SgqSd8ybyLG6m37QcxTN
	 aNqBXWlafrt9FCpKvx2oha4IceuDKG01gB0MtohNn8rUb/FNHmQBWtq+VipJM5JI/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403170;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ekL2yPVak9C4uQtL/Po4fkEg6Zm/FjYQa4VEoplZ9tY=;
	b=Ww4sBRJ6rOXiwhIzRdAG14gB7ZPEk4x1QwT8sw2S5I3H2EAAXqGcGOogcm1coJlu3w8G
	 VTSpzzf78U8oCRcrVsZqX7uCr2/WZ4AejbstRGym2zFOX7ycke/cuwCr1j4ITV4HqsdOQ
	 w0Ioz+L5pPJr85tWipoZY7ngikjWwFZPCToENmxRkIP8tbQKpb8vIKwDKgnspMjWtVbwv
	 4Euohz72WLJJ0jPumBrY5T0TigJGlkISt3uLmwk9zor09BPrgwi/1gz4LzoiqF5AKeK2U
	 lunQYdMV6WN0GKKbIL55UTe5RHLTVhdfg+DTEWCJrGNp4nWisBistpvpvV1ywuADYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b="K/ROceAg";
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D32C606A31F;
	Wed, 16 Dec 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D32C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=K/ROceAg
Received: from francesco-nb.. (93-40-95-40.ip38.fastwebnet.it [93.40.95.40])
	by mail11.truemail.it (Postfix) with ESMTPA id 421FD2030C;
	Wed, 16 Dec 2026 07:39:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797403160;
	bh=ekL2yPVak9C4uQtL/Po4fkEg6Zm/FjYQa4VEoplZ9tY=; h=From:To:Subject;
	b=K/ROceAgTc18mIMCaAdtNGvYNTkYS9T0XWXaTqWHU2ZnDln3mqwcAfTNgeaE3ERYN
	 nLwqQGEN8fSPyD8/escECGo8/OVjq1Yg8ZejQGpA0nVF34SxCcWw4R8zlysaaF3Gly
	 +LPZDG7cGsxgFZ1JFuCEobiuprQEasZ3KkMR5+Fxb2BLGDGkuVf1bG29kXqFI89Fcp
	 irZRnoGlLpVRCR0IVDxiEuY75a7gHU1LNYQ6FtG9DHAzAPcuKbgPfjf9A2uqorWnDR
	 YaWhyFcjBzOzCqkKAwNyvH1HyGLY0ItMqtp6WjHhSTRc8S+rBRzOTyZq95GXHnyRP0
	 t/2gmX0COVJFA==
From: Francesco Dolcini <francesco@dolcini.it>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-mmc@vger.kernel.org,
	Adrian Hunter <adrian.hunter@intel.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Luke Wang <ziniu.wang_1@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] mmc: core: Lower the HS400 bus width message to info level
Date: Wed, 16 Dec 2026 07:39:07 +0100
Message-ID: <20261216063909.19132-1-francesco@dolcini.it>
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Since commit 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400
bus width validation"), every 4-bit sdhci-esdhc-imx host on an
HS400-capable SoC that does not set no-mmc, SD card slots included, logs
at probe:

  sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus

The setup and the configuration are correct, and there is nothing a
user should or can do about it. Report it at info level.

Link: https://lore.kernel.org/all/CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com/
Fixes: 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
v2: lower the core message level instead of reverting 5cfc804ba9d3
v1: https://lore.kernel.org/all/20261208142201.19467-1-francesco@dolcini.it/
---
 drivers/mmc/core/host.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/core/host.c b/drivers/mmc/core/host.c
index 177eed813af3..ef005f4a3557 100644
--- a/drivers/mmc/core/host.c
+++ b/drivers/mmc/core/host.c
@@ -631,7 +631,7 @@ static int mmc_validate_host_caps(struct mmc_host *host)
 	/* HS400 and HS400ES modes require 8-bit bus */
 	if (caps2 & (MMC_CAP2_HS400_ES | MMC_CAP2_HS400) &&
 	    !(caps & MMC_CAP_8_BIT_DATA) && !(caps2 & MMC_CAP2_NO_MMC)) {
-		dev_warn(dev, "drop HS400 support since no 8-bit bus\n");
+		dev_info(dev, "drop HS400 support since no 8-bit bus\n");
 		caps2 &= ~(MMC_CAP2_HS400_ES | MMC_CAP2_HS400);
 	}
 
-- 
2.47.3

