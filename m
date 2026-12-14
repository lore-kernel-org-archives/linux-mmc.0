Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797251940;
	b=BU+Z0s4NCw8p7fgxX3ozkV2p5KZXDPQSOjiSiqgsgucDNTEazSYCcX2eQ/PJ+SwkZop4
	 xtjmxoGJsRdwGtv2zAAcGBscy7v5n1ZA/Br7+UKOTmPqe+dlfvq7OYR2kvC0sAjgJ1ZAS
	 CWmTf2rgT4u25odENQU24EZEnAy1UJKbyc1VzQl/tLZ/N6Uu5On9/cXOlUEOH85m30RKW
	 cagnz3nyWFJ0aSaVUQeYX0y83xHCbubBa0rzO7TFydNmq7z87d6E5PESPZHHGPHXSLcvQ
	 H5yvRSxt8T53xp05ZNhvwgKTWaprVFrrSbc+Z+QT8RYT2OKHvj9HTQq/PkUS2B+3BKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251940;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qvSKkmVinB5tLddAjc1oJGvUf2IBX6Ayvaxogf58FuU=;
	b=2+PSCwjVluGhGyCNeDxelEJQM7bYCN70sZP7Mc+mpui584BrOAfEkgrUHlXh36UfLe80
	 2+PMTA/b68JqjBty/dVjvWiKeA4bBQ0v/ZgcbqH0fqGjfHKZaqUJngWwpmxFrCyX9UMMG
	 Bzemyxa148S4T/BPv9cUhrfc0ReQ1M60i7dZBm2eZD5b/6JGZbl84O9V0k1f7IZpelJ1d
	 yyIreWAZU1bX61/d2DZW5i7CrZgHRtdY2c5pmKBpjD+UU5MtBpdLaPfmKfIiuLiUI9Jgm
	 FeHwkwXE7qmEoXVwuOAsonc2cdIV8VkuRqrZxoMMPUJGs4J7MSwg0255F9T8Y0nNqIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QxZfQPqJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012023.outbound.protection.outlook.com [52.101.66.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF2B606A31D;
	Mon, 14 Dec 2026 12:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=QxZfQPqJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UivYDJ22q5OSSQsEazQvWkhoq1gksc7tqFcGSqnOETHQOIFJ5M4oTpT2ATW8bwTCSim/h0wquIMlC2MuhCyrxH9sI2g379qWN7Mk4a1bPr510wp/IX5549YqbVxTGcPd5i8DQwmXps89UBHlolW5vzMACHcuOR0+QELo+3Z1LjkzX413kxPSA4smRTlL0Q6PWo1TybRS3GjILzQ0DIbvr8+bh16cQul/uZqkQQcGmF80vQsV8W19yNMB/VdJ7y6kn+fIIlijdfX2iJ0ZaaDgOW31E1LGW1on8wrSdPlwaidwRLjFaugL7knGhb7FV76zlcANVFq9HLzzOxxwpicLbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qvSKkmVinB5tLddAjc1oJGvUf2IBX6Ayvaxogf58FuU=;
 b=wdzTZywuHV3B7xactcOk3KyUNeqHjokABH/4U3yzPawqkiZHxhFSh1rFEaM2SFeKtsL2UL3b7B6O82ePH6iq/y+Ke23xrBQ92T1Z+GqIErYu4ujeETDTNo357a7JnwL3JwuNy1o5YraZJ63oRQS1WNmtBArF+74QWABBglByBty2FLD6aCghxO3hyiJgGEdIGHZ7kxRdZCT9MBqfmcMeg97xd0rz2/wDaa2pRXrdhJJ14MtFIEitC1z/MUbORmXhgnnrUoeQXKcloKHf4Xza9Mj5TLsMueTCAaawzc/xrIppSHNPVFnYjLVXYgKkfXmEl0liZjCoy5wCu/fNF1oJcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qvSKkmVinB5tLddAjc1oJGvUf2IBX6Ayvaxogf58FuU=;
 b=QxZfQPqJMQ0N7memhDxvFz7a2IJzGuPwBaSdpgy1voL9YAs1cFc6WKvGQuLplJrhUnK9ol+I6NyPJNvVRs5FC7fYsaso29H6KhuMPctgnuYa0U9e/PtB/jjjbczUJmLv40qr8ce0j5nUWwN2X1PbpVT54ZIxZWhwnk9v0cqHN4Evs1wy+PPNFa+EzvwGf+9hlEFJC3ksdN9h9ktXdnHhHpfY1oanzbgnqJn5T7jpufytbmhUJJMgaVD0t4hF46Mq/+oL3iPIoLValidpBXRB+0JxksRO6Gik4B1A+Oag0ifGIIpYiJ4npFaIhNrXL0Hw+ooJjJTFTFJxV69sUVqeQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 AMDPR04MB11618.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec 2026
 12:38:40 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 12:38:40 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>
Cc: Yangbo Lu <yangbo.lu@nxp.com>,
	Lei Xu <lei.xu@nxp.com>,
	LnxRevLi@nxp.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] mmc: sdhci-of-esdhc: only exit HS400 when actually leaving HS400
Date: Mon, 14 Dec 2026 14:38:23 +0200
Message-ID: <20261214123823.2078429-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR06CA0766.eurprd06.prod.outlook.com
 (2603:10a6:20b:484::22) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|AMDPR04MB11618:EE_
X-MS-PublicTrafficType: Email
client-request-id: d1d421df-3006-44d2-95c4-a36763f5761b
request-id: efeab18c-13b0-4b24-783e-08df59df2ea7
X-MS-Office365-Filtering-Correlation-Id: efeab18c-13b0-4b24-783e-08df59df2ea7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|6133799003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SaPIFZpc6g3CMo2QLjXfxHoGqs1xn620tZomlFoa0wSs+jDWVNt1/nVFYLVi8ZDA5OQr2aLQPQO37zQNsLV7eIdpxNsnLWdpkY3nTofgDm+DBxP4mpqJs9FJVDJr+/p7Q7FBCY9FszV6jbU47E74ThViAl7aiOhOwa5Dt0276V7i3c4nPxUopZNzgUo2N3c1AJTMLLBrq1TS5vYn9oX3W51IwKFY0DGSpiFnC/7anW1IIglZVCGJrKuHofZ7klJN9cGGFfFP3lQG1WL4NkIWraL3Ujjrk3ZGK/vg06VjHo29gQaAaygyvgINRF+hbztOyoI1sDzY55NP1uvwbFrvwXZTlaumt62OQ5Ffh/4VreJ1LpkMKLvl+Xemv8U3e+RDevw6Uh2/KelA0UyXgysa6Cde8th5kinzmLAL6wuD3NQIT7Z62+s4D0XLtLZaqGebTHFKffiXZfpZoYPAhvLiO/LWM0k5DroQiqWpygLwRSrgEbIcukPm3Ibfv6WjbcOht8YSdWmlCso1gJCi0EWM2foVU4aAZxwRbUh4Z5FZdtK++1kvLPMehZR97tvrSOTJTQeoezP46qk16xwrhbRlJlQ+Vf+6m2blWpIon0uuifgmJ/uu41aUjIFT7Xp9sIcTq0v0gBt4EmMdPjf1tpGE82f50nE2/xcdu6JkIMbQ8gs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OLjEgvk7Wxv0bqgjvCrYcyW7Ptfk4Q5mObORqwCBFiaMjT5TUX5LMKqX7wjC?=
 =?us-ascii?Q?AjcaT7jehLQZMTG4bj8rTXccVTLs0aeGUaoZPM9GsmhntRVFR38YzdmvQ/iA?=
 =?us-ascii?Q?5mUE43Txbl+n5gbI+bTRSuNk0THdQ2+C6l0kI8FFMOuYYqp+EmNX4sIcB5Ct?=
 =?us-ascii?Q?hHwUfY6bZH2NhH256lZZuAHe4N6SuLgvUol/LkrDhd1n/Muh42CXWPsr8+mQ?=
 =?us-ascii?Q?sxvOhlOjDPWbToyx5QtaM8I3OS5lB4q64CrM+cJVrrWs+58OSBt+HWNQVqLG?=
 =?us-ascii?Q?0LEIkwVFH7GtjGBfy+vjtQ6XbgAZZV3+I6GTeZ0pDLRM1aVo9IdCPOJCswUj?=
 =?us-ascii?Q?EqonjSMSYy9HcPFxmAF6YPLDH7FQx0Fp6bP2cpf/zhIgYlt+iopg2rWp0Vd3?=
 =?us-ascii?Q?rIjnKwvOmxZSUUGftuUi/KJ7yyEDc6roCphU3id6h+Vbx6aF84lUOcHPam2p?=
 =?us-ascii?Q?0TfiTsDmdM7uD5PGnUCBuF7eNeSKjWFoGBIkAznRsNjSaK942+YltievWdj2?=
 =?us-ascii?Q?f4RWVuEwfmh4l9Sa3JDQEupBW6kL2Y6XrjsuYbElTQPdGdZRwftVvoTlTxye?=
 =?us-ascii?Q?60H6hXFCCCx7A1YNKeS+YDK+ivK/LW7tdZxwmTZDHwebsOSv9Bdq79Vlnetg?=
 =?us-ascii?Q?cxoKHFpoxi9YQLbkWm4eL7MS9ZLcgkSdvUdBgo43jUaHYt+74aCfrFGin1xO?=
 =?us-ascii?Q?MlkkDOZQTNDJN+fD7jXLrq/ifxfvxO8XxzzCVX6sDlo0L/FO4WMOGQgKtkwI?=
 =?us-ascii?Q?ywDc36AW2DeFA394idarKe2ZF3/i6WeXlU5Gi5hhkJbBoz59biMGczmUw4mW?=
 =?us-ascii?Q?Q8K+ihoXxr8PswW9261+6Acl8ptfrkqiE6w7EWgitkV5qrMXG7ZykBgw8nBH?=
 =?us-ascii?Q?h9hKMHN4hQCB+muc8e65t5qvEx6DK4dCqoYCmnwRz+hm/EMKQOosVwWVQoz7?=
 =?us-ascii?Q?1SwbtFKoYpPgMo3dC/4C0LncZsCAwU2kQVoXwqjAuQpxDgY27PzgZvq8knl6?=
 =?us-ascii?Q?xsMaqOEFwO9fkN88MVD7bU8OIVK5zdUSA0Vt6dHeZW/YpHOqqSVtxfJNWA9f?=
 =?us-ascii?Q?YnBSSgHNbp3gKXRpb4fqAy52qE/n+KFrxQM6NNDvUOmwAS6AaVHZvj4uqFaf?=
 =?us-ascii?Q?FxLdKIaNdN5P/RSuCvRgzsK11itU92kfTKtN0LR8kTucO6LQieCZd3DEQrjk?=
 =?us-ascii?Q?Mxvtxm7Gyst56FAiiFfORqN291QSBI2QTY9o4u2Ts0yeIrUGZLJ2Sp95UxvT?=
 =?us-ascii?Q?YgbNW43VzN45ObQwR/78eowjk3uh+FRWeY/Ubb81nrMrqvWXGcPn1EBcwLRj?=
 =?us-ascii?Q?S8PJeDxJRUDJyzuH+s0ynEtFANuyBlPx/oeMEi6+Me7++Gom/nlKNJXoNnj5?=
 =?us-ascii?Q?+zi565SCQLChcE19YM8lb/zuxk41uUyFe5uFnuFHkTkKg0ICutM6AM/vVDKe?=
 =?us-ascii?Q?8LVCqRcQYHvM5UT+vSgsiB15yUVG3LBGGKA8LCM/5q+CC54Leu+lW+7a9jqd?=
 =?us-ascii?Q?KKs0QtyFnpbVl5xUfRm4dMMudT9EYk/zVfA/EQze2teQ4+u+HW+lnhnDWp4H?=
 =?us-ascii?Q?8ILBiK7Zey4FgXeHefQvMsMByRllr1jJOYnS1Lgx9xpXX25UmgZnkaXoVygj?=
 =?us-ascii?Q?HbdH8hjGWWW29pvsml//IQTjqJ983VcK1rLv5/xJIXMUun0Uw3Bb8USYFxod?=
 =?us-ascii?Q?SaFxGOdwC+BNeSlF+ZNpSq1GnuFlDfNAB4u0gVoI5wA4eSJgjWW+BVsSRwA9?=
 =?us-ascii?Q?qRNR0DaGMg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efeab18c-13b0-4b24-783e-08df59df2ea7
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:38:40.6707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Y3P32Kky54h6Oxeoliu4xM+S2e8gNvyOLDMt2lG92rLdJAR/PU12YB58DCEt39fAGok48iq7vLZTt0yKa/BEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11618

From: Lei Xu <lei.xu@nxp.com>

esdhc_set_uhs_signaling() runs the HS400-exit register cleanup whenever
the TBCTL.HS400_MODE hardware bit is set, regardless of the mode being
programmed. That is wrong during a runtime hw reset.

_mmc_hw_reset() does:

	mmc_set_clock(host, host->f_init);  /* ios.timing still HS400 */
	host->ops->card_hw_reset(host);
	mmc_set_initial_state(host);        /* ios.timing -> LEGACY */

The first mmc_set_clock() reaches sdhci_set_ios() -> set_uhs_signaling()
while ios.timing is still HS400. Testing only HS400_MODE, the cleanup
runs there and clears HS400_MODE, but the trailing "if (timing == HS400)"
re-enables the tuning block (TBCTL.TB_EN). When the core later programs
LEGACY timing, the cleanup is skipped because HS400_MODE is already
clear, so the tuning block is left enabled (TBCTL.TB_EN set) while the
controller runs at the initial low clock.

Testing shows this residual TB_EN is what breaks the transfer: with the
tuning block left enabled CMD2 (ALL_SEND_CID) returns -ETIMEDOUT, and
preventing the trailing re-enable makes the timeout disappear. A clean
boot is not affected because the controller starts from LEGACY.

Only run the HS400-exit cleanup when the controller is in HS400 and the
target mode is not HS400, i.e. when actually downgrading out of HS400.
This keeps using the hardware bit as the authoritative "currently in
HS400" indicator and only adds the target-mode check, so the early
set_clock() call during hw reset no longer triggers a premature exit.
As a side effect the cleanup is no longer run needlessly (e.g. on a
resume path where the controller already left HS400).

Fixes: 47e9e107fa31 ("mmc: sdhci-of-esdhc: exit HS400 properly before setting any speed mode")
Signed-off-by: Lei Xu <lei.xu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/mmc/host/sdhci-of-esdhc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-esdhc.c b/drivers/mmc/host/sdhci-of-esdhc.c
index 8345e2c5a0341..37a860217bab4 100644
--- a/drivers/mmc/host/sdhci-of-esdhc.c
+++ b/drivers/mmc/host/sdhci-of-esdhc.c
@@ -1178,11 +1178,13 @@ static void esdhc_set_uhs_signaling(struct sdhci_host *host,
 
 	/*
 	 * There are specific registers setting for HS400 mode.
-	 * Clean all of them if controller is in HS400 mode to
-	 * exit HS400 mode before re-setting any speed mode.
+	 * Clean all of them only when actually leaving HS400, i.e. the
+	 * controller is currently in HS400 (TBCTL.HS400_MODE set) and the
+	 * target mode is not HS400, to exit HS400 timing properly before
+	 * re-setting any speed mode.
 	 */
 	val = sdhci_readl(host, ESDHC_TBCTL);
-	if (val & ESDHC_HS400_MODE) {
+	if ((val & ESDHC_HS400_MODE) && timing != MMC_TIMING_MMC_HS400) {
 		val = sdhci_readl(host, ESDHC_SDTIMNGCTL);
 		val &= ~ESDHC_FLW_CTL_BG;
 		sdhci_writel(host, val, ESDHC_SDTIMNGCTL);
-- 
2.53.0

