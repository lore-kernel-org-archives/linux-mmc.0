Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142009;
	b=QxbZsNUJn26sTv5yyPgxWCPLFO1uJKpyWKMGUd8c2USvfHGCTAiJpvqURue6QAw4+1uZ
	 UNsZITGT0xZwYN9Z9/4Xu5X5wVuiq26aJP3ke+6GogzlXRqcxMu6HUxXXRImGJUnPA3EH
	 dj+eUfRJj6jU1jqc1qzzsfCB3ejZK7U7ftUapy1HGQ//ZYQcoGayiis5PmeHkpGykTFH8
	 dBvksSJ7eaQhHH7ply/J79m+QfOLlN/jdF6brg10nB6yYNogq1wdEv4AwmYnBn0U1AHHf
	 TXoh/J24Dql9mok29SUyu3MsXtY8VJHNEinl7r+vGOtYSH6A/cm8Q+KSWs6P5egVpmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142009;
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
	bh=iB/8f3UKizQdnuS9b3t3YsecAYk1mfrRtS2b8lIbyMA=;
	b=nzk1RNOh9ssAVCuMh0A3wjLtkVqxVpnN7UkkfadA3/MNFxRwUoE4IEEML8amFmEvzDKT
	 yDwmJO5GEahlbYGgNUNq567rz5AXIjfPwVb/hClqclMngzxIZ8yUymrMyG3kHkxNE3UJ2
	 8PoLG1jqqquBMYCAnFRP0VNktirALIgZ7Yg0gX3pOzU4EKJy5LRCedt+YaPEQF3yDnpB5
	 wq9kfudh2UqsqSDZ2mywC4DxNgTmXPnITU0YvcqnLoeDW7gskwmBXOvJxvdWD+szZGugw
	 4IWtmKA04UO4kK0sASVAOg8GJ+sOYYlir4qqNZfe0hmHe4s5b3SallbOsqVBjejZODw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NLgEpRgM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.10
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013010.outbound.protection.outlook.com [40.107.162.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7FC606E620;
	Tue,  1 Dec 2026 16:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7FC606E620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NLgEpRgM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTzKaP6AVND3d7r4MDmTTrJKuj6l5rj92O3nGXDSxz8JdrxTHqaqlYyI0DKq/EBR42IIiztZTTq9Bt0pubxWHcYDOU597EpD36EjuJERCYe4LAbvJw1txl9jQ8bhidi683X7aFrplL724EAPioPz5zLqLfjVbskIrG2Z2JqryWOiK/uFt5YOuxr2NWPjZD6WtEx94dLnt6jsaoPK4qjfuPv4zDulazyE6w8sJBqbZNcQOlKULDcLDPW8bW4BiMZdNrbbDJ4g7+g8x7Vd0Q/VtIZ8KZrWQKfem2Y3CXVWx5vYPeW+aKvNYgoKQSZKX0kNW5J88lZDB2FIAEDJorh9QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iB/8f3UKizQdnuS9b3t3YsecAYk1mfrRtS2b8lIbyMA=;
 b=X7OTXy9L1elO9J6N8HTD0BackY7/dLyQnoNidyJdN6mBaAjjvt+UNqZuMT146KyJG9QDhKlfP1eUS8RNGdagSyoqNPerBEc1GmJZ8PAMMfwUs6G/ITPYjCHc3aBZpcHeVUu+J0WDVAopQK++6K8ZSnwegJmZ48RubUzhdiHhMoIBKTQYZZ6AjM3ES1mY+cMabVvqeKbnlR8TXqSwvF7kp2gP1Q1Ls9Ai/nFg8oNnTvoxoch2dXAfoqjibYXl4j/F5FUnLomnFCF8eYEo6CdIwnbdAk7pDDnROrpc2lCbJ5F0TItgz80FgUb4hqQy42tsX1oPfBw33fVIfIf/j0FaDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iB/8f3UKizQdnuS9b3t3YsecAYk1mfrRtS2b8lIbyMA=;
 b=NLgEpRgMjkkcEEM5jujCpzKRjJyI6zS9xg0MkAOCKWhLzutVH3wsKsmpwt5QbA4QFGWmQ/n1CfPaIbNw9O1lKpOf5W69D3Rt28iwUafDC9VQp8AwqePOfzyicXdFU0T6QrtPny1AbOv9WRSieXOYVm3ao6wsxmqyTjyXuU/QBzzIzBVMSikyJKV+D6/dqvHK3Z/8VApbsbPatCJnqv70wrzWk7Cu23gXiCrAc4bmQvitR/n9px4nEa8ao4YIKyUIXiXoa4ply21jpu9hilAMXriP7tG7DYENuP9nsphLQ1tjCjyAgyu8i5DKNAco11JV6E3BqtwuIE6TU4fHJepTKA==
Received: from DUZPR01CA0188.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::27) by MIWPR10MB781578.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:290:d8::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:20:04 +0000
Received: from DB1PEPF000509FB.eurprd03.prod.outlook.com
 (2603:10a6:10:4b6:cafe::4) by DUZPR01CA0188.outlook.office365.com
 (2603:10a6:10:4b6::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:20:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FB.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:20:04 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:21:22 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:20:03 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:40 +0100
Subject: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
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
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FB:EE_|MIWPR10MB781578:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ba8b9c9-856f-4b14-35c4-08df4fc6f504
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|56012099006|261026121527099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	A+iYDnxlhJ0a43xmhg8ZcFBfD7dGhgkkVzeRFGOzO7WkqNiXuoQ6VqgTYrqsbEskWut0OpH2M2imUcy7NP1Cbh7VjleJ+3IemDCGDxFxy0TuPIb/RDLLPnqT7omawrlqCTkBXC0WSQccrFAqys7n4EO+B29JgXmpmPHf+mVKidvJVkxgJdIwYuyb5UyfPanU2DdokoRO5VmBU7N0JYIJxmquw/Iqca4qLJLFGzUI7luA60IgrA+Q1aA/tNO8PUJ0VMeprEfZ9JhlMSG1YyCwlvnqUk3SoSsOMcfp9HpFMRE8rNKedsNsM+J48LqsssQHy5SKRv3tlUYweN5y6ODE4acchmg/+G4OhNRM0IoJncWeV6DgHZePQSS8locWvnZxjRpYiByQAFox0SXMNSSauqSS87hVScWaNutUyhupnThsuwB52BKYv5wYAyUDSjxP1wcZHTVXONThgAAiiUDTCbiF2Q1d7YqTscyOoiWMwqSNSFy1pQpl2rYf2I9W2xz5Nn94slYroycpXOfvjXZcES1b8aQ9uLrxq8zQKOALy5yEiFaM9CNbuSEvCZe1v+o5HGeY9UBnHcIYBJ11uSEv95oHlKoptj90Lj1xevq+uhsEihyv9AIPauaQ/PIYQzWnrWLFFmmrMbKSBuRsKlb1EDcWwAZKnjOIvP2MsBpQbSaLRPWFoCZTm7wclnUULHP24RCfcIXTibUKr5du7TR6kg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(56012099006)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RmnAqCfMOrvYU0JmoO2qPcCPHFrJ01Q2fKCVC2/y9NWxrdGhxJX53tfpEBrPpR99D7k44UIdBoXht/BljT38M35YgHgRtP+XZ3JYYnUw1ddKcFjliu4U12xWCPdDNFAlJOZPfnTzniLe7stx8MNd+lKVC5mX/+Lxhkt6eTli/zwdtBNsBP5KXe6F9O+nnt4sTKtS5fYAFhH51AlcEuOLnVtBkwRCY50RaVgAHxhgdD7/Eo3Yav5/ZodksCtDP+EPF7mD3YnfKdIaTXmseuxe15k4TUVDQSGgWFoopCIXQkj6STu7hZXlD6RlB0ubbly4FeW5XU2UwcEuQ9rf/4nJ3TQ2rr2GhBlzsWMKRmTAXxUNMKNbNzYNvPyvdq4h56J+hA+BczRHE/+IhaO2kMuvUGI3wDBl5y9Ny5anQZp2vqfsF1KhBOsfdlHZfMWpCENe
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:20:04.1506
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ba8b9c9-856f-4b14-35c4-08df4fc6f504
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR10MB781578

The 4KB size of the MMIO memory window is only required for the PrimeCell
ID registers to be read, so that the device can be discovered. When the
arm,primecell-periphid property is set, these registers are not read, and
the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x400
bytes long.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index 8d62be4355a0..8f2db8f0d3e4 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -89,10 +89,11 @@ properties:
     maxItems: 1
 
   reg:
-    description: the MMIO memory window must be exactly 4KB (0x1000) and the
-      layout should provide the PrimeCell ID registers so that the device can
-      be discovered. On ST Micro variants, a second register window may be
-      defined if a delay block is present and used for tuning.
+    description: the MMIO memory window. Unless arm,primecell-periphid is
+      set, it must be exactly 4KB (0x1000) and provide the PrimeCell ID
+      registers so that the device can be discovered. On ST Micro variants, a
+      second register window may be defined if a delay block is present and
+      used for tuning.
 
   interrupts:
     description: The first interrupt is the command interrupt and corresponds

-- 
2.43.0

