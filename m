Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834360;
	b=0dHOp3saC4Ad671Fv+Oy0zzLPOLI+QuZaTP0HHHIuPEDX1sGoY/xa9qDr8van50ZtPdQ
	 dzI815KkgjcVDJPX+Ehm3EQjn5NVqY0F/bK5+VcQi+Y0hs+nSloBiJCACTnAI/kTD3cvk
	 DAqAAmNhSkoHgBmQ1TeOtguJx4sm4IRxd0INxciytC/fNzAfDaoFIUd69xbajZTJ4DaHj
	 1KAgS24qRDB1m+ECjXuEFx1N0l6QIDH+rjrF/snfP+CAwbDWifCSfyIgeOF3AMElTC7fs
	 VuLh1XDTmkLHOWHKAYpzTrzFbcaiWu62fp2clS1TYDdtE+fcG5CladAitLNlAFZpogg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834360;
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
	bh=qYX4rQ9N3WhDam5wRcXTpPS5TQ6bjMzEyvwpb7fGg+w=;
	b=aP7LEuozUdxw+iS6Bl95nx9H2+6qMV27NquL3P91gybeCcxJLbal9x4gYFktLocp5qzX
	 r4zpU6ot1EXS0rhX08aFy9tdT+NQb5hyZhCXZpLi6N+VpnnDMnvZ3U8OrDFOfP/S3Dbad
	 oLlnbdBa55Dxs1oWSn6HiaE5DwTBPKM3UQ4ZaoMt4Ksvo/bsGcCF3Ow8xmPJKbQMRYRby
	 A7Dz+QA/uKQSGI0/vaqMywEN2sV01rZ+jjnnamQlqV+XDJzqx7sRlUFCTJ6W4JHNkWCUp
	 ocnwnaZw7CwNOcVRKvoEwywS68RvmegQ1EovszjARyR8Hf3FnQ7o76ghCKdma7fA2Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hb99jTNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.51
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012051.outbound.protection.outlook.com [52.101.66.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F55606A334;
	Wed,  9 Dec 2026 16:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F55606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hb99jTNI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=osEY7PvOjErlCTdj6oh1wNAVfOoMf8JezD+zBtGGZNGq6EcGfZssC1/9LP7ujSS0SuX7EdzlEvvWm9s0/1/YDNCP40c1RmR1/WlWajfQK1t5Zz3KnYF9/ANOTYgxnNFiBOtyH8FsLEE4qZOs2MhhAuSXj1eoRUTlhAtAJMf2SVqVnuVfTdwnpJh9s1eyrOVuilkUHYi7e3NL2yQwATuJ8RlW5K69wuNygiNTh0frJ0U9XvT4uBLIM2VjbUgD03cKNG8cXI3hGdyfcMdhW+Lw4JgDR6vAyuCxN7KD8G62nrtCVDxqFqcMjB3gDdEofq7OygFaQ9Tek+OeB81aGiCt5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qYX4rQ9N3WhDam5wRcXTpPS5TQ6bjMzEyvwpb7fGg+w=;
 b=dxlcr8fsSrudKEoXCWBTYYWopc5tdADoBI4LtmV5Pv6aJQfqF58Z3W80RwuSt4NcQxwLEm5QUIs89gRbcfLOhUmB1q8JQ6m3u4pr4JYZIZI7ksoNFpmXk+B73EXXW9Ok9+HyOkkQ7ro/0y1lghjosjO+LXiuq2kM9L7l74Cds+Y+0uTEeuA8MFdTQ+lh56EfHPH8c/QIXPX1j5G7dHm12KOq32e/xCmot0a/gvwzP/gxrI7kQ3pR9tVs37+2Y2inAubDaTy0Wy3wO9XflI1u8B1/bVFlOtmvggdmhZKYkc1RVFIaK8u4ldERQyAYmDVyjKld8xYFCH64uzx/UxFhdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qYX4rQ9N3WhDam5wRcXTpPS5TQ6bjMzEyvwpb7fGg+w=;
 b=hb99jTNIkpz6o4BEX1mDp+eSMlqyLIvosWDjHDcz59cIoA2avk4La2awk5nEgG2GsGkp4KOhfi9s10E30ibrdpgmIUXVHd03axclI/svsuYS3eDOvQ3nhmmEjz9K48idXGXsQOOoZz5dCRyuv5S+TTo48sLwpkGa/yk05rHE6W3qle7zgZuG9WjHiwe0bDnfQKmpCd1O0bm+OsNcV+Uk4IyfdHCxN5kCJzzo/nt9MEHIlSrScQK6iMq0Bcj/8i1cb6UKggQffVyDLvPoHo175uxboQaJ5EE/rbqRZ0yxbEDMk/qrrU/HeFHyhJVW1r9DnJce/nyikV7NhE9SET5PqA==
Received: from DUZPR01CA0219.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::16) by GV2PR10MB895871.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:3b7::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:39:15 +0000
Received: from DU2PEPF00028D09.eurprd03.prod.outlook.com
 (2603:10a6:10:4b4:cafe::3f) by DUZPR01CA0219.outlook.office365.com
 (2603:10a6:10:4b4::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:39:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D09.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:39:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:40:25 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:39:14 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Subject: [PATCH v2 0/6] mmc: mmci: stm32: add STM32MP21 SDMMC address
 remapping support
Date: Wed, 9 Dec 2026 17:36:26 +0100
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAJGDGWsC/yXMwQrCMBCE4VcpezaQbmnBvop4iMlYt7A1ZKsIp
 e/eqLf5DvNvZCgCo7HZqOAtJs+lgk8NxUdYJjhJ1cSeh5Z962zVjjVzXUk1ugIN2QWkcw+P1Hu
 m+s0Fd/n8upfr3/a6zYjrN0b7fgDSSkq3eQAAAA==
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D09:EE_|GV2PR10MB895871:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d2c0f37-4c2c-41e4-d53b-08df5612f691
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|18002099003|261021121427099003|261021123027099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gsIoplQxkqGeh8X4QqRHuyUBKNWB1eROzujmHvwPkTA1PX6eL9vgyvJpCiULkHYPAkYH1GXpfIW/cmPqL7+1OVvAhV+VRnDVGHaDjTDJR+wDGmcKNInFJshp8NBHuz/ny3KYjAJbna/cD2x5XTD/vzvfQJ0IlJte/KEfXfQPV4JAFbE3YcSPPkvMXDYvezfM2oTW3NPzStNT0iUK2z9fHNWzsAikFXhkS7Tsck3jpsSKiGEEnDK0toQHUJF+jiG/CwZlsgfQfT+DQS/TdpQQNxKSODNzWdDKeHiVjffU0vxmBMSKKnlDjImIc9aUda76wdVcqIHfSL0IABtTTbhyZNVbmDx5dV7sIktYyNGQqKvssfp07OoYLs5aisdMq8qwLhJoN3p50jBGASl4PR0r5X0Phg0t+VvWE8Y2GGKYUTUqyAxwsPux8CBZ8O0oYfsH4V1Mp1GWqX+H3VgbacGPgELVnHQpv1WoA9mFhqMVii4a43k2JZMlFzQvt48Vjs6AMXSwrmCb9L9gBpI/tDwoHbCrBkfMfErJpGjLZIQSeZUiNZtw8j/2Nc2+GfbLkI4kIdPwIGY2jNH7hNEyL3Oc82ar9jX013vgbf3bjcQNaePqjxNcedm5vIAvCMI1rQ9jxEeueeeRaGXoYB4ygdiasRFvkS6jECp2icY6scBGqLnkJsM8O1EpXRpQkNpFoWKLvU27ASAC0PkEqvIq3hEJQg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ov6QOOoBY5FmfwPyImVZS0iKT24Ip5n0LxseMuui9RC7oKcuGWMROVM161UNUloXRnvyMIFvDktdSVWRzH+m+WJbBr/9Bt2GOqYAo3xExX8jz/kYnvwrsK8YWLlIbjEO+NlFQQBvGQlhlSa5EfqOMOyfiXY1f5vhLthFSTS5I8nTrg15AM4TGrwhih1tjTBRTB+jS0ILyNV5VPdP52i14Nm4mAKtMGldMpxHtEMqK1jf0Y0b67NDFACnZDU2gApWLQVNx8mGDXP/zboZ7to9nVu4zbVIHmmjqXrBSNO2B0g0tPdPgrjr9Z0V3QuE73UqoJhrUh8iAfug2kb/uc56dMfH2dTetO1YSSLV3TpiZN8y+YJyHfTp0D4xKgvT+549t0OJP2RJtk9RUGn0muuv63BJNhbe5lcZqaNW1VClRwvR1mzwJuvEX6kcRtU0aDBK
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:39:15.4832
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d2c0f37-4c2c-41e4-d53b-08df5612f691
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D09.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB895871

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
 - Patch 2 adds the STM32MP21 compatible, describes the "reg" entries and
   requires arm,primecell-periphid for STM32MP1 and STM32MP2 variants.
 - Patches 3 to 5 are preparatory: they introduce a private structure for
   the SDMMC variants and let the variant init callback report an error,
   so that the probe can fail when a resource needed by a variant is
   missing.
 - Patch 6 handles the address remapping on STM32MP21.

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

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
Christophe Kerello (6):
      dt-bindings: mmc: arm,pl18x: Drop the PrimeCell reg size requirement
      dt-bindings: mmc: mmci: Add STM32MP21 compatible
      mmc: mmci: stm32: introduce a private structure for the SDMMC variants
      mmc: mmci: allow variant init to return an error
      mmc: mmci: stm32: fail the probe if the private structure can't be allocated
      mmc: mmci: stm32: handle address remapping on STM32MP21

 .../devicetree/bindings/mmc/arm,pl18x.yaml         |  38 +++++-
 drivers/mmc/host/mmci.c                            |  25 ++--
 drivers/mmc/host/mmci.h                            |  10 +-
 drivers/mmc/host/mmci_qcom_dml.c                   |   4 +-
 drivers/mmc/host/mmci_stm32_sdmmc.c                | 134 ++++++++++++++++++---
 5 files changed, 178 insertions(+), 33 deletions(-)
---
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git next
change-id: 20261201-stm32mp21-sdmmc-remap-aed95e0ed502

Best regards,
--  
Christophe Kerello <christophe.kerello@foss.st.com>

