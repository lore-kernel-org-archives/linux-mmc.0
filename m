Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796921051;
	b=uHeHzI+pJ/q6CcjueS5Nyd323MX4S59DJlr34kI/GEs6QxKYlIYawDj7dUlylafTOEW6
	 BJN8iZGW566RG0cFKUL5PZeFUx4gMQfC22vAXO3Dco/QvynJKQeQng7lfYg9FJj/7xDEo
	 8iVLkG4/yPfrSv6xdi072XKnHarFbikIbKycVqvWZzvf185LGB0XedDroEtZFn+g/Cgho
	 cRqJlsONFO4wDkjPz6X3gBT0AdFojw2wj9J6phoeINzbcX/ns4o21pUWvlWMQKjM9TATC
	 JlIsTA5WOE8zjqrSDTUgS4ovi7bJK3dSfnWjfS09i9iDCMU6ZVlHUJJv8unOZJ7m/+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921051;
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
	bh=FZgV25dH14hhG1JgE2UC/pm5l6Hmn5yF+ZFSiL/OJdM=;
	b=wVjyA7JqOi0Vg8fx6LnaIsP9uXcRcLjtXRmqur/64Bgq9oxhSoclL9tPu+chg8AWxagi
	 R0JCgxyitcuds4N2DWz2f5UWzpugDmhjJrBk7o4khNf0iknndi3U2OHr/oI1vKTZL7T1b
	 7aCQn4jMkSzspSb7aro18xZdjXUXNP7IV6oQPw9kBosG2buxIh+LLYYXShpc5sKR4EFvZ
	 Flw7Rs8/eRGiVCQtEYjylSQl2VYfb9CkH8GKqK5wZD9WkT5niOH7SSBOzjT57UFtS/lUH
	 v82l3ZF1rTQJqJbcx1aYkNzys749AjCabwjfL7kl4f41yFmTLd42T8aeLuMW5xlMa7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TYuJjg0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.29
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010029.outbound.protection.outlook.com [52.101.69.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7C0606A31A;
	Thu, 10 Dec 2026 16:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TYuJjg0L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9J8diaVzvq15ycD028dbU3TxTe3DYp6csro3g16XCGuXbmLCuzvAGSSJ6RgwEWEWV0oWMTMOGeSy279TnGuFL9RpvOv6kkAJSABnhbza/gO8H0cS53kmufcD8WAwAbVxNoDJOWXS+MKqwLPWbdHwK14FqWhcEEDB/oXI3RA0w10ANjkMolR7kKX/oLXwJ81XYDN4KG2JkNgJd5pI6NqifS5e3ECR0x2tUWelnj4FTb2A/AsO/E0bFRpqlGjlP4UofTBywgHpT/Ri90kYOZLL6fSBjmXzj9az7oO/ffBWZe05BlZ3HnlaRCnN47iJ7AqziEo+S5fRVuhsOn1SRnZjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FZgV25dH14hhG1JgE2UC/pm5l6Hmn5yF+ZFSiL/OJdM=;
 b=jacwHZDUsFIXFToU04J4ZbcWexR2Xb0XAIYMqgtJljK/5MYtl1K0Yezp9f3jtz2MjObXrFYiRi3KA6VpAsyhMa5M7o+pj76EMt2+cUHSf+VxPAyXELYEg3hV1qcB3YYqwpVNKp9LtSZuONDkBLaJZkQjqs0AmSmSGHjdE1neaa06uN8FyuQSCfgSmMuYHfGuXpsq9C3lmSEQMRq1HGVB9TrD5CyKgazza9Ry1m60CatV8bEeNRlVRjDBnsKYLYHAi5KVQJF6JEpiqD0v89JtpIWHp1bj4WTVEprrS4jmAsgCYstmLcFldmAS0Ln2OL2oJtWd6zETEESyNA5UyuRRlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FZgV25dH14hhG1JgE2UC/pm5l6Hmn5yF+ZFSiL/OJdM=;
 b=TYuJjg0LoNjQYMYPAu7OWi5Bm3CwWMOxRhqukAC3iTnVPh2khDflrFUG5CiF50dJ6SRINdygEIkpJ0pGLdd0St1Tl7jEPCaLYpgTBTDYHtgMFr0/bEKewtTi7wxuiRZB8a95cUT5LMzBk5BaPsESgXdJr4C0iCsh+aVv7RwZ+6NrErqza2WNE0ioBtL/8Kpp447cTmJf4cAC+ORL9iEp7ApTfIsMTNDxada+CeQk7XmX5RhmhEhF9/g+F5kNA9A+A64Q/3E0EF8pG+bmczb55gUpxaNJuQvJZuNI3omAOctWlCw7sm4NFreWJ2vKy/e7F2Y2fcnI2eGHthclImEu6g==
Received: from DU7PR01CA0023.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::20) by AM8PR10MB4098.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1ca::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Thu, 10 Dec
 2026 16:44:04 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:10:50f:cafe::70) by DU7PR01CA0023.outlook.office365.com
 (2603:10a6:10:50f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 16:44:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 16:44:04 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:44:53 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:43:41 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Thu, 10 Dec 2026 17:39:24 +0100
Subject: [PATCH v3 3/7] dt-bindings: mmc: mmci: Add STM32MP21 compatible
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
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-3-025f882cf760@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C2:EE_|AM8PR10MB4098:EE_
X-MS-Office365-Filtering-Correlation-Id: 36c404fe-9ecc-4147-b82e-08df56dccd1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|36860700016|7416014|23010399003|56012099006|11063799006|261009223027099003|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	pEPDkL+DhfVB1abeWpjoTN402lN6p+16mWolKos7IbkAJkBV7mEalRNSoJpOPFm14vdKHYaxec+InF5W2c5vrj5krM2KgMwSb0D7qjAyFA+qqinUmkR9RYpGOWVC4o+s8jvZ4+c4TzxRe/jCnkaU//HT/Zzxe2acTKAbtGeCf2oB9Z5AzJmYJXaO4kXFgV2KsoOYf8rVEX+T4BE9GNJuzGGfYIPJ5UOUwPOLt0mZWJpCzE3khpS87k3h5z2a7c0PWprJLFWbWpN1hJJNkR421QUXALQIT3Qn57J7ISqUWj7e5jGpdREiqaPHJPrtysY0fD/yjus9rJnDjgHCibBy25KMHllqo6cZW05yIwT9z2aL4wGL1bHiOv1mFIFa/KZwAod1f+bgL8I5auTdLl4X7ueXsE7F3zqUS7NOtqTMz48N+42QRMMvXDoLZPRNyk2kb/rFrUqvLsSiXbj7CWsLbvGWTBsMI4UDRpkMRrbKxqtnVvEq9egTpcvNrExHz47SIAATyyZTyNIFU4G6eYyUPlsWzUzWjWzqFeFcSVek4SjK61CA9h9vWPMD+Lb4CowrsC3iA6uIeaD7wK1WQIl9zel0CYAj41vXm2k+4ckz2/8rYgsyAQKRnOPnsnM6ZrkDedEXq//eHR9K9ZPRkAdIHr/Qz6HH0hrH9c0awfwLvfIGN5YWAoL8FiCuH1FGHMmdCkxWisgv8Tu8fQn2lMAnjg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(7416014)(23010399003)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YJw+zqNXnmLZPRJRBgo5O3LFhBjTGodF+atZzjfvbFUYAJl3ZLeHTxnvrKkPOmBVBy0UqgtJWdyPob9NxBHeNCtXYRZTNpnt5op1pg465WVQThvt3Lvdrw15kkuZeM9YsPHEXbdbYs/HxI5B6J8Nuz3FVZnmQerhqYc3JFEHjM+1rDmY1y+KkqSVARDObvH6sPy5D0tcN2SDSfglCZ6ERsE9xIvwEXUUFtJa9o17F8dFCLbdbyI3uN++0+I6m+zRQhCHPdsft9INhv3rgwS0ipWNofAz4I5g4HZuo4YyHCe+Fk5uv7FNkYm2a7usvkAAce99y4Jt7+nT0nwm1EkP7QkpJCmapcRuK8/W3PDTKmYk1BktD6TYGcTK7ABViD7rJ0hZq3yWtDMlku+JLI5/A6Kn5tym/l6hXmP3K1lHnpJk3CWkExgNiHbdLky0zc1K
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:44:04.2810
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 36c404fe-9ecc-4147-b82e-08df56dccd1c
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR10MB4098

The SDMMC block found on STM32MP21 is the same as the STM32MP25 one, but
its SYSCFG area additionally embeds an address remapping register (ARCR).

On STM32MP21, the DDR starts at 0x80000000 while the SDMMC only issues
32-bit addresses. With ARCR enabled, the SDMMC addresses are relative to
the beginning of the DDR, so that the whole 4 GB of the DDR can be
reached. That offset is described by the dma-ranges of the STM32MP21 SoC
bus.

Add a dedicated st,stm32mp21-sdmmc2 compatible to identify the presence
of ARCR, falling back on st,stm32mp25-sdmmc2 as the rest of the IP is
the same.

ARCR is part of the second "reg" range, along with the delay block
registers, at offset 0xc. As ARCR is always present on STM32MP21, that
range is required there, whether or not the remapping is used, and must
be at least 0x10 bytes long to cover ARCR.

Only the STM32 SDMMC variants have a second range, so limit the other
PL18x controllers to a single one.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 .../devicetree/bindings/mmc/arm,pl18x.yaml         | 31 +++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index b4d675d2b0b0..c49f6ba0dc35 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -29,6 +29,19 @@ allOf:
     then:
       required:
         - arm,primecell-periphid
+    else:
+      properties:
+        reg:
+          maxItems: 1
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: st,stm32mp21-sdmmc2
+    then:
+      properties:
+        reg:
+          minItems: 2
 
 # We need a select here so we don't match all nodes with 'arm,primecell'
 select:
@@ -70,6 +83,12 @@ properties:
               - st,stm32mp25-sdmmc2
           - const: arm,pl18x
           - const: arm,primecell
+      - description: Entries for STMicroelectronics STM32MP21 variant of PL18x.
+        items:
+          - const: st,stm32mp21-sdmmc2
+          - const: st,stm32mp25-sdmmc2
+          - const: arm,pl18x
+          - const: arm,primecell
 
   clocks:
     description: One or two clocks, the "apb_pclk" and the "MCLK"
@@ -99,9 +118,15 @@ properties:
     maxItems: 1
 
   reg:
-    description:
-      The MMCI controller registers. On ST Micro variants, a second register
-      window may be defined if a delay block is present and used for tuning.
+    items:
+      - description:
+          The MMCI controller registers.
+      - description:
+          Delay block registers, or SYSCFG area dedicated to the instance
+          embedding them and, on STM32MP21, the address remapping register.
+          On STM32MP21, it must be at least 0x10 bytes long to cover the
+          address remapping register. ST Micro variants only.
+    minItems: 1
 
   interrupts:
     description: The first interrupt is the command interrupt and corresponds

-- 
2.43.0

