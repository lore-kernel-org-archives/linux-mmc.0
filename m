Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920914;
	b=qfWC2CaqbhXz1raT44b+ZVK/Z8HN5C/hX6enrlMlnLHvzWALD+cyqfe0x7/upQRYCBE5
	 5fO3o/g4mOlGHSCrS64GeQN4ByOrGNmyHatyuQxOjGE4rPpwU41/wrtn38nKcD7gIKcWP
	 7RM3EwYkgxciswhvIl7KVsxCf3E7gYWuN/+zakgvomaKDGANC9gzZ3M+Y4Gu3gZvucfod
	 LvcY7oPddNSTCEq66e2JJ/wPMICZQRHoyhzBhRQzQ7YWS9zeOOqQWajp+H9yKS5NYnDBz
	 EvSwgLBrB/SP5Nv5p0JpkOtg1DJn7TSZHggW0iRIosmw43WoSei7CwhRLC/eBieMO6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920914;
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
	bh=XKAbZQkoyIReMLRcFrecGh5vTmULnUFS1rDOY3NJjo4=;
	b=yYCZ8tiv8cRezV/mw03LuW6ITLiOqGZEjyBTHjmf0eTZjZNQjBC5k/I2FtYSj0nMi/JR
	 wXoZJCZrW9K44Bc7R3Sgr2FtcMyGlg26WxXJb30JIjK9pImfl7KRaC8csXE9BwYax8J3o
	 C4qBonYiiqbOH+nBbHbuYZPEkfFmjr0aRo4jIgsrKYecI9lLnPN6kEmqWpaN6gDXsNfbZ
	 u77j+Xksf/5AwxDUu4zU8ynuU7UwdqpAkzkr/lNpdjL9v3GZ8QooqAwpxkMxRZoDpRpV7
	 /bM0U8ytTOoeSE1piGXov/hjhXoHygZpkRcfC1hnyHi8SdchxXgLFuFMldc59To0dHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gwSbARzN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.17
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012017.outbound.protection.outlook.com [52.101.66.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE8B606A69F;
	Thu, 10 Dec 2026 16:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE8B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gwSbARzN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OrJWfj/hlr1mFRnbdlKiPwwVO3yZvPyhI9eT3yLhodU03ebVdQDi0Lci2rpOS7H2TdlJYLYhvdrYV2kPZp1O/3QEF9+hSHQM+IdRRjq4AtonbtmcgUlpXeCMSF7v4y8lixhyDjNEPa3X7xjOmHILfbfZL8eUma13z2tigV0NO/6SVtff9sylJLzDSLDQH6D9VZq6X0cGG8Nl1SdolfsMnBCJ2YZ8hKSqlJDT8T2rSHOd5boQcV4J2HrxnuNbQAFCWrCQg/gaFXeOAhddljXTwxk85cdb6JFGsT4+NgAqC3l3Lg8MwWkycwhtvn23SGS4Gb7ffbREsATqwO7e03iy+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XKAbZQkoyIReMLRcFrecGh5vTmULnUFS1rDOY3NJjo4=;
 b=Etd4Ttct8F1LJU9sVggm+siJMJVQzC1cypT/tpvSrNcBq9fecb29znYKj5chgunWQkirS+J3HC/AMmzWZl+6pSj6b6Li4WSCcZAbzSwYnoAuAAv2/TnNHwzlJS946pIFHNC7yzge+A2jrYHRLxp5DDX5ZLi7NDYL/hVuc2jnHYMMoUKGrxsSX6tXRIPIMnsfPeeVdjZVTCirt3xLJbQWiGW9E4RTVu7lZVlIYEwBDHsd2YRc5IWtCZ07NvEmqHZUSRNCDh1ztlR9ftf0DEhkRH3j9q0gm/yD96bNhdZgD8e/5CHD14Vqi/Kty+zgP05WAoDaJKWGVrZrjttSM77vqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XKAbZQkoyIReMLRcFrecGh5vTmULnUFS1rDOY3NJjo4=;
 b=gwSbARzNJesAViOHZ6xEuuj6HQbt92mX1fo0dKJRgtXLCp60ck8Jon7CLerSC46NhHgK74936vKzrtRLPPg1JBZc6WO7M9syryO9nbwCXdCl1I39dgh0pusSkL9kIXQAFhGbz0lHVJjbWvrAeeJu4WQSy9h3tfFaepevuudDAmYZI3wk6neVUQfj6hUC7WklQaMhUgPEI3JhA+AOF8h+LmgO3TNisrVlRQSu/lf10UcbuxEKE6Zraa/Fuzw+n0Mqv2XbKt6wxr1tf0ynUgf38mdwMgXvzqOikxtjZ1qfSZNrYrvUKPV329kd483IiK2wjKCn3Z98MgxIVHDfhHRDSw==
Received: from AM6PR01CA0032.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:e0::21) by GVXPR10MB9406.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:2aa::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:41:48 +0000
Received: from CPH1EPF0000051F.eurprd04.prod.outlook.com
 (2603:10a6:20b:e0:cafe::93) by AM6PR01CA0032.outlook.office365.com
 (2603:10a6:20b:e0::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 16:41:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF0000051F.mail.protection.outlook.com (10.167.241.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 16:41:48 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:43:09 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 17:41:44 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Subject: [PATCH v3 0/7] mmc: mmci: stm32: add STM32MP21 SDMMC address
 remapping support
Date: Thu, 10 Dec 2026 17:39:21 +0100
Message-ID: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAMDVGmsC/yXMwQrCMBCE4VcpezaQbqlQX0V6iMloV9gasq0Ip
 e9urLf5DvNvZCgCo0uzUcFbTF5zRXdqKE5hfsBJqib2fG7Zt84W7Vgz15VUoyvQkF1AGnp4pN4
 z1W8uuMvn6F7Hv229PRGXX4z2/QvD7//CeQAAAA==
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
X-Mailer: b4 0.17-dev-a1972
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051F:EE_|GVXPR10MB9406:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d3fe723-df65-4090-0b26-08df56dc7bf7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|18002099003|56012099006|261022075727099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003|10067099003|261021121427099003|261026140227099003|261102123227099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0Vt4U40HMN3N1yJFP0IvAW9lfMwkPSqmcXtnkVlwn2UOForrg0yvZ2JrTgCZaju0AIq7sMqhlRhqdt9IMc0Y7TwAXaGTuzc3C73oRfiBzCrDQjIAGbTrM1WjHsz4dQ5/0aL+PQzsGyNLOMWwKFdBsM0zSq/ZoTpx7+jdTfekOib6uJGA1lpRZr8edov58D/adiCC5WMXAlKaaG+4yydcp74y6j6tvyg3AKtUwWQl0OTldRal/v2TSqpQ3ZUmqcK08df8O9XvISQsJ2AgeEZfex9C9ANc6YW0dAD5RJHKWorzxFrIUloKZ5oCOLkIkWa9KyMoaDxvn9UE4IEgqvyoevuqr+m2gWbdsx91wRsuk4HLckQkV9Jt/O3cBTtdBGG3MKC/lVfvW72HeGzCjivO1PPZcsVonocQeAsLf52LQt+ykuAmikNc1yJw7dgTHobfF6eegyPnpzB8baHGezY7BwH+WQUw/fTfieKgiT3TKgd4rk7eGaeZUe7iMG9Z5iixAxXDEatCAwDRYWFILyaALGeOtutNgGMk9hju/UAXHZYee6nGfSJqwJPlOWvKcCbZ07OoM71cAlSyzsLd22G2+KT3ZHSLAgo2tBpR/SOriunHS/JTpURadifksTtPkSX4CU1/QuY3DWU/btrPxJW2bw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(18002099003)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003)(10067099003)(261021121427099003)(261026140227099003)(261102123227099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IFQXWD3LdqdxRP7Rgw0OwtdHyJm5qO2gZj/6aaOHojpJPRfq9ha59+0/1fgEox1wjumc7ciGg6rJbzkdkngh4P2HHt+gvUvCHaTR4SOXbrsA4AuhmI4sbr1+R2nKIOyY54qzorFJvf3Rw1tliYkVqHF91QSQqRtzdN+fPSSmM6jXl98ScOiI/qJZmQkWAtMfdMrHFjRulIxAmKsvbaGFfq3ZuXzt68cVflLusR0LozwsFi59U1T9C4jdLnWBr4KXXHo8IUu6H5vgncWmI/Oe4yN2Lc1MzxuPH+8zkHoLZBRkeT1dL9I1K00B5my85BP3Kar3kU0nNOJFPvkYK6r2gFc3FegEZ8f+ctdnLh2eDZL+e2sR+9mV/vNX1d01mFKTxaYN+3+SN6ddNp7JzNCzlUHj5U589RZ30Scq++uMF9/rJ3vNiFu8MSGYdtZxRYRj
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:41:48.1481
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d3fe723-df65-4090-0b26-08df56dc7bf7
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB9406

On STM32MP21, the DDR is mapped at 0x80000000 from the CPU point of view,
while the SDMMC IDMA can only issue 32-bit addresses, so only the first
2 GB of the DDR can be reached. The SYSCFG area dedicated to each SDMMC
instance provides an address remapping register (ARCR) which shifts the
view of the SDMMC so that the whole 4 GB of the DDR becomes reachable.

This series adds the st,stm32mp21-sdmmc2 compatible, which identifies the
presence of ARCR, and makes the driver use the dma-ranges of the SoC bus
to find where the DDR starts as seen by the SDMMC, and enable (or disable)
the remapping accordingly.

 - Patch 1 drops the PrimeCell "reg" size requirement from arm,pl18x,
   as the SDMMC window of the STM32MP2 SoCs is 0x400 bytes long.
 - Patch 2 requires arm,primecell-periphid on STM32MP1 and STM32MP2.
 - Patch 3 adds the STM32MP21 compatible and describes which variants
   have a second register window.
 - Patches 4 to 6 are preparatory: they introduce a private structure for
   the SDMMC variants and let the variant init callback report an error,
   so that the probe can fail when a resource needed by a variant is
   missing.
 - Patch 7 handles the address remapping on STM32MP21.

Changes in v3:
 - Split the STM32 peripheral ID requirement into a separate patch.
 - Limit PL18x controllers to one register window unless they are STM32
   SDMMC variants. Keep the second window optional on STM32MP1 and
   STM32MP25, and make it mandatory on STM32MP21 for ARCR.
 - Link to v2: https://lore.kernel.org/r/20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com

Changes in v2:
 - Drop the generic PrimeCell ID-register and size requirements from the
   PL18x reg description.
 - Retitle patch 1 accordingly and drop the Reviewed-by from Linus, as it
   was given on the v1 conditional relaxation.
 - Capitalize the MMCI register description and start it on the next line.
 - Start the reg item descriptions on the next line.
 - Require arm,primecell-periphid for STM32MP1 and STM32MP2 variants,
   including STM32MP21 through its STM32MP25 fallback compatible.
 - Rebase on mmc next.
 - Link to v1: https://lore.kernel.org/r/20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
Christophe Kerello (7):
      dt-bindings: mmc: arm,pl18x: Drop the PrimeCell reg size requirement
      dt-bindings: mmc: arm,pl18x: Require the peripheral ID on STM32MP
      dt-bindings: mmc: mmci: Add STM32MP21 compatible
      mmc: mmci: stm32: introduce a private structure for the SDMMC variants
      mmc: mmci: allow variant init to return an error
      mmc: mmci: stm32: fail the probe if the private structure can't be allocated
      mmc: mmci: stm32: handle address remapping on STM32MP21

 .../devicetree/bindings/mmc/arm,pl18x.yaml         |  42 ++++++-
 drivers/mmc/host/mmci.c                            |  25 ++--
 drivers/mmc/host/mmci.h                            |  10 +-
 drivers/mmc/host/mmci_qcom_dml.c                   |   4 +-
 drivers/mmc/host/mmci_stm32_sdmmc.c                | 134 ++++++++++++++++++---
 5 files changed, 182 insertions(+), 33 deletions(-)
---
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git next
change-id: 20261201-stm32mp21-sdmmc-remap-aed95e0ed502

Best regards,
--  
Christophe Kerello <christophe.kerello@foss.st.com>

