Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834428;
	b=UHWZ6J9rIv4fS/ujiz1vheuvSti66VU1vkqkPl3FSOKWyrltNKHoGBfJS9EGhJ+XVAS3
	 vPs6uC9zM4rcH6gHCU7CjuBUHakP7F2EsXWVpxt7O0SlVuohH0+c4GfEFiAnecsU5Dh4f
	 edHGljC70B93O+gFiXUetBvgMDXM6j9JWN0z3MHCjZPPWKe+UwCmCtHnHM5vloYTrKrFj
	 BB8aOI9yz9hdmEObxxcEK4mrpNkQH/aY2dGj8TySxMi+KBSrzn5CRixPj0G7Qd6f+pT7z
	 dLu6paQ4MLRJMY2dGVp32NisN9EmYwvYA+cXTwmartSHPMffby7tsblvI3ZAmmGemBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834428;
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
	b=NBSB2L02r0wpOCK97/JI6HJytBWz+z/R0EBQQRUsEBuLDwlFkHueqDEzQTm6cDS3Fur9
	 rWL/6d6G7Yn/chjSyDa+otcpWomOpzvFSNV615VJRDhjd7AAa46eRi+mORMueNbmyvLLN
	 jjhUUfltsESqfCuFIzxQNDYYUKCQl7inFvoBz0IaYMjc9RcI+sIxPv4cRdIPVd3yKKl5Z
	 t8LdCpvJtR2Ct2joP3/jU1G8OEgjLN+DW1C4IHp5iwYYa1lu97ip8UO78PMIMj0Z2QMZm
	 eNyspauLRhCjFBLreiMVfnWoSM2SYvbRotSV7cj9CLvsaEfWJNDZXV48Xl+6s4VRYcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=L9DyW8XO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.31
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013031.outbound.protection.outlook.com [52.101.72.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87492606A32D;
	Wed,  9 Dec 2026 16:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87492606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=L9DyW8XO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a/XAx9T6ktRKelISWVfw6tygK8W3dnHLaggcdbBpFixVWwM7EAAyJXAfZSix1cDxvSc3xOnnDUzOhLUJsTaJM1/sSftRWJULE/XBf7Hr/1VAvcl0zvCesk5T/tRTpQHoUy0H7MeuO26CLSYBTnN7Kbno841snGfRcxXQxrfseAP5blpq1cUYX8Bf2oztpjTHM7kvd/tnUIE/JYUPO6lHU7hk+vhYdpgL3rlrJHtW8I2v6ml2LDZBolQTa4kDV33YZb6Fw4Dg9/cy7mI7ezYBNYP2rlivMHgsuu3kk0zLxLtEW6Dy8UK+n+oaPBjHN6/7O527PAKVsUgNqBWRT1nJCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gGWeO9Q2DkA/y7miMpvDVqAv79eBCc2zQh4rx8WpOfM=;
 b=NUsFdRgkXw6zj4dPHyUHEeBFlqfKH/4tozvy0L9LLQYFF6bf1WwR1eoj3qFh0LbAihqPyb92mQ0uPQOrXp51FWpqq39T2OVtitMbQk48+kBXQSTRvJJDue8gqva9CU4hHzZgGrouQPg7dZxJk4/dke4kubaie5n4B8HC0wExknxEcQFXORBod4dU8I4b8zezDvS4ZNQeWeqNTDZNwpmnmgM65zVubMc7eDbLVDVTkU8MOcvjxfJhJ3igHJdsXsfMQhnpJCkxrp3/19WsQ3RISxs3CfQE4/XECBWV/TPAj1sQGZDQ1o/PnZL4bDuY9epdj6CMopDZKgcOzBYUgSIyeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gGWeO9Q2DkA/y7miMpvDVqAv79eBCc2zQh4rx8WpOfM=;
 b=L9DyW8XOlU78c8cZmrw07icJ0YLBO7rL1WaNQlVll5Fzt5No2GEbo4b8dtiJkN5IalirrHOr2rzqp9+NwYfCP46zlMVLQ96qFiQ0jB99oQV4wqAn26T+EV8V+/QjQT+k1wVyKKBUyD44LV3txHJXi0YASn1uufvx2fIDC0aA3iXQDvqns0UVIwtdMfHyVHPaL71im/sU/xd4JQ+bfPZqnn6HJLKR9RNcg0e8TGxZ9rK/kaefVFNgDyy+ws5iQtMPEu9vlit4n0/8cA1a29JliNX1HB9O8/y6emV54aoWOiuFZ1CrF27AZObfrVxNXY4y8VGEyGN7txaTrrIVhN4EPw==
Received: from DU2PR04CA0220.eurprd04.prod.outlook.com (2603:10a6:10:2b1::15)
 by FRWPR10MB9254.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:179::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Wed, 9 Dec 2026
 16:40:23 +0000
Received: from DU2PEPF00028D08.eurprd03.prod.outlook.com
 (2603:10a6:10:2b1:cafe::34) by DU2PR04CA0220.outlook.office365.com
 (2603:10a6:10:2b1::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:40:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D08.mail.protection.outlook.com (10.167.242.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:40:22 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:41:19 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:40:08 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Wed, 9 Dec 2026 17:36:27 +0100
Subject: [PATCH v2 1/6] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell reg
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
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-1-590a8679074c@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D08:EE_|FRWPR10MB9254:EE_
X-MS-Office365-Filtering-Correlation-Id: 324d79a9-5434-48c3-036e-08df56131eb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	J95XkZ5JNE5Io3zIF65d+Q3FlLonv35Q/kY9Ssy7k/a0NbGGYaUCK6UQHuITE8aLjCombg56vIJRkRun2AV703HqzqdfRbfLoo+5HeHq813ua1HA8r2ZFB4oajGiGt0N/c000R/BM6kigfwysKLp7qVcGHlhLCpG+8uajjop5/yWLf0sASxGyL+0cs4EtCgCqVypcibWVIGjGghHvqqTenou+YCqPuYIfvl4s1GJRGFX8ywqrSossSz0aMGFb8rVgXYHbwI9oOee6j9sUnjGjSaEAV6P6syH8x6tQjp7oVS6/A9xWlXF2NPRsErRgyq96yShJrkLVjWY4xWOPqrxn98rtj1JRXjrQoogY4tgSDA5kjCgQlC/D1/S3tpxxb9smQMdmXtOMMfCTbKDzkTPehccHF1ApsAbmdNvEj76SsKNFIgNyxNOp/e8Ubua/oUJtodXqjNlZ2OyPU3c++eVlyjPdrzkQJKhoNS0gjDNd4Yt8iY5pe7C3lZ8W/izmskUifNdvq+43EhCeV3ji+CHZdCJi4k7XAmOjpzM5m8ODZuQtd2vmi4TAjwTczYUGjU6QOdmAht7XbmquM4P0N5F9cw7Vz9IgtXZk8WBOvRpxr5dfjzWIpQie1pGriE13R96c5VTfiMbj3L2XpG1XADnTkiOc5xdSe+7ymrIxxzQRHdeX2pAHlt9LIennPmyas9xYUY2JfXaa6Z/PFKxJ55wzA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qY4Jbxkf3kLvytE75wafoZb9GTi509mI2tebWykz4qE6aQcgCIpxTNmxDELIq3M02ezvlhe+mwqorWCwkoLNb1n+Yn+GGKd+bqlNGbC95sNPsggsl+iU8QJonFW9WMpVzRbNR4UKuE4gaVWcWbftU9iMBr9aZBfmZhWi33MEDVz/L+5OBdcwaGk/rhNm25HRPZo77G3P1xE1Bn2sBDzYAm9+A8SmtZsBMUsre4FMs9aMye3Wp6SKkQ+Dt6/E6Z9IEacO/DDwa4nadWBDbBzBQXYMNnF4Hou82ucN5Xf5kqordi9Bgka2MaLDrwyJrN7EKm5j3Liuw1OV2YM+30bP/MWzNfelSe/OAcXN1xevC5JTcEN+oJA3qRIudfg+0BpzD4KNIj+F1oWd8rK7z+SaqIeD/qZ6QRexfqzx50G2p1KlHk50iMuDs6v1kSZOYqYp
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:40:22.8033
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 324d79a9-5434-48c3-036e-08df56131eb2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D08.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9254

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

