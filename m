Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921074;
	b=RMvwQxxCS70efI/bXMVm+yRAftbSuIPaTQLLAX+x1c4fWoLRLl3BeMwMubxIWTAL4m+u
	 IxD0S2m2rKHWE+CzjPyQTAYloDrZ/Z7DilazUWyzZmQ4eSvpHjXNVISkbvTiACJOWG3d1
	 HGlTA6p+I6xvrqS7r2tjBpEva7uSxtcmffd/TlhbxciRPlgp1i6XQfHxRJLh2DR1EFYNl
	 dpl505AzAXjuFn7VAx61btlQ7R52iuZox6d8jZmwe58yp/BNjLv+1Qb+MQ03ydMP9mEzk
	 MDIVMKNroqw0+uT+Pd/k0g7iuKF0AkOTi2fdjPwgsx/pkj5An4BzVGUy0QIZVhrGYkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921074;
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
	b=0ULXkV6wP0LiAbr3hY3jHZz0pug4+yudqQ2kZCuO7HPppIXDoam0QVfOF3xiDAQ5DcoW
	 1Ut4/3D6Qb8/K7McZFZoZpIXwpWM6SwwR10POBcStdpl7ruLqCbEeOVbEVGaeXfVc6VN2
	 iWnvUFtwsTydMjxrPZjAOb1u6x4LDUOPYt3pdgYXbwobgITb9tuYXJRgLR31ug2KF9jN+
	 +8pwwOQ9SP0nfQSxVGu41gNDfpH+41YL2tvYmXoEe3NXTnvZDcAhH9brXYxjlldLOi0lP
	 tgbMgeOjdrHBbOaWJhg4ZliF6RMGsN0aAkNPn9wWcq24brnc8j/6a+Nnx4L6MOiCITw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SWw940b9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.52
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011052.outbound.protection.outlook.com [52.101.70.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9895A606A31D;
	Thu, 10 Dec 2026 16:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9895A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SWw940b9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=URyHtllzhvvtErv/FuFry74CA7CkqCiWqq98iOKT5thP5Y9tNvifccuKXF7hQoVwBult0lW9LWjbNItDAU8ECFXVyyhSQ201FxlZlr63s2+jYz/3K7KTnSW/sjt9/qFzGVZFACl6zkq7xfsgU1OiDk+LwnBtYul2icdvktPyn4fuON1Wok4nVuXy3+HH+PWAOBwodZdbY15MDz2nyccWYp/DW5o2c4fH8Eb7HYvFYnskEHMOsqF8zvD6WGVyycWPH6FzF1VoEmVvgg6QT7DqgJXWzYdbC/NbeaMWgLYksJQU2ki5x2ScHITR5U4qafhjOEYBrwTSQpHV3CIJfWvdwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=NVQ5Kfi7/Gz/daHywT4VvgRnBrha39dcnNsYSbKAj7StL3yrDR3ZdJuFscMQK8QSWpTphRWuL3P05lR3oQnxhr++ajFAyXTkcW6gEuq41QD6bHEI0YjOjm+H0HoJANWmJHT5uUoTg+WHEDBsI8f0mhARu+zZ7GOFItVpMtdVIaJQhH+XctjpSMRGwZppd8HqlutSWTwg+LgD7OHLQaY37Sv9r8OGwWdk884AnADTzNl0pSBD+JWNL8fWKNvyUjjtqVQzyvAos2aZhF5qT7uCIDfTu/cgghrPMwn2J/rRHno31PAqGVhu8cInRvfXL8UqTRsjvafCwfn0n/TDw4tzeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vm9S0n9PVFv/2XgDEj6TQX24u5ZWQMhGbMP967rqAI0=;
 b=SWw940b9DddcijFlrTCYpe0YVVmdqC9Py3Dfl28X8ek/rCxLsvWmROv4f10BWMnC2rPnM009bnuk3vY2sNsyk6VT4p4LrQK/X/3/yZ6JdQadgdz3e+kUiaNpEIylrtD1vlub4dchTmjCROTxElrUY1mLwLWk/91pcBzWSRB9JB72Rr9148pKi9wx2VlXOgtoOSWIbReR0j3O+saXCGM7xhb4oGcMcKL3d60Aw+rR5HC16AGkXRmDFgu3VvgOHht2rckaOMU56pybzK9usD0xAPqTcl5XZmwKioEIqkMXU12VhDCb5SL/dYGujap3HxN1QIQTB5GlxTg9D2+Cp3KWMw==
Received: from PR3P251CA0004.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:b5::16)
 by AM7PR10MB612027.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:185::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Thu, 10 Dec
 2026 16:44:29 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:102:b5:cafe::3d) by PR3P251CA0004.outlook.office365.com
 (2603:10a6:102:b5::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:44:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 10 Dec 2026 16:44:29 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:45:23 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:44:11 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:25 +0100
Subject: [PATCH v3 4/7] mmc: mmci: stm32: introduce a private structure for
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
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-4-025f882cf760@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C1:EE_|AM7PR10MB612027:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b3c41de-0a05-496f-c4c8-08df56dcdbf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|261022075727099003|261021121427099003|261021123027099003|10067099003|261102123227099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	mypfICT5gDwvHAvEWS3NEAM044NnYh2sPLsgKoogTpe7rdwY1Jl8iTn5hht5SHb9QUfCZnfBdwRmIYmIoGlvhL6EfxXKHg+A9BSDW0HRewxnwCd/WwVIYsWDzQXsjiJBO8XyxvwrfQh05h10p3nowWtKu1ONX8Bn/Zfv2ZTvcktv+ovJzU37NjaC9mHRqO/NiihHCHNa6TUyE9mHk9oeAO8lnmgXNnlG4wusO/zjxiH9h2kL/eQByR/EsNfxD+T38Zt11vxeFrHrNnwrJsOLq34FhUmUqRwK0vbXs2rszZhgkjynA0lBWV8f9N/GCuM52D+DlxQjREwlIeBtBmGpaWYQWxVmN5TyJ9jzTBqQlIo4qm2xct5ado3/Mor456fP0cZNA15VDnnZ7lJVVceuasw3LyV6mFiv/j9lKedSBSPPW22keNWDEG2iWWqkYPpHKeXi1OR23iJn/nEcBrb5sIoNR7g9G9hgdDqtsV6apC7fBRpkFWBaP3VIQp0QI0woV5HQMkGIDjxgJyEyhHnS0GK2ymB3wihlPl6246IWJp7247jqhARUN+h5CYVZDzvl9AhfhklXk8a2nqyRinQ6p6TgIRq5bs/G2hbDxVdqVlRz+FDD6u4dmPMBrwep7zHDj0UqDgQw/T5dCXpjaxBkV33bZmk3fye5eYQFidw5ly/XPLyr9jqr/YOf7PoMo3qxRgbMR42OUDYPlmcotUBpWg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yNagoLL5XhLcKXJBlNLAmvBS57DXTLTJqKxlHk2UzB+EzTldC9LhuAd0OS2r5/HMHbxY3+NgDKED6yP+iCHVROWTpr1DaurP2g3r2hmf3S4mL9Bxeh4Qp2DgzoD66r2wS5PDpjyKlmoWUooRB7Rso4/NzfYJjU7NwLIrhuwRXXHLHVOUUSzvf2m8QM9osF5eallNpfFxRjL6T+O0d2UabVO71KjZKHqYxg/lCne2kSggJ3QEMnNLRJ5vY0QiG3iJGK8Kti7bWs+rZzzaActHY8xJ4psA7Zg1hQiUUu/dMxKUKban+cig7lFQxwAdBCs3FQcOtjFozVB0ad1pv0xK1F2q2CpGQj61xBU85h46ABbXNDlyQBfP2H2H7mVHrt4exqL/EbnqbruNUArZUa+UUuYt1wAz0a0Jllz8exlkSAmXR57wDxC+iNBBjLWmAcHF
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:44:29.2042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b3c41de-0a05-496f-c4c8-08df56dcdbf8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB612027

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

