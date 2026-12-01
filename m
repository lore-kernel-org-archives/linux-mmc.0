Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142080;
	b=4tUeq/QLQ7IpjmeGj/+NdmeXVJi/x+jWQ0mBcupm0/VM7kCAs3c0m9desz6Ldxbf5z6P
	 URhVPx14Z+xMXDSB3O8B4Blna3FkITnLs0V36XZbqB2gSywZg34iXoWqcvOuhQi5vDgz9
	 J0hqKzEZMvzWnxPRaLWtyxGCu55VTaZf3EmGJ2HB2I8cTby/5QZJrMBnnaFxS9FkHCIHv
	 WaRk0h+tYUJsgyZ2HxrBE6il7ohOKsdDDVSCxowUu94fwp7DNHO7rMeWI1b9WZ0+LPG2j
	 u3b+lXKqs/T7eoaidbOX/9QcCMVPr+MEIBrxf1uQUyGiYLCh6bm4cbn5X86lQJih5qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142080;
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
	bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
	b=AZpBfq2m8w8DIyDZXpiHMuXs6k4mc8L4COCBiESdHVnnrq2v3L/emS7LkHy8Vi5PN1Sj
	 AO0DEWxOFwoMwFh6KO8uraFaYFy2tqAF7Edfc/lNDNeXOMGARbS7/fbJTxJAnq761a9so
	 22GHsK/ugMEWuxssrwTGMO/bLO9pH2NVEt/TASmP/UAgfqXDUCCyQbzGBbf7fuLLQ2c2H
	 kTNQCvWzVynCt2xJyAeEasytnEU+obgAs/Kn0OSjD4c/dzv1JZ45nDRX4xFWF1EjjN9Gh
	 PIy7AF2NewBPZl6P1S/qEr9qwJM13oX8heYxp7PS/6hXsSTuvwbxYf04QZ5uy5KyF1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gL+5HuQV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.1
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012001.outbound.protection.outlook.com [52.101.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A022606E60A;
	Tue,  1 Dec 2026 16:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A022606E60A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gL+5HuQV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kha1o/Y1fTYy0sw7W9rzeAcx6RfRciAEYKfPnjH8tYhGR2S54s7iWUofeqClwgRF86OTaz5MTfPCsq8B1kQoRuw043oYGFwxosFnrTzge6LZQcrwPOauksZezJttZOVfpz27IuY4tklKzEoLiX8J3af++PzNJGES7in4Q2HYn0ICq6rUjaRBw4K6Fc2IPS9qu9sVr2uJE53QXv/twqWnC80B/f3uyko8eQuzubAJk0f5vG53psWsLZtthcdRbEesUuCTmkzV8JertPPQ/YwaRE9nu84M493Nxb6UYrGBJvdbCAsxk4H9hCW7jZ9BU+5lg0bKF5h/UTCdf7MKHLYqzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
 b=aBvOrkSyvuWvUq7gv6iiQ5NRbCkFpvY9CnVWWriMgP43ES7VhUFx9H3AGlF984rwyYk9KgrTFyALP4pkuuDU3BCKBrQAcDSdrmLYd8X2HpKxCd4FZFH87rPTFR4oF3lcYKwizp9eOZow3ejpSxTwvUlHxgVi3L/tKgPAEoKPySwz+M/HEHjSk8TbukLfziLxMvleP3pyrQXqrwXO36uqlWOHp9Y6JkVB0cVhMdIH2oJDqteVd4DzaxDKsx4RUCMeG8gaaKyYVk9uxV5E1mI/tQtKE4sIY5ta9dPiZcnG2QGmjEpCxJp4BDn3mRn/Xg7UbMuT3iitcIIGnLs+1IlNKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JRybsg8tL70MjTibpK74939HpIQPe8Vi77/99gR4Gyk=;
 b=gL+5HuQVMr7R1VPRkP6SDd9koF37THja8oUQHG2OVq/1K8WnIT+u9Ktxys2qATHPl85edEjAC2r/Bs3VSuSbWtQBM7LjGFKku0NB4Kygc92UyAfC+0nS62PItM4ucbzXpMuRb35D6kfeRxyJlesLRzSzGLLRC1QSzuu6/JGEN9TBvPI0+UuQSqQUqOWFHL3WSFPYRcS4AXBT+gyfFQdERKH/jVtIC7mLRvWUQWpOGsKynphirCCsN8kRiEfWubF54qZMvyX8Uub5TMGR4Kl9PHyly/0EJ+fyVKvgVSph6o6wvdAhcLDBECUjulDJEk5xoKYcCcLPNPZ5p7MEplmq5w==
Received: from DUZPR01CA0083.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46a::19) by GV4PR10MB351086.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:418::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:21:14 +0000
Received: from DB1PEPF000509FD.eurprd03.prod.outlook.com
 (2603:10a6:10:46a:cafe::3f) by DUZPR01CA0083.outlook.office365.com
 (2603:10a6:10:46a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:21:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FD.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 16:21:14 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:22:32 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:21:13 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:44 +0100
Subject: [PATCH 5/6] mmc: mmci: stm32: fail the probe if the private
 structure can't be allocated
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
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-5-950e0f9abb43@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FD:EE_|GV4PR10MB351086:EE_
X-MS-Office365-Filtering-Correlation-Id: 6cb00ef9-851c-40cf-9c3e-08df4fc71ea5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	V8/ojo0Y4AzeUTcDxx8iLbN4P+HrU7oEnC/yW6xbteFOt+spURULyHLqRxcc2iyCZly/PdyEEwiBM1cYb/iIRwu5gH2cNJp7XIGCo747XaQo2ayVWjkgZYLBAZqjPWWP0AhNNNm4GZABGC8qSs2Pgaq/DQtrUB24ziffqVmNXnXZ3wK55dkA9j1FLMcUiurITPIdx3cHrtXpPrzr2gG4sknKx1a8Jv9Us4I/jfd+lakzekuTUwit1Ez9qBdsHPBEvYoIRW3huVSlfYWcALWge2E9BBG8O/Z2/hSTCVtvtFr/WxrXTf0CrgkRamKUKiT3byYk+Poe9ZtTB3OO2/+pdgU7Os/Mf5nLlstOtgfoO4RxQkRgjcMLCSsmXAolSyq7AaDVirhBdaY+svvKFBsSqH5+ez+ANcAuUsyykp72Bxz+mofo8XrCfUPKe9DfImJ8atG6cDbDj39YTftlq40QHNb38oGo+t67KgZNYQkmX+yyjaAbp6d1759gUC4C8ReaN9ac4BbHIdmyeOY4GB+5Sb7U/E3m8q0eLf2fl7gYOfCdKZ7ucd4tsxEw6v7pZ5JrGZI+2kUuC9UlBJJd6ij9XHLiEQzIXH3m90cjKTSFD9NG0VyTh+K9uzJFkFUoYfdJUPoy96eCAfGwWqsBXlzU+ul3In/IwzsZ2q3IyVfCOxsyCkFU3wJXvn1iERV8BaJ9Oob43bpHZ3BzLz2yQIUwcw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lMbsXDFrHb+MeXoROoUx1yO01aRcg8IOmQIoS6i2kiKskN0XtUZFhgyhpQqLHQDjm+87MlyIOGdJLboV3at3JO5ziwuvZWxGCAkWqvX0xuhpabRivvrlZxkarGM84Z1WCuRO61650hjcVCgW6SgN5IzmhfA4bVZoIf/nSLzH9JEa3+xTI9giPaZG0/riXebw824NpWKNT9CSWJUemeSL77fhAtACicTMfLfQ+y5pxr5MdTMxb1vp2Js91Jog7hHTdenUaljQjzuvHUV0CBKOlelWzh9aXi2vnc4vWvCyIhiPpI51ERVJQeiPxZTgE2dwsOxXtWQyRxzg8t62viTBGpvsbGgAlFP/Pu/XdGXGCT/DzYCByKRjEj9h9YLwCqrRxgI1DQwipc8XcwHKasNMAeamc6Kf4XPyq24sgimIc94y8WqvFMAdrrIYZ+VKSqra
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:21:14.0016
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6cb00ef9-851c-40cf-9c3e-08df4fc71ea5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FD.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR10MB351086

When the private structure can't be allocated, sdmmc_variant_init()
continues without the delay block, so tuning silently stops being
available.

Now that the variant init can return an error, fail the probe with
-ENOMEM instead. A missing or unmappable delay block region is still
silently ignored, as the delay block is optional.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index 9c4098ce9b73..322bfe0a0945 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -761,7 +761,7 @@ int sdmmc_variant_init(struct mmci_host *host)
 
 	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
 	if (!priv)
-		return 0;
+		return -ENOMEM;
 
 	dlyb = &priv->dlyb;
 	dlyb->base = base;

-- 
2.43.0

