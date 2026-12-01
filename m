Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142050;
	b=dlYvB2gwpE+8l7RlwCDpikcZ/wCve4gClpG9foew6xGh/xCcsyvRIrtqlCs/Qh6bN4Dl
	 OiOPgYTmm49yB7fnPmqxacs/pp+yqjWW51XS+dsv7doEB/NsyJWEnnKm690tIP8nEHysW
	 RJGGXYLmSLt6IjSbuC9jii7juCO9euOzkfcbslK/g2t5Cki6wCPE5AcTfL3I8i+LBMy9H
	 FhqeoMHsz1NPASVvtT9DkkRkXbh7lfjqS0ejqlDoUt5yx2WpUeH7TZukMt+AFCiEfdV2B
	 GorQYRiBL/9FDH2gClkBAh1X70Phf5Q9itRFvEHRx5D4VJhoeJPHsdxERRSpc9p/gig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142050;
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
	b=GheZQry7eh1H/LN5Xt9xYhXoZO9AYMpgRnttgm7eHeNn1PU4SCdW+XnUfxsfK9z3FZ5y
	 L7P6vBRh5fCI0RWiJuehfjj+3OLW1cAClvDcTVfdHAyN3dUcKOCp/btsMuGCjMgR/8I1w
	 1w1jsbRqlIOxizkYQWV+fc0NqxghBJ2dGQ7I1bkcGSn9yYrsnWJY1RmKB5L/U/7P1PqfA
	 P4c5Yy16K8UM5FNGhgClK2NJA/wr5ZNhW1UauFoFGHMt5xA4PR86rTru1oCQjwNrU/jrH
	 65dM22igkLXMqHj54335iW67dFSWSzMIRDIZRoEP8OUl+MjuiNBuQo4Z9882GylgoZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DnUZGwmr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.59
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010059.outbound.protection.outlook.com [52.101.69.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD29660A2602;
	Tue,  1 Dec 2026 16:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD29660A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=DnUZGwmr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZwnpLUXDBPGtIuOZPAD+gTskXUWBvIIwKAGamOs+Znz9SJuqaU37MyHOJt7lb7gQ7lc8jaE4pasHuuUMq2AraRjNJyJIIwVVNhWDbrCS7d/mKE/V2bmx3HYUMckiklLHeuxVvmmHM9hFVMQoYPVL8L9NXPtUrXs8mcl1sMYcRHpzJxdXsfJaCToeD3qf8l+QvAnytxEjVJT4hfw9kKjDH5E/UrQpcahbxfwDUzT6tG4Qb2/+HGoinz66rMW4J+ct3S1m2EgrikqnV1xkkuYhx8IsNkokS5lBg3eO6XPYEo/DggVkotgsn9D0FdP/51Di3JY/EYb8dljCggmMf89QlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=S8D2IvMwZQVYWed1URq6dz9j4PF73eBv9QIbrMpj4xaFpcLJf3RDbn/GxQ6MT+QG2E12NATN0wqSPL+G9GhzVCipy9SA+wtyouwO3+YkWdlYL+kEGpc/A5vs0iIfJQT1AWaZnVFl5lAYWQeahNYwPlbYcVKInrgbwi/VnAjvvA7RImwS/5qiO4s9tJOCW28ZhkuTF4ZuMnjbJzZA733NXvGp4jwyaHobWBUVhWlyGxXCodA95ujMpW5KE1gLxMJ7vQY6DgpA/BsYJDVhX4T7yj7quc4b9qNKkZ+PKcA9CW+1DOrrQh54KqjwYjbroKk2fL9V/1ZjuLEKXn++Eu3DZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=DnUZGwmrJawXU3ojGlbg3oCV8p597N0McwaigG5r9lMSHC3uUfEI06TenDqEx3zVGLm+fA7DzWelRNnlq4EUbUshhO5qmdh/s6laGnDdwXjsrUrZQJChGz9qQ53rygb7eSXQSiCGhrkVYSqMHOjsElk/tOqYL43SDg8+eey9XLHHlfHdEjLOrnynRcr4LdVdKyGXwfk6/3wj5LD8feqG4JmahJapjfznSSw3IVZgiRKa1tjdKPNAfvXQ0/REfG1dQ5ibbw8LQUNDzFbuhJsEFSl1Fa7NKf8s+bdZ/8CHpXJhtnW69fLpIkDjBJGqp2/wSnt/N8ov9mTBq3YKim5Akw==
Received: from DUZPR01CA0202.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::13) by AM8PR10MB3987.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1e1::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:20:43 +0000
Received: from DB1PEPF000509FB.eurprd03.prod.outlook.com
 (2603:10a6:10:4b6:cafe::2e) by DUZPR01CA0202.outlook.office365.com
 (2603:10a6:10:4b6::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:20:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FB.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:20:43 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:22:02 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:20:42 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:42 +0100
Subject: [PATCH 3/6] mmc: mmci: stm32: introduce a private structure for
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
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-3-950e0f9abb43@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FB:EE_|AM8PR10MB3987:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ea4161f-dff6-48ab-7707-08df4fc70c90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|56012099006|10067099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	CDQSP+eBToUGcF5tqqbe2PzeblvL/Fq6ArxOFnER/aHRGy7CmFS0I2KuCjR+EI9PLU1PGTb+bv3RQj80yQAVHjncuji/AGR5/kHAoES0ISc0Vkj2Qcwi8/DLWhnsiLJDAUSY6f6GEJsWHXKvuW6DGmB34/Y5gBviASOUQ9Vxmdneb3FzPUZgoYF9h4x22tXOYT9SMd8wlrnaDz+xTT8jv8XVZSuwE/oPFL2uZl/2slWM3CLFezEq0f1GrwQZiaN7kW5EnsGwt4bt3H3TcMP580n/d0+O0JvzgPx8YQTAsSwiDKLnE3xsfE5+yNVU93XkwDe18BSH+EaAuliCokjMpOx5ur4D6w2JVEQ3HURw6ua8WfHWomxVFbZcWCS1WTJBBai0hs0OkyuG3fxJabJ9tYVdERx+VgH5U0LCIYDENrwBRm0u6Jk4HszqwbSqxU5yyXw1LR2ZDCdNuwUxHPhIbkAUI/u0skaLUBEFNqqXZkupVqEiSeGQaVeQ15YMdedoMh4x96g6Rh27+4KdX/dZ7ph72CTwIJ59PR4wMCLBb6bxgylg6PiNbZjyFWyS9Ek/ddYofWKuTzrFllqiBNmhAkZf9n8zNNJ21LWKnOTZkdj2eNHsHGlSbIlwJ/QvpD3uBgp2InP5Wwch8mHds9FKy85HLQusf4f3uU6oIhJBFHYZGLzGHs6HD4r0nlmbmkIAOt4jstKvKppqAaxenGNGAw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xYR1QT7JoeSefoPbM4InLbj/Jp/RDb02V3qCcWeF2oE/C/gtrIIHnmSypvFy9cGvqgWBuJWSEXqYfe21u8xu8sMi87CZuEICUHoSa16UuDHB1OQTjDEMtyuHswqR7PTpple8r0c3WaZLpQYTef2FoWca4XAwdZbL4HpG0mLrcpp7rZ6RgvqXVhocu5HLBRpAu05rOkaVipS1pBPSUgarlVhTvBH9zKcFC0CMUmVm9u0zyfcKDpIxP/GDhterk2nsmx9VKOMLliFlzPDNz3HL+i19s8iVEpeUhQ2AxuIFYecdaH5Y671+LPDk8QOAlz+TSE8G/YwLTKS7/xX/UpOu95AdtlogSdH3JPhqd+0ImPK47z+Zs6ldwOgZCoLi8lRssL68B7Zo4JXKaz0odNsJU0LcsNJW9tiv0uO4MThQszYyp3seqeCZszcpKAXjmOMC
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:20:43.6597
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ea4161f-dff6-48ab-7707-08df4fc70c90
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR10MB3987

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

