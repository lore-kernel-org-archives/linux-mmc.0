Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141998;
	b=S+ZJ4cgnM3T+VcFsGnHOo+0K9wuBBfkgHgaR4kLRzSVhdIEWsco5ECCcDP+dExhO3Had
	 5f4/EvEQ1Gt0CyaxbR3EqVBkgOAZQLexXyXDIRSTpt70Yf1O8YVKoD6LGCTJ2QhlEVITE
	 BRS0dqApsXF2ZH0N7BqosxZZF8GPbX8rWEFG1VdW2z7TVolGLinpC5ZafzgSJalfLGORl
	 iV3XLSEEIobkduekq6RlLLGtKu/lJV0BF+CJVCsnOtrSRSbeVD8xDS65AU1XXZSPStKpD
	 +qUxaRc023vXPwCKKZcq3/jA44fTDPjVwNE3dJNjsVyBguYA1VPCKDglDaBiS5UbJ+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141998;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=TSxsJnjq0o+CeO6bi3gEOBXKeuUd3slNu4fPiIKhZoY=;
	b=5X64hmzoXFGCygKXxFJp/0HHRyQDAoJ31swP83rynDiY20Nv/uLokqog2ICxLj/CpDZ7
	 7dVcfNS8IHjiDl/IXOUPrUYI++tQyJV5joNe2AdQ3w9SvEbGaehRffbm1cD5TR+gFSebc
	 V+zLW031R0KYuwd8FIyCSWVJUECoGAlb/se/dPO7aABKb6kZKOY8MvoB+wZmYbRHgKLnt
	 +q675hM98wSFHh2M16cFPHzIzc+H9BEc6WahlvsR//nqmovRuNCNNNGCmMZtPrVUXvzxc
	 T+WdPPG8iKMzUOVWmJJ+J5gHz1cspM0xEo0Tr5k62hiB250OCmt5b2iVhoLUsEqXiUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bIf55BmV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.6
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011006.outbound.protection.outlook.com [52.101.70.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F16606E60C;
	Tue,  1 Dec 2026 16:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F16606E60C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=bIf55BmV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qYqxuk8yoxhs9f2ZPLWvdNwtGyh9PY9kp5ROr/45JioQFvb7XQpMMqhd4M6MZUg7920Snl69uBLc+udxyWHeUX9tDzv5KzhGUMzJFIVHB50NbBJpKDyzTXkrfX9nwNgKl0MRYwGK9E4TJbljCeY01zGwkEEFdP2fbpEXbzeS8c7hWMgTQWO9QUXSKV53G0M9em8g4fadiSRxVEO44IVWsqt8Rg+1PH5q+S1ZPietXZgGPUsfys+XbvJFMMPZXU5Q6c1XR32WNmBGDPnY2ydbBqWAdweDEBZ+I26zWIiQ317wt9O2yZw584AUS3Sn4DTO6UJ+jdFlADyK8Tdy0tOlGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TSxsJnjq0o+CeO6bi3gEOBXKeuUd3slNu4fPiIKhZoY=;
 b=q99BAAPFC5vtLl8UJB099RPH7aJBJsuhMC0F5KhJMpisXdiUowS4qYvHrlVTRjMczWZFeJUDV2LltZx3LRvYDkiqsDmLTE/Is7jEl2Q7D5G206p10enAoi+XSqe58gj47NIday8Y84fUU1xmu03xAzUfMvJHZBmXWp+oZmjgIwxPsrDbPydXrY4S8wc8Tj4fgfG0trz5LDoQ17Y3RaqQdqtbdZ5LgNV9NTHiAilsT7+A5BuP8u/CT4snelt4wrW83xGaHuS5qUaPjhfqTC4ltAtowq4uKq3N0ylo9mw1qQvnJMT7vgXU6bYy1bzV8OABjG4NBZRYzo1Eb8aZ/sgoaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TSxsJnjq0o+CeO6bi3gEOBXKeuUd3slNu4fPiIKhZoY=;
 b=bIf55BmVZih9z0NmexKHcFgS3FNYshePZ18Avp3J0R28aFWgqz7YRvWPaa3M3wXodJ6TqrNDDD0BPzxRk4MhyBQdi/rwmjbsjuX7yluWcCBqc5oXuuQZ15+XfirUMQ49BKwTs8mmxVqUCQog/mIPyj2zSSRBznmvWwJcMMeyBrUaEKgD8yoKlE+ITxYxTcQMsV75WkELlK2qPVDUo8vul55hdPwXvnpa1IH5b0Py4k27eCsmqWCxo9B18l+DryffTZUFQp56l6pZDwXOPMFp7ecHqvPP1OYBgl0lBErR5TJv/vR6Rn3nlwFTnq1FTMM7vbsAvwdhOGf99NyVjoKQkw==
Received: from MA3P292CA0043.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:46::17)
 by PA1PR10MB8737.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:451::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:19:49 +0000
Received: from MAD0EPF000008C5.eurprd05.prod.outlook.com
 (2603:10a6:250:46:cafe::6) by MA3P292CA0043.outlook.office365.com
 (2603:10a6:250:46::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:19:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C5.mail.protection.outlook.com (10.167.241.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 16:19:49 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:20:53 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:19:47 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Subject: [PATCH 0/6] mmc: mmci: stm32: add STM32MP21 SDMMC address
 remapping support
Date: Tue, 1 Dec 2026 17:18:39 +0100
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAGbzDmsC/yXMwQrCMBCE4VcpezaQrFRoX0U8xGS0W9gaslWE0
 nc36m2+w/wbGarAaOw2qniJyWNpCIeO0hSXO5zkZmLPp8A+OFv1yFq4rayaXIXG4iLy0MMj956
 pfUvFTd6/7vnytz2vM9L6jdG+fwDhpZQpeQAAAA==
X-Change-ID: 20261201-stm32mp21-sdmmc-remap-aed95e0ed502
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
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C5:EE_|PA1PR10MB8737:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b6ffc90-06e2-4fe6-97e3-08df4fc6ec40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	RbXmZbWBYR0GOSiZqbyhH0Jr2Q3xAXKJynlwlKbN5sS8wQ/VAzXyll9T1olGMaqiJ0A0ZGv8ykJwPKcfcABsuV57QUrohYc4vS+/Lq+FK4416C5bZDHTKnuzcgqHaKfb4N3EAV72gpJzYWyY3Xhc/ChmvSNQOiELcdcmW6R1NvcgjfXTpV2zqFY7CoAak6bnkci438hGz6xaseci/UCPbNMdU01IXuSkBHRJ5RumDaNp+B4yS/U52H0y79Qhnfz7EeliwbbXe9gEBgrXcSPJc5tna79KA6dNwl4/Dpiz3+VVSo8KSMoZI5nKmbKOt9MFiHslS1XqHC6FIm54+TyNmFA1JGuyu0As4Q6QB6ni3O3tBF9nzH8O9PQLBx8GxRhheXZfn/L25M9JIi7sGwFvg8FoGJHDCnHOcVj89yLNVw3C1FfMi7r7Y8XXdk8c05HPC5SMMcstCF3d8iYnHa4aqu4pQE4XMR/0U7MX2kk/dVnXA9jZEUjTbEAnmtqO1o9LGGPXnd5j3K5sPmJTkwQiQwZHOb6ufMvY6HVD0m4m0S8t/TZwGYHn6cEY3Dd1xPGseKAP1Qw1Z3HtnCy4WuNS/Ra44tijCDfo1dEzpmJxFibQY5U2UpMm2PIMrJqNWDo4kpHktR8oJp7iix+TD9BY57G8hWk4jjUNkFZfaNK/JYIC8FCjIBbm3y/3iNba9AnX3SOwOp7n8k6qeK90vhNq+A==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1e6MdytL0436IFuor38H40OMN/TJoDsIGT8fcuGkNqoNJhcPyy2yg8i1LKsmG+2SCs4CmzxegBHibQ3g1U1rT6wZPhGJiGql+Zy0c+V79Gjq/ndbCQ7ujoTKxStFc9YdYvsSSUhSdwaWgRNWien89aY4MPr87S98cUfQ+KaYwKqRYI5/BFiiG9lNZuOqS0ytYfhFavpgAWVuW7Fi0ZoKLwfuqIAc50R+3rDe25HqV/QpF3vf1joxljmvZKjiRT0v5YDymkvgeQfO3ZSOBbzo5jhjCZHjh4cC06/DL6d6kJLC0v7Inzo+jTNVE2RPyDc1w/jt818zRtbju3AaWeseTX3qEdmX98NvwhoyolGB52mYuAVPkkkCquXOJDnJzT34vkrQZCw3MXdDdnqza0qFBGFp4kUfwd0nNsDlaGKLu9CdzSFUU04+OwC6aP8qBvs4
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:19:49.4495
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b6ffc90-06e2-4fe6-97e3-08df4fc6ec40
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C5.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8737

On STM32MP21, the DDR is mapped at 0x80000000 from the CPU point of view,
while the SDMMC IDMA can only issue 32-bit addresses, so only the first
2 GB of the DDR can be reached. The SYSCFG area dedicated to each SDMMC
instance provides an address remapping register (ARCR) which shifts the
view of the SDMMC so that the whole 4 GB of the DDR becomes reachable.

This series adds the st,stm32mp21-sdmmc2 compatible, which identifies the
presence of ARCR, and makes the driver use the dma-ranges of the SoC bus
to find where the DDR starts as seen by the SDMMC, and enable (or disable)
the remapping accordingly.

 - Patch 1 relaxes the "reg" size constraint of arm,pl18x when
   arm,primecell-periphid is set, as the SDMMC window of the STM32MP2
   SoCs is 0x400 bytes long.
 - Patch 2 adds the STM32MP21 compatible and describes the "reg" entries.
 - Patches 3 to 5 are preparatory: they introduce a private structure for
   the SDMMC variants and let the variant init callback report an error,
   so that the probe can fail when a resource needed by a variant is
   missing.
 - Patch 6 handles the address remapping on STM32MP21.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
Christophe Kerello (6):
      dt-bindings: mmc: arm,pl18x: Relax the reg size when the periphid is set
      dt-bindings: mmc: mmci: Add STM32MP21 compatible
      mmc: mmci: stm32: introduce a private structure for the SDMMC variants
      mmc: mmci: allow variant init to return an error
      mmc: mmci: stm32: fail the probe if the private structure can't be allocated
      mmc: mmci: stm32: handle address remapping on STM32MP21

 .../devicetree/bindings/mmc/arm,pl18x.yaml         |  28 ++++-
 drivers/mmc/host/mmci.c                            |  25 ++--
 drivers/mmc/host/mmci.h                            |  10 +-
 drivers/mmc/host/mmci_qcom_dml.c                   |   4 +-
 drivers/mmc/host/mmci_stm32_sdmmc.c                | 134 ++++++++++++++++++---
 5 files changed, 168 insertions(+), 33 deletions(-)
---
base-commit: 10485a3e61bcc427aee52ce73dfc2739b59bcb16
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git next
change-id: 20261201-stm32mp21-sdmmc-remap-aed95e0ed502

Best regards,
--  
Christophe Kerello <christophe.kerello@foss.st.com>

