Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834666;
	b=T35uHY12f24+nKNTPevTFqffBhuJTn1EpJH3qS9Y87ysLq+8wNAvdOfY9YMqudTAi/Hq
	 wZzhmg/RzPx0BBy+/LPX+SG7oSB0dVle7poCfstrCNl694SVthr62ZUomYX8fV9p4MEsW
	 crvrcpP7+H/pOM5zpWmOVZxtZkHxKxR+3znw+eZYH0VqkkcSlhg2aD7WiqnvrXjVu9OY7
	 e52Pg7VgaGH+to78bkmiepsbGcpEfmlrMjxQJR8WNxKvXVRQsD5vYwnNvcy/dWtgomE3M
	 dEwQdYBEbZ4OaIDvlxYz5hC0ajoB/pCSDsplFJP3JRUe5Nj2A5y7NxeeS/cUV9qg1KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834666;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
	b=vBvP6pBqszuYqffNo/93w2wHfYcarNRIWDDvsnd5DNnnHRtTHF9zJ3qzfGh3Zlldh7ce
	 dZdR0qyxnLXO6xoec+s+fk4Ipo2jud025eSjfjDksKDj1KbpfwrRPa95zMItcwMKej311
	 zz+X57hVNB1r4A/26jflhj+ZVtNdYOw+j6snjlCQsGnbpZJNdagadFdcYdluZS3lnf1bi
	 RuHNDj68zYfFT0HxjQ7NMci8CwfQL5DOyzc0PALuGvGeUWKfC6FuFW+2fnlfN8lwyFnB1
	 rMjmE5krwOiELoVagSR11vgmmo9PysfLimiLbfL+hgeRWoYMDZXFEgVB7k8Q6TdVuVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YJ7jeKLI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.40
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013040.outbound.protection.outlook.com [40.107.162.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D6E606A32F;
	Wed,  9 Dec 2026 16:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YJ7jeKLI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X/la57MMx5UfDI/pkCp4em4N2QNCH9FMU0sDzbDp4dg0Ph8f22CpJjYxZJN2ftLO3i99DpH9z8wylNiGGph3E3rc3GY9r6RlFetL8tIT3Q9JWga3dOfcaXZHroPrmYBXL5b1MnUUOdc+zc0s5QP/aLGeyI03k2eXM8RKv2zXT+ZNlKeI3pbZ/j5u0eSwGImhMeZUNDXEs+sP77AsGtYm4ixoggIFp4HQrCj4oK/8JpnrgP5hX5KRECqR/JLJiDNQKBfLlvbhP1Q/oowlxM0OPgN+4uSKQSv3DPq4Et9m6AdkSWS0vkMhFXf93+6hZNLfRT3tfVqVPf2CZd4qY5CcPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
 b=Xi+Se+Kk0G4KfEWC0P3algEZJ80SHx/eEJyqttXLfToysGAHPvjAiV+9ECb3u27ZWWbLcdePupWWLJqWDhxQI41CxY2zpGbov4w79DX8MgZWVu7yHSTEqDF96ymKJa5tzB1X/I67fFXsUPzvD8T0dXhHroXkr2t0/gu4Jowb/1v1UBetUxBTYslBq4pDBiqEDtOWnL3x+DxtZ4llA2W9ItJrLW/Qcq8nkhKYv9W8vbvFatguPfTmbnDvPhVue0lTGu1uINOHmHeJ7tbzFCSb2fSMfRCYzckrmgJih9UHMeAFhUhh2/inXvwIEtxFOGEwMtq7As2AA/7frbieuME6uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
 b=YJ7jeKLImatBZOG2bUkzrwiFzEhMpDUV2rIj7UoaV9R7cgarR5WKMEPRXfZpQuz7IQmn6vIzZdVWNToWzzpeHtbBuZmn0MWsSg/4Ufay3/W0Zr4ZTVZESvqTsXSnz7H72cKFBFbMGtsii2uvzhXScS5krs5Qqer4yMNMGMSHc9CKQs3WabmgyzZC9RtnDUqHjpv1DwCm8TUoCua3r07nTQ2yLGA8RUNpKqSlgqDy43Sd7hGBaqNFW+VIQ1DVTJf2uplY9DNuDBLkVzCP8SPHWgnt/QQoYltN+3YzYa91473Yn+2D5NpoTdg4EU1ODIQ0ArVxQRDAwembNdTLam/QKQ==
Received: from AS9PR0301CA0032.eurprd03.prod.outlook.com
 (2603:10a6:20b:469::30) by AS2PR10MB6565.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:55c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:44:18 +0000
Received: from DB1PEPF000509F5.eurprd02.prod.outlook.com
 (2603:10a6:20b:469:cafe::5b) by AS9PR0301CA0032.outlook.office365.com
 (2603:10a6:20b:469::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:44:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F5.mail.protection.outlook.com (10.167.242.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:44:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:45:39 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:44:15 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Wed, 9 Dec 2026 17:36:32 +0100
Subject: [PATCH v2 6/6] mmc: mmci: stm32: handle address remapping on
 STM32MP21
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
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-6-590a8679074c@foss.st.com>
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-a1972
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F5:EE_|AS2PR10MB6565:EE_
X-MS-Office365-Filtering-Correlation-Id: 16a32409-6803-4f43-b778-08df5613aac0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|7416014|36860700016|23010399003|56012099006|11063799006|18002099003|6133799003|22082099003|10067099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	OZZWL42aIfwPEG6jbwW8x9ayerBjG2U6bI6loEsm8rba6NQJe15GBbzanNOXtLL/iDn90DYGPuaZN510/rhwmow1hEsh8DMxKfoCLuSYKF4V81GxGP7nD5NTGLyJf2oVK+r2saDqCXcEHJvW8KCeJt5prT7wmCE9DpgbjcV0Tn3w2InY27IE5YJ3OXErrtCRc0x9FWYf/N96AYOwObrlgNqpJYibQMbHOEjNc/yzwBQ2INlTTOy7G4PqO8/GY1arIHSYOQ6iQp3iZbd1rnB8OuGg/VpaWbWZ/vKNx9GJqcCRl/0FS39y0TfUrwSKtKArFhmV/AvCDE4dccbD1/OiVEAtWVjv8sVaKc/i5r0YpOOnFYLnErjRPWiaA1tORNCDIkn6Nci6Qo7hcmoTrMq9MEvMu2NnwQCcMTC+9qmoWrm4dqjTC5EbPDTXDHWM9hz1ftyMWeMVKZeRiwcfdEJaCNTHti3ybITXICvj09EWgOegGeoHNlI3455eyy6mGp9YBY28hvCyaN6XGVpVhMXpAZC+want4tn1HIKnz4f0+sRw3MC96zeexFet3AVA/4jNe3Bf65hfXfotqZFxazJzInxyaqHyWcuWK7Lfe06KF5R8Bmux55Ka6WwMldE/r9FWlAloeDk+fefBAQFLNR6KgyORR7uu7Dl6OETcupiFmkEcG590FS55Zq+rmUW/+0/j8nDHEPdH59NWf0dLtzD/Sg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(7416014)(36860700016)(23010399003)(56012099006)(11063799006)(18002099003)(6133799003)(22082099003)(10067099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LjkTchtVJLhS9p/NVOwIn9ilu3QrA9Zh4ywWT1UXyfVc/qFaKg3Ow4kNpd5oDadz2Oy73CK9wP5PotKh3+BIR6G1vO/ankstNOwFeMU616ybl50nXRzmyEHgCb7wzBdzXqSpEmdOMMg6ZfASKuJrCuNtOSz4zKEpZU7ao06WbfCeyJ6Iube/8fnAlC9LQfnVBdRnwzYDdOc+QFLBh75VGvFB2oNnUWsaJnMIpuDdZsSAwG58TKjUWC1numtIwTBjyA+yn2+sCH02JAfOs/ASqSHZiTB6uFhRbSlY4CJnn9EFmiefXQyCFxU+CupLzTc7GB/7euCrdIML8d+K0HMWvXstVTXAFfvfQhIvUQ8ovQUaR1V/AuhbxPFJvvM7w+WdAgWoZbYOLBhC4DUUelx4qNSU3xLqXRelmaYJ++s4JrapBMwtZbnc1IHMMd7jAIBU
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:44:17.7805
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16a32409-6803-4f43-b778-08df5613aac0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB6565

On STM32MP21, the DDR is mapped at 0x80000000 from the CPU point of view,
while the SDMMC can only issue 32-bit addresses. Only the first 2 GB of
the DDR can therefore be reached. The SYSCFG area dedicated to each SDMMC
instance provides an address remapping register (ARCR), which shifts the
view of the SDMMC so that the whole 4 GB of the DDR becomes reachable.
On st,stm32mp21-sdmmc2, the dma-ranges are used to find where the
beginning of the DDR is seen by the SDMMC. When the DMA address 0 is
translated to the beginning of the DDR, the remapping is enabled, the
IDMA then being programmed with the translated addresses. Otherwise,
when the DDR is seen at its CPU address, whether or not the DMA address
0 is covered by the dma-ranges, the remapping is disabled, in case a
previous kernel left it enabled, and only the first 2 GB of the DDR can
be reached. Any other translation can't be handled and fails the probe.

ARCR is accessed through the second "reg" range, already mapped for the
delay block registers. As the IDMA would otherwise access wrong memory
locations, whether the remapping has to be enabled or, if left enabled,
disabled, the probe fails on STM32MP21 when that range is missing, can't
be mapped or is too small to cover ARCR. The delay block remains
optional on the other SoCs.

ARCR is cleared on a system reset and when the SDMMC IP is reset. The
latter happens when powering off the SDMMC, from
mmci_sdmmc_set_pwrreg(), and from the error recovery path of
mmci_irq_thread(), which only restores MMCICLOCK, MMCIPOWER and
MMCIMASK0. The remapping is therefore enabled, if not already, when
starting each transfer rather than once at probe time. It is then left
enabled: as ARCR is cleared by the system reset, the ROM code and the
bootloaders find the remapping disabled. A kexec skips the system
reset, so the next kernel may inherit the remapping: it is then cleared
at probe time when not needed, as described above.

As ARCR and the IDMA registers belong to two different peripherals, the
relaxed accessors do not order the accesses to one against the other, hence
the read-back after the ARCR programming.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c | 95 +++++++++++++++++++++++++++++++++++--
 1 file changed, 92 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index 322bfe0a0945..b1a7ef407745 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -47,6 +47,11 @@
 
 #define DLYBSD_TIMEOUT_1S_IN_US	1000000
 
+#define SYSCFG_ARCR		0xc
+#define SYSCFG_ARCR_EN		BIT(0)
+
+#define STM32MP21_DDR_BASE	0x80000000
+
 struct sdmmc_lli_desc {
 	u32 idmalar;
 	u32 idmabase;
@@ -80,6 +85,7 @@ struct sdmmc_dlyb {
 };
 
 struct sdmmc_priv {
+	void __iomem *arcr_reg;
 	struct sdmmc_dlyb dlyb;
 };
 
@@ -197,6 +203,24 @@ static void sdmmc_idma_unprep_data(struct mmci_host *host,
 	}
 }
 
+static void sdmmc_idma_arcr_enable(struct mmci_host *host)
+{
+	struct sdmmc_priv *priv = host->variant_priv;
+	u32 arcr;
+
+	if (!priv || !priv->arcr_reg)
+		return;
+
+	arcr = readl_relaxed(priv->arcr_reg);
+	if (arcr & SYSCFG_ARCR_EN)
+		return;
+
+	writel_relaxed(arcr | SYSCFG_ARCR_EN, priv->arcr_reg);
+
+	/* Flush the ARCR write and order it against the IDMA programming */
+	readl(priv->arcr_reg);
+}
+
 static int sdmmc_idma_setup(struct mmci_host *host)
 {
 	struct sdmmc_idma *idma;
@@ -239,6 +263,7 @@ static int sdmmc_idma_start(struct mmci_host *host, unsigned int *datactrl)
 	int i;
 
 	host->dma_in_progress = true;
+	sdmmc_idma_arcr_enable(host);
 
 	if (!host->variant->dma_lli || data->sg_len == 1 ||
 	    idma->use_bounce_buffer) {
@@ -745,21 +770,82 @@ static struct sdmmc_tuning_ops dlyb_tuning_mp25_ops = {
 	.set_cfg = sdmmc_dlyb_mp25_set_cfg,
 };
 
+/* CPU address of a 32-bit DMA address, as translated by the dma-ranges */
+static u64 sdmmc_dma_to_cpu(struct device_node *np, u32 dma)
+{
+	__be32 addr[4] = { };
+	int na = of_n_addr_cells(np);
+
+	if (na < 1 || na > (int)ARRAY_SIZE(addr))
+		return OF_BAD_ADDR;
+
+	addr[na - 1] = cpu_to_be32(dma);
+
+	return of_translate_dma_address(np, addr);
+}
+
 int sdmmc_variant_init(struct mmci_host *host)
 {
 	struct device_node *np = host->mmc->parent->of_node;
+	struct device *dev = mmc_dev(host->mmc);
 	struct sdmmc_priv *priv;
 	struct sdmmc_dlyb *dlyb;
+	resource_size_t size;
 	void __iomem *base;
+	bool is_mp21, need_arcr = false;
 
 	host->ops = &sdmmc_variant_ops;
 	host->pwr_reg = readl_relaxed(host->base + MMCIPOWER);
 
-	base = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
-	if (IS_ERR(base))
+	is_mp21 = of_device_is_compatible(np, "st,stm32mp21-sdmmc2");
+	if (is_mp21) {
+		u64 cpu_0 = sdmmc_dma_to_cpu(np, 0);
+		u64 cpu_ddr = sdmmc_dma_to_cpu(np, STM32MP21_DDR_BASE);
+
+		/*
+		 * ARCR is only needed when the beginning of the DDR is seen
+		 * at the DMA address 0. Otherwise, the DDR must be seen at
+		 * its CPU address, any other translation can't be handled
+		 * by the IDMA.
+		 */
+		if (cpu_0 == STM32MP21_DDR_BASE)
+			need_arcr = true;
+		else if (cpu_ddr != STM32MP21_DDR_BASE)
+			return dev_err_probe(dev, -EINVAL,
+					     "unsupported dma-ranges (DMA 0 -> %#llx, DMA %#x -> %#llx)\n",
+					     cpu_0, STM32MP21_DDR_BASE, cpu_ddr);
+	}
+
+	/*
+	 * The delay block is optional, but ARCR must be accessible on
+	 * STM32MP21, either to enable the remapping or to disable it.
+	 */
+	if (is_mp21 && !of_get_address(np, 1, NULL, NULL))
+		return dev_err_probe(dev, -EINVAL,
+				     "missing SYSCFG area for ARCR\n");
+
+	base = devm_of_iomap(dev, np, 1, &size);
+	if (IS_ERR(base)) {
+		if (is_mp21)
+			return dev_err_probe(dev, PTR_ERR(base),
+					     "can't map SYSCFG area for ARCR\n");
+
 		return 0;
+	}
+
+	if (is_mp21 && size < SYSCFG_ARCR + sizeof(u32))
+		return dev_err_probe(dev, -EINVAL,
+				     "SYSCFG area too small for ARCR\n");
 
-	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
+	/* The remapping may have been left enabled by a previous kernel */
+	if (is_mp21 && !need_arcr) {
+		u32 arcr = readl_relaxed(base + SYSCFG_ARCR);
+
+		writel_relaxed(arcr & ~SYSCFG_ARCR_EN, base + SYSCFG_ARCR);
+		readl(base + SYSCFG_ARCR);
+	}
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
 	if (!priv)
 		return -ENOMEM;
 
@@ -773,6 +859,9 @@ int sdmmc_variant_init(struct mmci_host *host)
 		dlyb->min_freq = 50000000;
 	}
 
+	if (need_arcr)
+		priv->arcr_reg = base + SYSCFG_ARCR;
+
 	host->variant_priv = priv;
 	host->mmc_ops->execute_tuning = sdmmc_execute_tuning;
 

-- 
2.43.0

