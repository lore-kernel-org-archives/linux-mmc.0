Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834526;
	b=iE+bdY8DQmTOqyxywWPwUGPy7VNFYc1NClRUz4Gb9TovUaMfjEaEQTZd87ydAOPS+5WY
	 6Jaja21v3J2lwajDC7XZOpLYQSJtl6BvyVd+Lcvdwe+pL+0Fk0ahlOgjvsMgckBRjjHAj
	 nI9TIRo9jb5WzX51EGiUudfWj+InDcHPNDp/tw3EBed7Z5w9Lnc5gjw4b4rkDm9E4deip
	 fneXw7G/WbOj/ec7GdW6nluU1AZR2t7JcQULKpU0gXhfPNH2V8RJESOG4AJYjZl2VFZDk
	 yQNaWpO2n8cxsIFOScucoBFqclJKUiaVguMMD8MLZ4NnL71rINrfPwm4N/oOvMLkYCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834526;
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
	bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
	b=tUuhJ9kvCM/P3+GsPAQUINuyWgpZI7VvQfhTb9HeYGJBIQ0iWSZADbO+Ij3RR5renp3u
	 Odvw23Ym2CIEFwbBjArqbs8lhDuSmhZ9QSB8gLVhJCw+eRpS/c8jJKODcOPExA7G9gNOi
	 +BVR/a7R0oKcSwU4JjxlcogIqEmcHob3YSosQeeQwyLDx18rRtwH+pr3kDoazcfa64plU
	 r6AADlJmVFgU4CokTDsAhnAXMDszmTlLD+NB01EJre0o44lt2RkZ/6ayj2+YcfjpLKzgw
	 R2CiuAi7V85a8xIfXTwZwY9UXLvkMwBCtAsh9MGl2Xyigyzf8f3oIN+DWphflTRBrag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kZExQW88;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.2
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011002.outbound.protection.outlook.com [40.107.130.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6411606A338;
	Wed,  9 Dec 2026 16:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6411606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=kZExQW88
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H0N5BF//LTlejHLbETeJ2jBKgu8quaXuhU/n83KA8Y/y1XwUc1HYoL7ewFdpKrlDApXTfPQQk+JqpoeeGUV5W+48Vv4ZjqxEIwBTetQ26tG5DVQhmH1SSLeX1mDLznUUKR4vhSQsVtgD/0rb5BmxmNMQIYcgvwInF3tKwGhIhc/e1E+5L08T/VaP+yNil+6HEoqDvWnokRlxVzBmiiBpRBT1Y1BvMsasWbArBuxyx2cbMGts9Lg190bwWNn708pK7kd3/QUcj5CmGiTHMLjMF4sjDafj4ORDxwHubfUWlyQgFRt/87yXXPxjNH2byvYb903l79CuT6txf2loUR1Zrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=VrttRMv9NPbqsNNCAi0S+YQl7v8Yenq8AMJmJw3YGF8//rmshYJVxAQjz8d4J3AdWzDxoXmmpxtdz/7ihaPGSDQ3wJ6aNryJFvu1WS1EP2BV+Z6q9JxfswNIO75iYLsKfJEtmO+WTUxjTs8lkCIK5N36TN9yhA8hXgYg2mXAVqaYMio1yN6dsBOmKAQoTUCBqcMxim4jpc5eDCBjuPKEyj5NQwc/v4nHRQwnDuWKF/ImlQdwKgSUYGWslL20+Qs1pXL+p4K5v/1tfQ4qAwFIsNx2CkJv7ZxvRt4qHBqu5OhflroY2IRn+8Fjhhu79vhcqdqZ8cwI8olX75K8OYENqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=kZExQW88fa8XfPcZnCwAjTtXUEX0xwdm41Ag4t8SUpOCZLbRLAvrCxIAUe6+5oQO3TaPe/wg1lytOFEM/iwHH3e9GOPR/dUHFi0/2zyySUGjcQByO8e4yKNmTKzhmXhd44PAvMIhGCJZXP4NVTWK/Icx35WJ5CvzejquGZuyyZTgCfE96X09T4RV+/laQqK6OJF7cYppxOsMEx10/bUjODO5Vkq48WiBpywIjU38wfgurnk/JfDQ/Am6V8SjMB+rQtT3Ch2gu6i+Ob9w3DDLzcIlQQtZcvS3HJodVWwHb5aBvIBFcKERH7MFaMA3Zyy3m/a+kZ3KRo3Hr8eInpE1dQ==
Received: from DUZPR01CA0226.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::13) by PAVPR10MB7186.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:314::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:41:59 +0000
Received: from DU2PEPF00028D09.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::37) by DUZPR01CA0226.outlook.office365.com
 (2603:10a6:10:4b4::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:41:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D09.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:41:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:42:58 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:41:47 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Wed, 9 Dec 2026 17:36:29 +0100
Subject: [PATCH v2 3/6] mmc: mmci: stm32: introduce a private structure for
 the SDMMC variants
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
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-3-590a8679074c@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D09:EE_|PAVPR10MB7186:EE_
X-MS-Office365-Filtering-Correlation-Id: 02fd707b-849e-43d8-5e3e-08df56135835
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|7416014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261021123027099003|261009223027099003|261021121427099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ksoSnnoCDAkdq98uJ7P4L2806rmXYpiImm9BOLleXFqZerT+z86C4iamZM2Kwe7Eo9qQxMjSWOYFCxKfehu/2s/qa/x4DN8H490OY5L5vxS39FtI2Zl7+QpAiWorTFc+VLhU0oVbMfH9DtXjwl5DCSKtHxPBdY/ParHUuVppYQjXIuiGjF4XOWJxNs7UK9XYFaJdMvRJ+GbEBrsw5+WyFRYQZEWcBk7JB41fQ64n96qgeLLdMphnTtwyEZAnQA9xKATGgIg0q/kcKS+RZ/KsWXNVmsYMwJ4ScrlaxDCXv3M3N1TpJpf8ouiynyQ/1sZ/eOcA3HkVjxRISeWml5jxHDezoHgyljCnbjzTpvFrL2XWCTRhelYyR98uYeGqX2fN//E2tq5wd00gO0GHexofBkyr6L4Nfg8vSWwUc4Tg5ZV4BpKW/TX8gcUQ+/06GuFY97v253CM2OgTrCsENnYvyUzGkiM4XIi8CV6fvSN7/p8l9aL0qQuWWWFqZ3+cwLXOUCBp8piK8rQQ6hMJ3K+lKE7GaQbjwfogheCjlEHOuegETNdyUi9nT+mI4Wt7MiITCowfokcUoluKpUHJZz2ZXE28ZGm+pJOB0qk86ZLqikQ8GndamM6RzWF9FG+f98cCAX2If0pAFUgsZvquLFvDHv6AUwAHHcUFSV5HbVhIgIc16sQ/szDl/ATXJcV4L65ceIWJwtdKogUP/KbhC2jfPQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261021123027099003)(261009223027099003)(261021121427099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ebjvRmoMW3mNqgEJO+d60vPuH33aHb682Yt801pfwPQ9yIKwsUBV39PsiFM1QMl37o1siAsaF2PolpVclRdGfvWyJkdJCz4AG2628GI6Mz4mhbQetQlZA8Hc/RLFD3+aizu2d+GtvvpVX8YbXeBpb1vCQ2Zh1Ol9FuHWEPtIJfrxJ12v/XV9PAoPVSdrihHaz7Aw0ap9OszN/5yIT9qEAUOBs1wAnVEE+Z2GjgB5GSA9ojYpJaNt8FTWNC1YUT1kofc0CORhg3fG44iN+kL0ruQnvbl9jogJEGpAYUTobGc/wv+9GIzhW7rU25rK/PD9c6xCXa1I0QQiIRgpQYO6eDB5BUVy/jUKH7/NWcsywkWD1VQHnfHP0MH7S5/ejkSuGvjqXfCu7sCMmcz2pdER2jS98b5+G0yYeSUIxz4b35+vioygwcnhDKPJhHPxaTos
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:41:59.2933
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02fd707b-849e-43d8-5e3e-08df56135835
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D09.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7186

The delay block data is currently stored directly in host->variant_priv,
which leaves no room for variant specific data unrelated to the delay
block.

Introduce a private structure embedding the delay block data, and access
the latter through a helper, so that further variant specific data can be
added without touching the delay block users. No functional change.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index a50dc58336de..2e5135fcd326 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -79,6 +79,17 @@ struct sdmmc_dlyb {
 	struct sdmmc_tuning_ops *ops;
 };
 
+struct sdmmc_priv {
+	struct sdmmc_dlyb dlyb;
+};
+
+static struct sdmmc_dlyb *sdmmc_get_dlyb(struct mmci_host *host)
+{
+	struct sdmmc_priv *priv = host->variant_priv;
+
+	return priv ? &priv->dlyb : NULL;
+}
+
 static int sdmmc_idma_validate_data(struct mmci_host *host,
 				    struct mmc_data *data)
 {
@@ -361,7 +372,7 @@ static void sdmmc_dlyb_mp15_input_ck(struct sdmmc_dlyb *dlyb)
 static void mmci_sdmmc_set_pwrreg(struct mmci_host *host, unsigned int pwr)
 {
 	struct mmc_ios ios = host->mmc->ios;
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 
 	/* adds OF options */
 	pwr = host->pwr_reg_add;
@@ -504,7 +515,7 @@ static int sdmmc_dlyb_mp15_set_cfg(struct sdmmc_dlyb *dlyb,
 
 static int sdmmc_dlyb_mp15_prepare(struct mmci_host *host)
 {
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 	u32 cfgr;
 	int i, lng, ret;
 
@@ -578,7 +589,7 @@ static int sdmmc_dlyb_mp25_set_cfg(struct sdmmc_dlyb *dlyb,
 
 static int sdmmc_dlyb_mp25_prepare(struct mmci_host *host)
 {
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 
 	dlyb->max = DLYBSD_TAPSEL_NB;
 
@@ -587,7 +598,7 @@ static int sdmmc_dlyb_mp25_prepare(struct mmci_host *host)
 
 static int sdmmc_dlyb_phase_tuning(struct mmci_host *host, u32 opcode)
 {
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 	int cur_len = 0, max_len = 0, end_of_len = 0;
 	int phase, ret;
 
@@ -633,7 +644,7 @@ static int sdmmc_dlyb_phase_tuning(struct mmci_host *host, u32 opcode)
 static int sdmmc_execute_tuning(struct mmc_host *mmc, u32 opcode)
 {
 	struct mmci_host *host = mmc_priv(mmc);
-	struct sdmmc_dlyb *dlyb = host->variant_priv;
+	struct sdmmc_dlyb *dlyb = sdmmc_get_dlyb(host);
 	u32 clk;
 	int ret;
 
@@ -737,21 +748,23 @@ static struct sdmmc_tuning_ops dlyb_tuning_mp25_ops = {
 void sdmmc_variant_init(struct mmci_host *host)
 {
 	struct device_node *np = host->mmc->parent->of_node;
-	void __iomem *base_dlyb;
+	struct sdmmc_priv *priv;
 	struct sdmmc_dlyb *dlyb;
+	void __iomem *base;
 
 	host->ops = &sdmmc_variant_ops;
 	host->pwr_reg = readl_relaxed(host->base + MMCIPOWER);
 
-	base_dlyb = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
-	if (IS_ERR(base_dlyb))
+	base = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
+	if (IS_ERR(base))
 		return;
 
-	dlyb = devm_kzalloc(mmc_dev(host->mmc), sizeof(*dlyb), GFP_KERNEL);
-	if (!dlyb)
+	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
+	if (!priv)
 		return;
 
-	dlyb->base = base_dlyb;
+	dlyb = &priv->dlyb;
+	dlyb->base = base;
 	if (of_device_is_compatible(np, "st,stm32mp25-sdmmc2")) {
 		dlyb->ops = &dlyb_tuning_mp25_ops;
 		dlyb->min_freq = 100000000;
@@ -760,6 +773,6 @@ void sdmmc_variant_init(struct mmci_host *host)
 		dlyb->min_freq = 50000000;
 	}
 
-	host->variant_priv = dlyb;
+	host->variant_priv = priv;
 	host->mmc_ops->execute_tuning = sdmmc_execute_tuning;
 }

-- 
2.43.0

