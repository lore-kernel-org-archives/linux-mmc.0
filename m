Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834483;
	b=UGgu17WfBm7YqpIWqeihr7XjNcUfqYQHg9peArlesqp0a8AgElGCMPIIRf/Nlh95GiSh
	 Q6yByPhhBwxYRe2hPHYMwBg1QrjlvIqEaYdck1tciaXCPya2EtXegRRhqxnvZcu+nC9TZ
	 UnNDkV7+S2gelNbAIURttzkJklE8FA3rLTKPE/cj5yzyI57zs5sXFPcysLHKbd3HxUkJ2
	 bzb6PZJb94p5Rd76GfcoM8XHRRYmUPEIcgj82gqc+V5CfhCJVQJij+Pl6UYclLUfoYCpj
	 GDUYhFqsB80B1aU7yDSzNhfVpr4r3TUOJG0pofgoliUUq9vNXVi2AEE55W525jN1auw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834483;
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
	bh=ek7pd4KJbPTtmrhCDTj3vMKeR3hp5q4/I6aq2C28HGQ=;
	b=C3zRArvk5BzP7MCw/lErKdvs2XMXzBe1oKurwqhrWXGCc9i0BB4CyWLWFb4rFaWp6ueM
	 vJRwodV2mRFw9ZAvCXjMzxvxiJqvmxVOuJpfA5+MnQNj3kL3i2oIgiROFO7bfiN+Ry/zS
	 E/V053uJ101C9dK3EMjGDJa71uZemhNMRMbucbXNmvBgegXj1dfo4obStkOeHGNeR6z6Z
	 qlBWX3JD7h4bZKwhwkAdapKC6FHL1/Qva8IDNW3t25tCQSRiAR3ymaAW8ue1w0xCER/ML
	 X+h3SdLTN4t5HWtbalfV2NAROmxS+wvgYiLneJl2kbQEEz1l1B/Vs/c3CG06lVK+WnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="RLpVS/Mq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.61
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013061.outbound.protection.outlook.com [40.107.159.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46283606A697;
	Wed,  9 Dec 2026 16:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46283606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=RLpVS/Mq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CpgKPuqZQVMUvCRr1zePxJ9agzsqvUIU7RbxbsHB5CZxShUfwOMcCIQUPFpaBRrsKWgrqZow1VIBxJEProUyckRWYQA5syb8wg2uhHz5bw3mjiHCdNUag89OWROXHBiggfhYr9K0/+ZJloievrgC57SnRLefgVmY3pmEr2OfKh+u41kF7NZgqwykLeXpBtK6pSRaS5MISKbGL3ytyMS0svngcptKELr+NkUdBdCQBi4e83uyrwR6uZ/9Uvxmh+tUAK4B2YpRpsx4RmLxZd5OF9ZF/WMGiUNESBbmKZQxK6yb/ZxATjCpGqjStqPLDScNrzkvrruMVpVxi6Rpg/EksA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ek7pd4KJbPTtmrhCDTj3vMKeR3hp5q4/I6aq2C28HGQ=;
 b=Xd8lzWbXwG0R62/J4uGWZDQnvjXeZcv/m4fTSw6qW7ugPs3dpw7rErBUYqu5Z0I6E64nOc8sJVszQEwgavq48ECJytNxnHh5K9koi0A9Lscae0oFxdKga8nFMdMkazy45920gyT2quHtG2IUT8hWCVA9mfV2xGdEzd/ZsVn//TANLZE3nEEtl/ubV3Psnn/AUJBtFjCDMwS21cwyjpst8FVINwe6btWOiO7nl7OVcSJMwPj6++wFgJkUXmQhM7wqKKtdkUX5BWQTBnIs7/DbKFW6zs9yDXQ9X7MjpeGBa39oVml5864V5hHMzNwCGDOoYAMvW/XPw0KtwbAy1i5msg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ek7pd4KJbPTtmrhCDTj3vMKeR3hp5q4/I6aq2C28HGQ=;
 b=RLpVS/MqCfT0qa0sxH+TyNleWbnP4B08gwNfOx3CtIUjCfpUDj5fYVEUSdYcdaw/5ydFboeCKnAQq5mS3RB2GXmMA/ya5mZHQBab9FAc8NZTaK/kX3qsO/KayJF9yuREexv602kyz+ebZ41zpFam3YLdo48y1qE+4ADapGxEEYWrjfU9mXw4RgD7A5AP3gc3s5H1Vo0JIgjHtQytEGsW6g5yBJOyuceYfQMjY8OwLy1GX8K2XVnnplIs2fW/FWZdvXHlOajZUgFgx/TWGPFcny94uqeNSXhWC/vOz3wcOCSUwL+HvFJeqNIbEWYMWQGulEinQ+yedbW1fnpC1xh+Qw==
Received: from DU2PR04CA0048.eurprd04.prod.outlook.com (2603:10a6:10:234::23)
 by PAXPR10MB7632.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:28c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:41:17 +0000
Received: from DU2PEPF00028D0A.eurprd03.prod.outlook.com
 (2603:10a6:10:234:cafe::19) by DU2PR04CA0048.outlook.office365.com
 (2603:10a6:10:234::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:41:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D0A.mail.protection.outlook.com (10.167.242.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:41:16 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:42:08 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:40:57 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Wed, 9 Dec 2026 17:36:28 +0100
Subject: [PATCH v2 2/6] dt-bindings: mmc: mmci: Add STM32MP21 compatible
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
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-2-590a8679074c@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D0A:EE_|PAXPR10MB7632:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c60ee1f-e136-422f-e38b-08df56133edc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|36860700016|82310400026|23010399003|56012099006|10067099003|261026121527099003|261021135927099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	yvtnJeQ0V0lkn/0dIEoPJl0axQ4ja3cVR5pfdVSJpjBVsc6JC7EjY5MNor8w5TQX/wP3jEevIvEQPgAMGX8YdA9X+6zOPwv6RF277ODKhGwsHP/dw/lPheDjjvwcb/vLdkZ/RvilZI7pIYV6LU5o+Yz9Hc86bxZqVAzApEPEPnmiyf4b+YQI5YXjgdO33OP27gwaiXKtMAFm4M4c1m4KORa8eKahZAu2DME82R3yU9X5EhkKyeXCB9PmukCyOIjA8r6dGUbQrqorLU4eVX9tEZmdYeEOR9z+/GgH13Moz/rUtvwhu7y1omX8UjOB/tDLFJwcKZCutc3S2LMKQV6IfJ9fVFdEBHN9RV1TGKUre/FUWokTimBm23h5LOFLFYDUxNY3N9nvHeQ2lplNe9U5RIxuBUC8n57KVJHaV+gsJenZdhXJlnmvgsqD6x2Zh0IBK6kxRk9S+PxX1Z3m+zyKSDzFzo2vuKNG/0l4ikJAlj0UJcbIHzELCBOvFCEiSBViF1x7zQZsQSvtuO+tRHLUE4WISDpF5+/kcvZ8y6jK/Zn3LTr7Gmllr+wb0J8PMgWBcQudVpbrWhh7vR6pM2bOz3Ll+7MhAOfu78+96ATRrOAqbxd4Kyd2qv9IOpP7Tc/B6xHVrsep+uX4ttg9xUQr22/qI5CiAeocy6US5jJycUOyLvjFbe+WUS3jiQYijqAqFuPsGaNtbsIzIf30istsUA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(36860700016)(82310400026)(23010399003)(56012099006)(10067099003)(261026121527099003)(261021135927099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3oMTXKVnmfJQ0dpUdfaTSxXQCfQyGMcXM9buZElbGBeHTFTZ4n/M0N2tps91wjBOGbMnj2/V5evRNCDkvySUUkKAkAZRox3aA45QZFRbZXNXbJ7+i4ByB0yKsa7c55NUPxiirqt1n9lcK9wn8BSWic5vGbdDtgOLYk3aZ/EsbCkH7yZn0tKroAkQYeiMUq5wo79nEs0v0rTa54DK5bMG5m8h8yvAFuR7J9P61lUOi3XEhUmWMvd5/sMiWlvhnCsZolsfzbMhg4pAndA4teEAUKGGab9Vrxp96LVKL93kUFbOCy/UWb2PHsOYz1OAztOqagIcxEBHPZZ/IgElWeM1n75AuaF7FIhspAqiNTrc8Ejm+A/eNUMGWmVCwIz9yvAnmeA+UlWp069HYMeffA+WDrMN5Mdy4Fp8I37XAyYuAHK0tV53fSFnLOGTGGOCur8I
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:41:16.7836
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c60ee1f-e136-422f-e38b-08df56133edc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0A.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB7632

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

Also describe the two "reg" entries.

Require arm,primecell-periphid for STM32MP1 and STM32MP2 variants,
which need an explicit peripheral ID for AMBA discovery. STM32MP21
inherits this requirement through its STM32MP25 fallback compatible.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 .../devicetree/bindings/mmc/arm,pl18x.yaml         | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index f3188b9feee3..fe4686cf8f5a 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -19,6 +19,25 @@ description:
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
@@ -60,6 +79,12 @@ properties:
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
@@ -89,9 +114,15 @@ properties:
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

