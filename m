Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407670;
	b=jmPQ2hQRdUg06TqrpkK8xlwYuRiSR2DQuYJu8gNirfV5RD16ib2uBuAqO25T+WRBu5a0
	 MRspGoueTYjQT/w3JHk/RHNoDRi8u6ezUQet0nK83KcLhyNwb/sqZPcnYCf0VCAert1We
	 ACnTN3G5FOTpcNppT6TpYCYad81WDF3aVJOp780c9/ei4K4gXzVkHqO1nPQeaWZCa0qeD
	 hTOjJ4nEJTWRguO1mT6c9hEp4QCgBMpQ9JudGQS/+xOHLHD+DXsTjKHWivZiNoVrbWXig
	 RWD9Oo1s41+QMuHVGg+aLrExflOg+9EGdW6JPWHOI8eJ0JFXle5SDFOUdLu8uAmAoxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407670;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ssrPTg+644g48ZCV2UPy+IRW897P9HcswMUO4Y0vA7M=;
	b=Mrcy7GBccAQaQo8DnUn26v2J41qR9UAkAsHrnxiNELaliyONWkPJb3a0aM/BbkwafnPw
	 bqflF4f8+ZIshdlEIBGWbOEoL3oKyCmBnfD9N8JaU2M0TpmCCaLt+kQqZpnjhh/ObRUCW
	 LQUNq1KrWI8S4vRaNhQ8c5kp66EUYTEFu9XwWHetQdOS563wXjtZLp7Y48XvmgpvPT6wI
	 I5Xl3iPimGoa3Gp2C2wJog1f2zN/CiCSOHsackYIMSHxhuo1i/9dKjHv9bC7d7q8Jfgtf
	 BqQnKnKMb01VWzPndo1SZGofLV9gP9fXhiILanUt/D0lhY9C8WRf0t8VilrbKAtaLfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=saEkDkcw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010004.outbound.protection.outlook.com [52.101.84.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDE5606A31D;
	Wed, 16 Dec 2026 07:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=saEkDkcw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXCVO8grW9dCbhoO6/WjEYmGMkspXLCRGbbPhhPXuJdRb1hgiooCo3Vs0d7bAdlHk3RGJusnAXqfkb8R72vdrojGo54uDPVjzAVvnierDKo82awq37ZG/bPKmVIF6ix+p7ygHTyU7KEXV/cSeCoJ9WTqx3T0EvFCMSYlonEGzfib3pYHYgV/nIhbtYiSsliXjgfaJAX3vBs97gdCHf/MKx8Kd4y1oWDkd0dfprgCjQ4hDDBU58W3a+UD001N5SzgZN3p5fTW3p5zbEZmqCHRZqocdL9gAy/PNZQo/7/nVsI1h8Amw4+zstrQ3jkpK8rW6N6lXKF4/ISQmCnRSY+H3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssrPTg+644g48ZCV2UPy+IRW897P9HcswMUO4Y0vA7M=;
 b=OeewBSZ739a34Vju3jZiMRA1x3iuIttAxdCZI80wGlHfC1BmVWozjMUVCiCS61swOnGr5hvsT1Ml2LtOmyTKdg5MtkZYtl60P8Qu53zgsWKwKxZiFt7H/QAE2EcIWFyKNz8rzL5XTovMosRMGbQqkWyYj3vmH+T2OPgwbIUprkq9+9pxmcTrsAAr4EGVTD8npANYUY3yaooVnXmHXZZnWflVMvff1pzW0q7ARPutS7ICcXbdfbWpJWKkwIk0CRrxGHxGkVA7WfWoHWrDHAJUfc+9Q07oDX1fCjfErcuSD427noPtnOud9iwtcfWaiaU1nlnZZkiJiOHf1nMzpGjHhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ssrPTg+644g48ZCV2UPy+IRW897P9HcswMUO4Y0vA7M=;
 b=saEkDkcwKjm/P3nyJOhdpaurRGpwjnnkwo0gLKnDghWK0aISgOA0PyOuVB2do2MoxwThlUyHbb9ReCojsFg9duXWKiF060nRcbw1rgFqHuHq7nYxT+zuE6mkyLv/xs/5sXkRczjy5QYmuDKemuTG1x/gj31vv7YNcCuT+Mv/40Kj6Uub4KsAagGcJK7jY0GjaSdnZLX7E+n5XjyzO682M2DLaFDqZCaAx43YCu57UJanSf7852q8Q2/hVtFCu6Cng511v0e+JPNUwQV0wkzINm+dAgpMe5+kv0PbJDsgVt3tlgOUpYXFweNotnR+CTUEyYtEl0kPvGlBmkV9gUz06Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by PA1PR04MB12175.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 07:54:25 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%4]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 07:54:25 +0000
Date: Wed, 16 Dec 2026 15:59:43 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	linux-mmc@vger.kernel.org, Adrian Hunter <adrian.hunter@intel.com>,
	Haibo Chen <haibo.chen@nxp.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Luke Wang <ziniu.wang_1@nxp.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] mmc: core: Lower the HS400 bus width message to info
 level
Message-ID: <20261216075943.3fdmmsaxtega7zok@shlinux89>
References: <20261216063909.19132-1-francesco@dolcini.it>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216063909.19132-1-francesco@dolcini.it>
X-ClientProxiedBy: SI3PR03CA0007.apcprd03.prod.outlook.com
 (2603:1096:4:297::18) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|PA1PR04MB12175:EE_
X-MS-PublicTrafficType: Email
client-request-id: d79a855e-bb19-46de-8878-c5483c9f520c
request-id: 63e0b72b-8ddc-4415-682a-08df5b49cd7a
X-MS-Office365-Filtering-Correlation-Id: 63e0b72b-8ddc-4415-682a-08df5b49cd7a
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|11063799006|5023799004|56012099006|261009223027099003|6133799003|18002099003|22082099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hKQkHNj83mlvNVbp6ERP1RMaiJtvsYuQdokdlkaQwmdOMDUJqnQpOBbuM91IP+G6HYXwgmHx0n3fuMqt9/IJAzSXYyMBiRW9FjgbMZFskNW5NNjO1K81KPNY1DOjuKeuDyf9OdtEsfVcJgawVDIDnucc08Oi+G3YvjygSyGwuacMz6W6OcEBnxFj36TKtWq7wbao2QHX4L0ii5lp5hlTFJ9OtalfsekV/2q+/BlCI2XterdO1i2MXaCaHplzLnYUE3TVE6z50J7OGezx0LzWTgDtc+pJQocY6GCJYuJyCXd6q1LM6KIlWQx5wlJEUs9v/PUi/XReKMNnKMpJHePM6yE5bkICOEWWkRvJ+1HHLYFzuFFfSUbADC5rDgF6nP7n5b6UCmWBOaybHNm24wOU16EUOk947yre265TZDPs8LkvUWQ7+MPp/bIpCTNHpktQ8D0OqmZ76EMGJ2tIkApi1ifXh9ABJDOaLWwzX4YmJ+o5j8pTD/DCV3rvq7NvLZEAxKFgUs701zuXXtBu/uUPabVLQ+XlR/lkf/vhrSm8cpK6ey5y/DkBZw4Pt39w5LMQPrnmsEG39AmUGhQNtjKONF9m6AiyGYIvzsh4KKBCzf1zQR6av0r4OF/jFbYmFJ8K
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(11063799006)(5023799004)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?h26T4p91yOd1Y341X6JZsxS4mB8SEJOYy4Sasirxt+J1+Jbeui8DBCEZwkq5?=
 =?us-ascii?Q?mcumah8ldUcTXES+GY9phClpbNn+ju5vpyArevSE38JM/pCFK+IRNhhAcYZo?=
 =?us-ascii?Q?P2lgXhUaJUo9rprcr8rprkHxsg/B/0eFzjQYBF41B+wmwE3rkiYpIvoj/eDJ?=
 =?us-ascii?Q?oocOmW5XKise41R2cL9MiAEd9C/l8mfUK1F0oRxv2TIyWE6zf1t6uT8z/yE+?=
 =?us-ascii?Q?MkoH0HSqPmnDbdn797l4+t16I67a2s7zgdPx4TIhOSxLe4q5HPTvtZxp6QuJ?=
 =?us-ascii?Q?A29+mw4ffqq/uLGXJQcJNL3PDS56qcutovDbLddVdjv36FBXInjJ/qqlnDEN?=
 =?us-ascii?Q?ozifDbd+3tL3FOdwj1s/51j0rPnSEdLJ60/mW9obHrN6kW5rNFZAmPu6yIrx?=
 =?us-ascii?Q?03qm/uv3B3WZb/EdNn0V30lYtL7Pnks2pYqSvB8RBDasicUHrpavn74kqrcs?=
 =?us-ascii?Q?gwN3fFf6lHM0zoWUET00zW3wTcEb3EC+lsWsP1Vk8wk5+Azu26nXwVGKhODh?=
 =?us-ascii?Q?ExYorYPGbnySyr3D7QWzkVCh2P8T58owoyToJjUKYdr3g1v7Wg3OO5hiPTgS?=
 =?us-ascii?Q?/sI3IJI4H6wDBNHlHD5xlI7WKdHNhw6BnptBi6il8pPp46BXp7JLpaHqdHKg?=
 =?us-ascii?Q?QgTkdcfesZR0weL6ADGbzVdz8pZM4c8FbaZa4JKb7uR6JQS8XOaSGmYM5TkV?=
 =?us-ascii?Q?LYD2NmmMTbc/zO1/LClPveIevdIwhtGHPqM6Cv1z3mzNWFy1A99MnIxBZz95?=
 =?us-ascii?Q?TOW+EUC8vjS3crubl98ksrDgHaEJMp2mT1bPw0Gmf+w+j2Hq5jFl57Bh/jv1?=
 =?us-ascii?Q?wFTzvFeTbeF+5VkTUsI451GNc/A3piwv0yoqpLp6FYMfOmIHIDiCY+2B+nRs?=
 =?us-ascii?Q?Y0rDhwPnZCXE4eJSSmbLog1OvXLgriUd1hgbiivh2alJ7VfHRgAcsEhqr/CV?=
 =?us-ascii?Q?0Yd/04lJZQeNK6lobx/CKr+kn49vmi1geE7V59sSNwN7QlCPTPXZkBL4Nicu?=
 =?us-ascii?Q?pOGxsRG+XivCJoTxLBob6gd67MhDM6LZ0wAdqG/lW8Zc9E7sja3AMXB/u464?=
 =?us-ascii?Q?lvALAhA7O+1gHH/zk7EN7SJGWkg2NoSgjab8MsfB8LvLI1P6WMF4MmjUAm7R?=
 =?us-ascii?Q?ZVi3yh5nBgEMl34yaoqiylVbn6QL2yI+3h4R3ur0ijBp0aBPRArKTeA3Glq5?=
 =?us-ascii?Q?GAB3kwgyEe5AUDGfxqLmQJkWDbOtowXeX9UUBvgXwBfFwSRswrPdIDy8PhgB?=
 =?us-ascii?Q?A4NdvhPH1TwSNJGmbJDEDyNdxygU5C11HAjr0V/12CLFSuLt0XggDAXI3GCs?=
 =?us-ascii?Q?9juvMM9xAQCjkH20Z5Da9OP8QATwPgiGvVDnFn3bsE4uYaWqlQNa0iCpx399?=
 =?us-ascii?Q?GZbbu1qQXHGinEJ0ths7Dco/84zH+qwjb2SAB8yfjKdzy/5mF/c9vhEgs2Yg?=
 =?us-ascii?Q?2WGYVWeskVmGGGW86ssHVnHtySn8F6PMKqk2qYfX0DedgCfAx8C7chG9Bw7A?=
 =?us-ascii?Q?nm9XnCNVk33LkYiX4gAC13uywLVsEqvTiOdUauf7sfrtmSxnSGFezborqpSz?=
 =?us-ascii?Q?eirHe8skLHaE11+2tRk0FoNcJKEJhv2N05KQmxpVY6IFR1IPHPqNJCCtlJUI?=
 =?us-ascii?Q?5mxaYPf3Z6aoruaNFrctxl1MNdPtDS9LqB37JIJsQC5CA83YrxkGfb+rFiIq?=
 =?us-ascii?Q?oZDoudJUgfd3G9jaGdN36Ius1eGc0VfVNf/Atcvzm0GsmqHkjVwY1kmKtx6n?=
 =?us-ascii?Q?pS/1QfYqgOaYwnqnKOrxVGkANkV3vql7biozjv6GNowDgVdCysAd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63e0b72b-8ddc-4415-682a-08df5b49cd7a
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:54:25.2037
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K0XvRcY1tmscqDv0GMVbwdvf/qP0JMC0svFiAHUFqoNIaU2RwC8Q93sW45jNkgfUeePz+LfM01HtGjpF2AFN1Mh3xx6xF0Psq3AVl11uoVoMYCJUBOP+nbynqStf3Kdx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB12175

On Wed, Dec 16, 2026 at 07:39:07AM +0100, Francesco Dolcini wrote:
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
> 
> Since commit 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400
> bus width validation"), every 4-bit sdhci-esdhc-imx host on an
> HS400-capable SoC that does not set no-mmc, SD card slots included, logs
> at probe:
> 
>   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
> 
> The setup and the configuration are correct, and there is nothing a
> user should or can do about it. Report it at info level.
> 
> Link: https://lore.kernel.org/all/CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com/
> Fixes: 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400 bus width validation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>

Reviewed-by: Haibo Chen <haibo.chen@nxp.com>

Regards
Haibo Chen
> ---
> v2: lower the core message level instead of reverting 5cfc804ba9d3
> v1: https://lore.kernel.org/all/20261208142201.19467-1-francesco@dolcini.it/
> ---
>  drivers/mmc/core/host.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/core/host.c b/drivers/mmc/core/host.c
> index 177eed813af3..ef005f4a3557 100644
> --- a/drivers/mmc/core/host.c
> +++ b/drivers/mmc/core/host.c
> @@ -631,7 +631,7 @@ static int mmc_validate_host_caps(struct mmc_host *host)
>  	/* HS400 and HS400ES modes require 8-bit bus */
>  	if (caps2 & (MMC_CAP2_HS400_ES | MMC_CAP2_HS400) &&
>  	    !(caps & MMC_CAP_8_BIT_DATA) && !(caps2 & MMC_CAP2_NO_MMC)) {
> -		dev_warn(dev, "drop HS400 support since no 8-bit bus\n");
> +		dev_info(dev, "drop HS400 support since no 8-bit bus\n");
>  		caps2 &= ~(MMC_CAP2_HS400_ES | MMC_CAP2_HS400);
>  	}
>  
> -- 
> 2.47.3
> 
