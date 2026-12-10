Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921148;
	b=0qqqWTpDYhwrS4MBR7p0MylIS14vb3qoUU6iKG/U6FD7i39O2fU9dl15XFtDb8N5pSEV
	 C8h1QtzDsHpkktbW8QAgUzBao/gdcpttVdVo4pk4kJvApJ0hB5sy8sMeweln6Mct/E2xF
	 Ds5G0IHix6P/IwzCnYpWd6Tom4XMaVZGFydPrK29WAujbyiUFehxykeexIRzGAbHYtl7m
	 /ZnmQzV+ME67WZWjYFm1OtirNVltaGqPZ49Em1mVdBhaWy6AFgkTRU0jHzOSvmn/EZlx9
	 EMfJ2UhxT0bP0O9ROasK6lnwQSy0aoPXUEtx/AyWbs/FLLDzAjMfgi0YQum7lWUDR5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921148;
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
	b=NGurVl7DCg7serGFys+5GHC0ydOynPdHPp0rMZLF0CK3xhLf94asPxxLCks5bUc7YGVg
	 RQUY7W1HoVKGF5fAgrv/qNRxB1Hlq2F0lZZu8iVgpz/HmuNZq+hJTCmciIyo+pnwm1rQx
	 d3094IDhrZ64iednPI4uy4WGUbrhg0Ey2rog1xO34hRK2eKLU2CraspLKcdwnPqusT3sh
	 qqrYb7V4+CCawH3XqceTXsPtuK81dxQSrDz0BObOIsAuI/IAsi2wrgl3NKTocMa/wjLDk
	 OCmpUm7lUvcLh4RM1eT5KzyujwnpYeTkbIkEEgUYdk7lQLKi4JOEpHWHRc3KgEl+YVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=E2hPrBP5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.32
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010032.outbound.protection.outlook.com [52.101.69.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8DD606A31A;
	Thu, 10 Dec 2026 16:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=E2hPrBP5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sYP4S0Rhwxm9kF72SLoRbpKLBvGLQqRKmvk6FVObGTFFdyne0LUQI1mEul6I6Zw8UG4qH0NNULT6aZ4hkRjIefYZjDpRsefN/wVGKAjYPexVw3Bkyns/7KMVpJOq5zy/YZ7ot1dVqJ6SunlpPZsMXfPUgFpCYbCfyvE/JScLoHsup6fb2bzd1UZgkKZERzC4y1gmEY8Z6gtKp1cSRwuRPfOvt/2DOjKn4CQ8bMHvGXkMe7v820+CMy8zz4PXqI8ZwP+siCp219V7tPbVLeDw27RvG7TOM9lHGLSepn5o88LE7FhNyEeltICh6tPAIfEMRRodDgUNQgXjc4/zYqeMJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
 b=Je2p4C9jHo0ZTGPo9UiQpDtbBfbjsgRWVHraZt4DkRSQ3QSxSbOSkEEiNrPbwI4hMmWa99ZybSVrB54SFv55IvtZXI/WIi3k0wMOx0JutBYZmYZ/bmBw9y1tEkMq0BhpsgA2xF07hbfB+X9rLFidmhNixdd510+Pqn+Fi2p3EzyUZvCgbxDw4yDSss/lvlbzLvMjWSi2JiIzOaDb2Sv4sD0b0moYganQondGki/uKQz6RAsC32wyBm5dF1yDMS/WX1VzBwa3Warp3tYBsNBXxB83e+qHKLTAiXxcxAQMVWk9yb3nl/H+Ew6kpCoASKv957WceHZBPcIRzga6/Dh+wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cpfCVzPMxw31lde15SuHapVN2arOGSr0VCXraISQZts=;
 b=E2hPrBP5U9VWxUvmsyM0ROtUW6UHXuduioVHSsl0XE22FEzcCLM2OGgA3ZXjKPONT3/QtN2cQMh8ovuQLoCFkRdTKOfP3D4wv5uub2/3+yl7cUv6HElnsF4EwYOkrYNy1RrU7vlfROpwWl/Uc6PQZlJcGUMQbnNQRZ2UM+bqCRJT9ruTpdfqJZ4Nayb1wwbFWPOSlvA/RWPbn44JujUxq3ZgxaKmNignVTL4LckzDMluRfC/Et7VE/+az/V7KXONCCxq2WalCp90QOUEMpeV1cgSSVXreFe/RUqeR5o6tSdhW1R0TTkkulkDlav2o814PZqrexmU2c8U+ayG/kCwKw==
Received: from CPH1EPF00000545.DNKP307.PROD.OUTLOOK.COM (2603:10a6:388::652)
 by VI0PR10MB9633.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:317::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:45:42 +0000
Received: from CPH1EPF0000051B.eurprd04.prod.outlook.com (2603:10a6:388::1a6)
 by CPH1EPF00000545.outlook.office365.com (2603:10a6:388::652) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Thu, 10 Dec 2026 16:45:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051B.mail.protection.outlook.com (10.167.241.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 16:45:41 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:47:05 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:45:41 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:28 +0100
Subject: [PATCH v3 7/7] mmc: mmci: stm32: handle address remapping on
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
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-7-025f882cf760@foss.st.com>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051B:EE_|VI0PR10MB9633:EE_
X-MS-Office365-Filtering-Correlation-Id: 02324470-a47e-4ed0-b3aa-08df56dd073d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|82310400026|1800799024|36860700016|11063799006|6133799003|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	K2j2AhUhep3KtEJldu05iC1ScxvIGl8pX245nMkWiJPBPEDJnT+fGp/whpahEhOFbK0snpZu5qS0bB8zkXc9aGBW04thkIaA4s9AweqEKkiEeUxKcQNP/J0jGgk1vQsUZIpyiDV+aWnr5lP/R+Lf0TwcjpUSmsRp8hv+chibBNhmboXJj5O/YYrbzuaSz/erqs3cxujJkIVN9w8ud4jTD2arzmDxFAUbhK7kwN6xIfAQC39Ao47NWWfw68pwU2gqrMddtwFl6gsNsbsGyNmHR+87IyDyq6aebetenZlkgLUoXAwQQxzc2D00smIkM+N39pMBshcstwbHhIWzoJX5VfUJHYi65KbMGdHesfCXMztRuLrqpfn47CX0OHutexEMVE6y1GsJc3CCE/s0R1BTxxwblD3vmrA6Bc/Bgxa/XIKGj7DDu0yXwJL7PjhrvyZa9t7hK+MydHx4kjU/EEZVsnqvj2+Ujt/mVPTHYqh1OEsV8VeKWAXbr+RDquyfTu/NFNzq38LdyrhfHv3mUgYFJSBDscNaw/0es7jrlZ4G9DVc3+zmYEQwHzDsPA0n654O1Flb1TPypWUG9wLGkAQc0Lt89p3hcF9UcXurVke9RGwKwA3FKetZe6YFebqhc7hdBm97BZGOFRxkLdNHT+8uYKxKdoC1/E8iMNhzeRi1wXjD5CqdVtimyDiSUovb2zqqWxzK0DaLUrux/XfVy+JBgg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(6133799003)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	61la3Bnf4E/nGpYfmhG0L76Y/qM+sv1IYcVj72mNbwprs0h4/AUHxY9BB6HDrPau2mJOSTjcwTi8KOoCNZ9cW1aT4z+HNx9p/t8J3fy/tKeyPD49jSJr5nTbKxqCM+5TJ4sIFag8Ga4QyJpB7oa5gWILwHti9PoF3DLa2B335LBvD1ahISnIp6kJI52Bo4qkyV5PI/ndUSmkbcXzOGo1gclIKOtENSEKAsnHN1j8oZ85Vsz7S3PzJgaN0tKgUDbsJx1yoJ9kfj1nq4cPYuuGSOqkSeMAlKF4ahYs/CrshzAc9FgxMBLjbc5Okrv27504+DUcAKlRXYOs2MirChZ6NcQjZaqIAp2l/52gHBythohvbxFag9Sbiig4YGM5Jy6bbiVW68CEHiXSOwNggyW3L63Xg15i05xGoSzmu2yqyF1GNFys7quVEtalSWshBjqV
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:45:41.8248
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02324470-a47e-4ed0-b3aa-08df56dd073d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051B.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9633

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

