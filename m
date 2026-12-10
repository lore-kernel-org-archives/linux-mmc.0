Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920955;
	b=eL3X6Vmc3AP+yjn1nViOUZNPpslsjNU2bbWUN/ArffWOTBKRnJoT9tji1Yp8RM95+YoB
	 ErOWow8vHM4z7DNj9xM1j8ezd5j25CJGVvHEEpMUcsPTUZaC4YLjutzqbREwib45bcyEc
	 W8K5om291EqbI3KN0OEhH/vb/qQR7bpZt7OZKj96oLEUtEIdmJCy4kD9sFPgtkRu4N0Xo
	 RC3wcIhqMqMPG6uVb9+94RrK5cVk8+5Lwn5O1Bd5WN7qUhkUVF2MQt2SRKN/hpjFQPNAD
	 8DsfNkttqqvtStX2lxrqsQagFKTWQQ/ZM4ltIphfwq9WwsU1nEctdFNQHqI53i9d8Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920955;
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
	bh=gGWeO9Q2DkA/y7miMpvDVqAv79eBCc2zQh4rx8WpOfM=;
	b=BqQjLXVZV6yMorCfsi8HAQSMwg9s1QdqBBwuPm57G22GXTqW8zA4fHn+s9PNYQr2NgHT
	 u35t+OUvTNAenKbxiyBBvUYIrMeqQFUEJtAF8bKzuh8r2mOAryIlEiZgCjdM7aQNPkTn9
	 qSjqIBg1NrikWJzrnvCdAxUpl4QtDoZ8yBmKqLNHuuut+Y+A54/UR0vEPs1Q0F6gYHQ63
	 lbGKzp4Fa5CFxDU8G7nE95VQ39O9OM4zcuv2VOZy1C/VRHin1uTtv0R9y2nBUkABTRQ4p
	 M9XGhEojIxtSwIOSfZLI8pgrLK8VRJwPBrlRqOaiu6pN8IXs8HjFgADdDXDWBFR4pBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=i1lzXf8v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.69
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013069.outbound.protection.outlook.com [52.101.72.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D9A606A31A;
	Thu, 10 Dec 2026 16:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=i1lzXf8v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CGX4SHhXOl57ZZDLPQgVeNbf4rL44g5UHwm3nXaZnaQlKafyct7pI6fj1oNOy9prb/N3AML+f5LX9a0qZF4BeiAxQcEbUuWS7fB5VX92YfYtDNQqXiF9bKx/0ubutqZ5Wie9WVra560VROOkcfceOHhxU5nI0A4+qxGyyAhklmqa11YcLRdsesRhNcyI53JSG0ysNV7dNJB4xbtNrIgiwQeLvVBRx+E+PN8m+/hyYuegmmCxKGorxpW6wlkBPgoKbVTrWCCXgyY8mwrOSTVl8uy5qnjVOkmWXgjEv1ydOkL90pZEamGN1gREtSUql5+kvvnk6coo21nhOVyIr8umLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gGWeO9Q2DkA/y7miMpvDVqAv79eBCc2zQh4rx8WpOfM=;
 b=NEFpsdgV4Q2qK7GbXDlc9lQJ0RoYhGLt3iU7pJjkIlPDGXcgH3ziJnlhcfta8IuSd+QwAFoIlXLbj0r3F0DNP5+309pKEbSJLlQINuuDVrH90LgNSNEn2E/Bed2c9AtEFoVKDKfmu1DN2ksD29kBSNPjIYEXceF2xbplLGA0enXU6WC44YM9DlutqilFHNkKJcYXEBfnMjsysGvxVzqWK1xq0VsRM1hLF5ZiqAqGh6YLtfQUpBm/WbkeR/zETZn6OP5TPpLYxikEshCL/N4c524g6Db/8IDsBoXVvfPdKlESsPSKLPb9TxDpGZUniww5SiIK8Ph0QMiSc11EGocunA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gGWeO9Q2DkA/y7miMpvDVqAv79eBCc2zQh4rx8WpOfM=;
 b=i1lzXf8vnzBGwq1k2buAtH1zqWDuc5pqkPJaeLxb6WXQH7KfSeF1GyCt7EWepSsagf1SWFa78UF2gXJbVGXnnX1hO1vmx5f0/JCWAPL/gcjW7aKFMTx13b4Y/tu/F0Zr3/iSLYXkgmsWZ/UctbRENZD7krGQEVQorFyiq0bFfe4ySQgi/10Yiie5EopXLv2riIGkV6qn3OD2nISBYo2IDcSVDHdSVle0yunvBb0gg3ehhAFmyeFpLrSczqEb4TLfRUgnJrHFH1bpI+QjvYRL85CVmBHzYxRaSeUG2gs6UykcP7wq+M9rALJVAmJOezqEt87Ftbnaqqw099zxNynVQw==
Received: from PAZP264CA0213.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:237::19)
 by PA4PR10MB5585.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:273::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Thu, 10 Dec
 2026 16:42:30 +0000
Received: from MAD0EPF000008C7.eurprd05.prod.outlook.com
 (2603:10a6:102:237:cafe::67) by PAZP264CA0213.outlook.office365.com
 (2603:10a6:102:237::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:42:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C7.mail.protection.outlook.com (10.167.241.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 16:42:30 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:43:40 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:42:29 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:22 +0100
Subject: [PATCH v3 1/7] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell reg
 size requirement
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
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C7:EE_|PA4PR10MB5585:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c97f65f-8b1d-4149-beae-08df56dc94fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	dM66OkCdGfAHdlsTKltUvragjd0CROjRWHEGJwK0l1KB+r47cSeutTOKLF7XrOFXKrPu0ujT2m+P0JNybh7Wrz5uUEp2uu4RmpiHF8dgOIMjzwJioa9XkP7bPtorgn/RxMgh2IY4JVcUHVcwa4TbzhA00/LA2OISX304/WKvojJJbCRaoh3K/DNOnpfb07Y2rGlE6QnaJM5WdGrdspvWMbXOo6dBYneyK+sEbPf+UoAMdk494yml9wOZVGGZUZfmpaybnsj7XHhX9VxsqKYJlFwEZgIawRQ08mS2/YG7JRcDTHBNxzXBG02B1nDw5qGlUyO8fos58zJSuvnYOFZwAF45+Q9lzoc/QphBFm7LFqqbGjglLVqWXv6OoheALNuJiB6yL5oSMmQe1SPY30WOkoubOrV56wxOn5NDNfi9VZ3wF++6gyc1JG7xmZmDUZ89S7NwX4bokJiX89yqKWmSKJtQRqQgFmKg1kMXouJZcMleEvlwZ8fgn4CH9Fjqr0eGe7rFGKir2XcF0OW8DCZMz+Ixw2i68udhvjNhqLEFGQrKYGOCWESYX6g0+J02Nb57Qf/amDA8Zyjd5WoLfmu8yNxa/atvE12E7hfVbkPLNxuEhACjUIIbEwjkbA927fY4akEnS1510erx0KkUiVv+RyODmvYR6qdl27qq4/3GPjwl0Dl7JwwscVdIzN359zZbpfvG5XF50lMDntuRKFCQfg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bSihyvsNHR/c/ELnoXaVjXSXL0D1NO8w2QzVz4PLNOhMupgH8SkuvdDeaDNut+amv7kDpC9wLC43yXJkUr2CYYdCtNf/iJalaG8On1l7uz3As9dxLxTfHQyZ83m8533mRUmjUXj1r9WLEMdi67ip87HZbegKFbn/kilhfidsRlMQuyUqYut0+h/QaEKW21c+aDorbIAtp7WVIcw2aqFISFexMvJ3qXO7WeNsSkb7MGgKIhDyq2SFXtLJRHObUnD3D2N9fO/1Eh9a2r94VdmCGyt5bcePzd3FkmIkUsNINqJl9yMo04A6erH0RJfWzIm6GUtBMWXB4PpIzLqWWqaRArJ/64/Vd17+FNP9r89nPBaOuKrmelgl7rHRKeN19V0WlDTTajLEePImsPdRyWarHvp1QOj4X51qI6tR0itXbC8Z6j3AQnMdD7wUoxedL8Md
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:42:30.1326
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c97f65f-8b1d-4149-beae-08df56dc94fe
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C7.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR10MB5585

The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
devices supply arm,primecell-periphid, so the AMBA bus does not need to
read the PrimeCell ID registers.

Remove the fixed 4 KiB size requirement from the PL18x reg description.
The ID-register discovery behavior is common to PrimeCell peripherals
and does not need to be described in this peripheral-specific binding.
Keep only the MMCI-specific register-window information.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index 8d62be4355a0..f3188b9feee3 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -89,10 +89,9 @@ properties:
     maxItems: 1
 
   reg:
-    description: the MMIO memory window must be exactly 4KB (0x1000) and the
-      layout should provide the PrimeCell ID registers so that the device can
-      be discovered. On ST Micro variants, a second register window may be
-      defined if a delay block is present and used for tuning.
+    description:
+      The MMCI controller registers. On ST Micro variants, a second register
+      window may be defined if a delay block is present and used for tuning.
 
   interrupts:
     description: The first interrupt is the command interrupt and corresponds

-- 
2.43.0

