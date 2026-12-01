Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142091;
	b=NKf4wmdWcl/4j4doaAcK1K2/KZBQZbzuPIi8jDJD4a/LWZEPT412kZM//A895RihG5WW
	 sDLo27sF7XjpAIkVA5k1saj5YggqrHnpyBxJ7lzTTkP/VvF+gHTsSTQagVq/txJbOPyFx
	 lWDxuMk2rFg7sQ7/rUoJI6+f7zjN58DhdaQOF6mq94I84PwydSpEI2eJb31Y3W0bQNGbW
	 puv2VvPMLK0NaU0AeJ14iLMTsN9b2qMclEFkJWYfg+C/XPIq1Xq25rcSpzcwPi74ZYkam
	 Bi+CrLls1+N00JaMPYXPD5G9ka0lnF6cKwsCUHp7xFDm8midmtCUKqzIqvXSQLxI9Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142091;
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
	b=WHuRqbJN8jlTdYHhtdskRB1lKwqovONTNnDqGxl9SMbGeI9cvuBa8qemObQp1g4l4dOr
	 U9jgFOBvsMLVLbz4IOyY9Sv1Hcvx3htY2HttZgDFVAABgtyLUI0+1xZpItUnv3/zPP2dj
	 jEH9mF0XVTu7XfZmfEnxBGIDxYaNcF4yMpK/cTmg5UE2xMWJdsUiUmvZWXUvs2oyFFUp1
	 0ajYqVZY854MlSJ+l12aYgz+NEXm4ftm8Igfw8iTHTiDWcQj5gbndO9gdojtbX7Sy1/Sm
	 pHv/TGhD0YWAYdQLo+P3qJnLnhPhjEqGhKllcoQG5hLcqTH++W+VoLU2yzFQAplAJLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iAVxuCzu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.2
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011002.outbound.protection.outlook.com [52.101.65.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CE2606A320;
	Tue,  1 Dec 2026 16:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CE2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iAVxuCzu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lrwhvNBHhzvI2jYbliFwvJvUGYdfKLfzoNRE+nz71rQYGPGatMQi2DnNf3OU20lXw29Yf82TmmtR0gyEuL/KW/8jLPOc6ezjGNvcF1oeI73wxSKJuiIv36PLnDGb0/KHlbG0UNPfYXYBc6T/Te1JA/AcNZo7Ns9I0hVo0AEVwiICkvDwVmxvPRZJqfVynao4abulgJYv8RafVOo4xNfgfKGBYzDNEWlLj+wE76il+O+aSmIidfIIv4wWr3VpuWc2PYhqZNn/LJbnYbQ4NcaaltZ4+YDgpgSJPDGT8D+T1zEJ5EKvYEeqjm5f5ARtmI6IWlorLJZLSLBOLbLO95qYtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
 b=h0pCzU8LWYsg2UYPfHPzzhthGdTF+0AGRDRyZWVAR78tfK7VwlhM6w5nyM1M0w4rs6hzG2cel5GPEQcypW0FgbL5wZA2rVIhO48qXN3wFuGYzLm84EKZUhMSGg1YVWV/flq0N4Wz3oEjplAGAJEUgFkUOPDUm3um/8jkj7sK382qEJQuKqiOp4BR7i8UZKOz9JasDMtJx1QWwHOkSbj4xMUNMEaH68k1xEnPb0TrcuXJq9Nds9kNev0F89dVFd0AjKUsc9t4ta0GE9dCAxpEwH/rKFF7ubmeEzcdXyO4cme2lbaan4mPQW5s5wue0Y3x9LD19pLUzIBjWScKUOWH/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
 b=iAVxuCzudX/rhJrExTEXqw2lsglfLYazYGDIJWu2A1K2PVFYAUBIFR0Ymocp/R4HsxmEZbtn5W+DCM5OJxuek2zAzYiQvn0phGhc+91XI8wC4Cv9SiPFM5AL4aRcjrl9hW2PmgOjZTpPtq/OvuUrnSCV5iwq9EB7uRenHH1mqetcvqWodIUah6Jd5zSmlLPUPNfw153nLCsdUBsNFpISgCxVAArfXL7yX1ckH/QX+TVS0aI2K6XFCBwC79sceybQ+P9KXnUqHYLZ3vbqE80oJ5RtUaJpazKoS/O19SjHCUEwlHSKHIt0w3r7IziX1DKlhtgqtBQvxUjV/0/wgieOuw==
Received: from MA3P292CA0044.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:46::9) by
 GVXPR10MB947723.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:39e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:21:25 +0000
Received: from MAD0EPF000008C5.eurprd05.prod.outlook.com
 (2603:10a6:250:46:cafe::7c) by MA3P292CA0044.outlook.office365.com
 (2603:10a6:250:46::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:21:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C5.mail.protection.outlook.com (10.167.241.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 16:21:25 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:22:30 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:21:24 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:45 +0100
Subject: [PATCH 6/6] mmc: mmci: stm32: handle address remapping on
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
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-6-950e0f9abb43@foss.st.com>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-79e7b
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C5:EE_|GVXPR10MB947723:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dccfd24-a6a5-4b8b-4608-08df4fc72546
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261021121427099003|261021123027099003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	t2iKXfFZABEb9RVcVQu+kmohI1sI7j2KTYXn0zWI+OL4D0s+Ox2Qw6GXRczJ3QtesywQZG3J2w75rXuhkol9GLVv8NZ6VIIIIFYwRQ+cE/2pO/99pNp2N7wLDFU7K37vALsdarVDht5jUq8saJkTqpKcLOXTprEtdzUha3ELNsyS2GXa48APuFGjfK07QreaVzCmn6uzvQGD35RFg9VuWM8qYuSEoHDM+CCchekCK4l5iifpibFiFA2OChyUE7UPJtY0XtHR69EeyfTcjIXXLbXRb/kJMhISnXZxrVSC1u5uGl5Ll3+jFz0lnhFK+rxl0fvpP/FQXkpgRRjhsheAioGpccM6KjuPedIoOYCHGjHerZ89dhDJdlUlNj9ajfUh6cWR5nrP00jsZRxTmEv/191kYStvpR7kzJ/Q2kSKXGVnB5Rt3k6p5b20978J53+qjgcdjzGIX0AQzMSiusFXTNxRMeOhkzGBr/24wrDYb/FtJ6P9PJufytPvAi1M2eIm54+tqswpYADmCD60zulXJfpEyhHsIFnWt2/a2kP4qo2SwyCHCEu7IxBIl2XUElUQaa1Qn2NAQ+8vuhkniQRzqpe7RQ0Pc8WJqgnrPWgSbd3CCZ3TXvWokuHOev/A3HUbdLbY6/HAdC9aNk/VG7x1vq8w8ccjzCgilPKfIIK1KpxlLU4Xndz/v/ATNtegOoaNLToLRl6cpmJgxIAonEJvAQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	j+VXi9pvl3+VR5kULsARnruHJ1MIG/l9MnmdhMab1gt/UurdzZ/uEYujnJ0sPfEbRAOscsQ0i6lfoJ+14a8q9mqxnfuDc+xXrZlAbR9e6J8T0eqMVaSZlT2ES68bAF3gWoZCXcH5rwLJ/HL94MzENTZa92kSeMmxXHTTWjioV8vmxU9uiv24dxvnQlaSjG6PznCcIWaQdLyMZKJzheHpDGPbDy+N3povmZ0lRZqJ+HJ8jpp3t+TuMEEwr5KWdxzDOjMHbOsptq4fnrBFVBSRLepgAQNlNmBD+KkRfRsHV+qsHBo41ZJkg43fNXk5US/0tdv+bfAYO0Wa8U/d/ZWdkxSXEy7wmYqlyCdCzdrMhQiLs/ewngo7lqIkK2mImMAbuan+B3wRg6T5MErBCAhpe0dL/NwaKD3H75B1TOLRd8aSw3L7PJqVdW5goHdFZPVw
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:21:25.1175
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dccfd24-a6a5-4b8b-4608-08df4fc72546
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C5.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB947723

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

