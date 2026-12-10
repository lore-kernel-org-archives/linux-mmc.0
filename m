Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921009;
	b=cX4/VEbfIYyHfLSWR/AKNdSvwQxmzdYde7zpnoP6TZUYOWMDZ3gpIEAgYIHL25eM1yqF
	 fhx5PjEauDXLB3oTtFP+KBHUY6bxC+6Vj/JceQ0sEkruRiF+5baiRETZIIEE7h7slWoye
	 X1Z6O3Eu7IH5MONd1Ysqx0YA4LRhNt2OFNHgQvLRaWMa8cVfrLMOEuOmA5vRCpaFIje5K
	 ZrwKIwnPHoEqWjs0am+L/7Ol8fFXlJoUQvELTPPq99b2Unjqr/mlhrYy5GNnpBt6AxdLx
	 ivuzG+ywMaRoMvPkw7nmOrwh8vpWpyTq5W/B6SjavjufH5chSlwSMXbpeGy+Y7NhyvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921009;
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
	bh=JRi3CaQa/ehKlGOjJ+yHTGACBWeg2AUQqjzUOxc9JXI=;
	b=X7SkOWWdWFKyKy298Qnx2lWyMzTpTawR/q6YLgrYEjna2kjspiurikLvhDavKS/S10L/
	 //nAKoVNjWJughCtaOf7W/FvReQPK3nB8ymmg/r1VdcHdvoKUrwReFc3zOP227pRKN8NA
	 wImB2ejfMQmXIbK4aPmveRr8FXn5c4JEZcSdmwpSPb6V27uHYm8iqzUceAG70c2UC+Itt
	 avmJ/nFt/XaIpEW7KZOuHxxBsfFS0XG3JmZYYJIrSNumFOcTJxMAih5twI0dJYj+RkGYE
	 hK3Wlq0ApFnFKvPDvaRqAuPdTDkdiyonK3NPiZ1A+BhFKKLUveEVl3I27cb7ilcRkpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dYpe7Vfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.29
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010029.outbound.protection.outlook.com [52.101.84.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58574606A31A;
	Thu, 10 Dec 2026 16:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58574606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dYpe7Vfm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hCcaLjEmkxeX5BBGB4bQH3W0M0XovXNRxeGu2uaatzgPI/o3n7CQ+kXlnu9NdIatSZ38MGVcfycZtVaeEiqT204USIW2MJWn+zeqHb7V63MC/2kRRHwIts0S6eJEe4qB07CSweQQncZyzJqzjjgj0huhAuipMJrg3vsVCYAiwQL6fD0SQ4YO+LQ48UqEy3bELl+AAft/v6jgjKnyiqcgloHbZTHNbFSxxCpjIkJuxPrNnI4heVtLiFy/yhO2zbCAD+Hlz3NmioNefhXCypn12eMo2/Ea0QqLLnvDWT22y+41S5CgNGlvJr0X5EaP3FCg7b5hqsecUH5Bh5RgTKDEzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRi3CaQa/ehKlGOjJ+yHTGACBWeg2AUQqjzUOxc9JXI=;
 b=WVgcgsLqepxabdwgSJjQWvaTCo9qdxD+BN6ek28D6Iiwnkp/ONhoCn1W2Bmh6PI6Z2sNMYuZHkC7YmtOat4awpK1JDR+nK2qPjt05ZkNvaSfidWcSgBmHgXHTwZn5Kjg9RZUTMgYyDaUKOfKLi5cL81IbUu7R9W2O1hZ1/m9W13QWe1Vb5btLkWUWaxnbvGVaIjtBbl57JGv2qPetaX4YXNu5bTDyIKDS0mJt8U/jl158fRpWMEYc5nv1sNSBbH4DezEYJII5oEuKPTVaCDw9by+VCOqSl83kLpQcjx8DfUVhTY8SARLJD4tnNtJ2sYUcecbwzFnE5i+Qg9ueLxtng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JRi3CaQa/ehKlGOjJ+yHTGACBWeg2AUQqjzUOxc9JXI=;
 b=dYpe7VfmY8HwfqE720efjdbL4KjBJVY71SsO8uX3DiuSUER+o0opY8a2r1EoeKlxvkHf9f/A8JI+lmrb08eqgQFTdCfclr7Xc/nlIHro98KESP0uk6S+5zQAQs+2YmSUpzRF23knoGIqMRiyCFA/EtY6m86Kr9ZxmfHzbfXSjwFlQ4jrZYDig5hhbXp3vEx9Z+4drRTdN+Vk/ijn5yiy7Cb3lKCkP/xn7uzlmCO5++T0pcWme+z1tHOEFSWVI+cpQsKM/rBWaOk3TeK+7+kdqqGM3pHbOrSEIgDzU4tou8CaqPZM69vvlRS+l3G81XnoW0SWXIzxBN/dpAlHBXZOvg==
Received: from PA7P264CA0317.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:395::21)
 by AS2PR10MB7348.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:604::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:43:21 +0000
Received: from MAD0EPF000008C4.eurprd05.prod.outlook.com
 (2603:10a6:102:395:cafe::55) by PA7P264CA0317.outlook.office365.com
 (2603:10a6:102:395::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:43:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C4.mail.protection.outlook.com (10.167.241.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 10 Dec 2026 16:43:20 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:44:19 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:43:08 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:23 +0100
Subject: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the peripheral
 ID on STM32MP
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
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C4:EE_|AS2PR10MB7348:EE_
X-MS-Office365-Filtering-Correlation-Id: 39f40570-a9f7-436a-3564-08df56dcb324
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|3023799007|56012099006|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	4MWf40xZiSSGzs6DZKW54E45l/V1qSuCWahjf7dMNJlVxT+qz1qPyKj2NjkdofhjTENbTkKCk3Xrzr2mi2gsnSOMorGL6gtAJfhSLKTY7BHO/WApaSKIaRlPislkKGzXruY85SGZFrNagaw95UME+5AMIxC/Vjj+vbTyjP9AuAzp4+VUuTOfEuTJhp92GPc1UAA8EtLqiAkteDbS+3GVAgW1vf1CQnaMJFCvNHlaooQ8tEbo+0nbpNAc2whLCa8cywffcl7Ewy6C5Shnsn+zr6O/wcEN8CPkxkjQ0D7+iqPxizw2PeVFR1ntQCjyvMBQcOaXF2yMAQ1QVPKs5zZ4Uqh+reN7d3oa4UFDXZHgdQahC7FeGzSO96AMmu8PITfyS+hkBOv+bQ8lyyXJneiXiXuqBYvHI9z07GqrInxOgv8iIHh3s8lzAE2nPEVV+cN4m4Qcu8y4ugoxsc+FJDo2BsIEiWu7LA+/Fxo7Rzj+Z7CESTyQjIRvq5Vj1ewGY/v8NoZzi49nsZMivpMuroHJEdEO3HHC8BMHj7HZB519py4QO/acHzMAaXvoJ+84IOb66yviM8P7nuMv9cnMydNgr2xLzQOHsywj5hhfxsrKy6SATs3eKPfqMsMoDP89Ik6hRU9EUW8TLTchJ9+9qU1+y60RYJj+cSFucI9nGMfQDM0aNB9WE/GX2nkWcYYkv48Ra6PpxNlICI9jn+LXPh7wqQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oQQXQWgmbIGXinOmF3QEcXfTWCA2bewaGGHVqU5mkGHOsvLeUpaP8lt+wDMqp887zEBuZV25iPC8naBMf7lS2dB46DUz7vWB1WpHDagIbLe//7jhYpFZQEo/bIRlefbliXyUjhKi94Tzydukv5AXTZQFlMzACpOT8JK+YsgVab3qDi5pKhktXBdsibC2DbQ0sucUPoG1VWWF1NTc4zUeBlcqB8y1SflWrO0ROoSPbsVa2nLIeI4DFAcEvuu7j7oN32rDiL2NVZor5Whh/FS3JovWiFN6bO4RzAneEjNokiHJxg3z5EvzjDmXtTdiUPmPu5Y2pNJUmE/Ya9h95ad+6vxHNoqai1hjR3aq3Be0yBZVKm4sMyqogdypqIowSw5vceQUZaxmc0P5+7Ea0o8/4QAV1Tvx1XLtFF4FvL7NG2/TD4c2E0hENNSoAIn5u8r9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:43:20.7095
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 39f40570-a9f7-436a-3564-08df56dcb324
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C4.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7348

Without arm,primecell-periphid, AMBA tries to read the peripheral ID
from the controller register window. STM32MP1 and STM32MP2 need the ID
to be supplied explicitly. Require it for their SDMMC compatibles.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index f3188b9feee3..b4d675d2b0b0 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -19,6 +19,16 @@ description:
 allOf:
   - $ref: /schemas/arm/primecell.yaml#
   - $ref: mmc-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - st,stm32-sdmmc2
+              - st,stm32mp25-sdmmc2
+    then:
+      required:
+        - arm,primecell-periphid
 
 # We need a select here so we don't match all nodes with 'arm,primecell'
 select:

-- 
2.43.0

