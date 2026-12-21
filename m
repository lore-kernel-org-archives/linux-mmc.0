Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797838906;
	b=Ej73RT8kR/JSxMbOxgr4Sq8W8gEFUJmUcHIyc0gnC+xMzEDbypNqDKLNG3y/9claBW1Z
	 E9uCggD8IShuBGTYYQn59GXwbTerHhb5N68snVYCzFNMZLsscKC4fDFzA2xUEq3gFzVOz
	 l0A4gHzxDDsPEJQEW73wAKDZzt4Ndf/V5DOtvL+/oGfjXoNP99Z+fx0azGiF5oYVRQNy1
	 EcP1TpUR9e90Keud/HZIfKOYz1a7oxXYSMJiCaiQI/qhqScMFFn6REvtoVHZNKWAhTQuS
	 i0vYH4qNjboWrtlBL5JgL9OuTGXvwLeSaeulaOGV0igGkcreLVvLaebK4VwQPeAu7zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838906;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=FSx3KgVAtzd7kSPgawHLxcqhrBXqAanL+W0lMauOCwA=;
	b=xMb4Q7icdYvQIwk0INi6kQkcm8IzEa3gWX600+TWGoXhIVc5MuQ/hGo2Jt+u+o+I1AJt
	 shspybPuy7oqq6uDpYNPBsCX9fd6WUTLvLNfUaMYTw7sWKcmQzxgDTJlAGR2hQ2O2SMjy
	 XONU8Q78rLKHmUA7FR7EcHlLh8aYTf7qT9GfSDbWEJXAMJnmbxgWZWlD+OAijISrkNkLm
	 VZBOEIRFV683UY5hpQQncLNdbinPWuYuTgshc+8oWrDW2mRpH52EOVBr5Dax8uYu0X7LZ
	 G726bHelD4mECI7/UIhvzFEhK2emtQOWR5TqGwoX0MthA8BIeQyx4L+NDtS2eOqB53g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XpMakX/h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D44606A683;
	Mon, 21 Dec 2026 07:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D44606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XpMakX/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797838905; x=1829374905;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=FSx3KgVAtzd7kSPgawHLxcqhrBXqAanL+W0lMauOCwA=;
  b=XpMakX/hy7IqO0hg3q1/POrmW4eiveo7kvlcOt+9UEWVNyfpLiNa/qsl
   jtS7IzZS60CnfkxhwL2tvDLzZyRGvTIevW+aQ8mCa0xZIPkwdsK+SUoBp
   SoyodyKZO+bfBlvLpiZmaeQuJiBPCVEue8s/YNpLEP13tndmMP9c7BNmE
   77F1GFevkrCsroD91PWStHbR2R1OjwAX46Hr4yBM4k9EMI5kuSKbccM9K
   r5OKFo7SkPGXJtK9ZTHSCyNEmFcqXQ3iR0ZzNiAuDexcnCZlIBsKqzFGz
   fAkyPbHWA/FhN0+w42LBqA8CUs1Vs1Dw1SCxaAZ4w8QhZYOJr+RyMoc+5
   Q==;
X-CSE-ConnectionGUID: CBHCp4HTR1KeeBZ7k6wMMQ==
X-CSE-MsgGUID: kuoG0JEITOCCHEZQLAmEqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6918654"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6918654"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:41:44 -0800
X-CSE-ConnectionGUID: PIC5ui3iR1ebmsBGCH+zmw==
X-CSE-MsgGUID: kzHNMSBSSEKnDuahRdwgRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18430702"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:41:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:41:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 23:41:43 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.23)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:41:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j64dYAI1GlQX2VOVjAmt+dWDYHajyd2wZWiJJyq62ANHk8Zew6fxTP3OTba/S5Eg4GKoEo5PJPZhvAG+GMLFsrXlZkJ56aauFgk9kdNoEiLlqa8NrHGvqpcXtloHt4/4UcdJRaZGw6TQndkUS+tWJhu4NWTJo6YpS0gO4aZrQ6DW6z8777e0oDztSvkeF0bs0YKP9QIvM1xybpjF4QRoAbc/fnx3a8mCeJam3D/rsHAtm0ehoaNx27JNdJwmulcLFhAZQWIFkU/umrywkSrnULZxlXM3Yxp9vdaNBKY+VaNpZs9Cn4i0oUeQUwOmjWN+eSGf5y21/6XDVGINU4o2Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSx3KgVAtzd7kSPgawHLxcqhrBXqAanL+W0lMauOCwA=;
 b=u+6DHqHOecnvFBEXkiPgjGnTzM3lS93WgSpBDnl0QIq4xaNCtWvP5l3jJcP1CBi4UfrUDMVmC7Xx6xYwhDRh8K63NuoNnZD24h9FMnI0OVXYD47rg6aC+q7su131p6pz2mRZmjyKImIccoHio398eRuf1VryLRboy1Mc1TtzPg8uW8HNQqz4ubvEGLl2U/XHLPVaR0cvG7+g5YG1S05wk00wfybAOaYEmTxeQja0gALWxnwA6V+ZegD/6MfALPFUlL+KTEGeDE81XpUYc9UjBIJBXrP4Q3VK/JnrSDGFMZk8gh8H8j8yxb4x8Nd5nhB6MfiV5QVM873SXaTV9Uqmhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by FT1PR11MB376285.namprd11.prod.outlook.com (2603:10b6:170:3d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:41:39 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:41:39 +0000
Message-ID: <2dc06529-95a0-4bda-814e-5798d15aee87@intel.com>
Date: Mon, 21 Dec 2026 09:41:32 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
To: Artem Martus <artemmartus2012@gmail.com>, Kamal Dasu
	<kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>, "Broadcom
 internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>, Ulf
 Hansson <ulfh@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
	"Stefan Wahren" <wahrenst@gmx.net>, Andrea della Porta
	<andrea.porta@suse.com>
CC: <linux-mmc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261211-bcm2712-emmc-cd-power-v2-1-d0dd19cb157b@gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261211-bcm2712-emmc-cd-power-v2-1-d0dd19cb157b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP195CA0002.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::32) To DS0PR11MB7215.namprd11.prod.outlook.com
 (2603:10b6:8:13a::13)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|FT1PR11MB376285:EE_
X-MS-Office365-Filtering-Correlation-Id: 983cedc1-a69a-4974-c279-08df5f35d905
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|5023799004|11063799006|3023799007|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: aSTEbgTDfrUOi+KRBuJb4OqXcCC+fngacoRDCMwxOphP5EuepbMH6LUUS6iKxQ00ySJvT53Uc8TczhdTZ7FWazStCVNbbA0nLNWQriNXUl2q1v/XmMpCTwzTDUAzOxZsmlG+uezyAMK963jT4yh6zsr8yuOuosJa9zxWr1pUEck4X5By/NUCVmEvj1mVwY0D1B4uwsL+bzA5R664doksXWle91AL+wVcUe7pGcKZgU9j1KpfBPIQRT8Fwj+czFF85ufkpF60aqJ/8rRbc4d7/ahpH+waLT1OG+JlOOyKNBvR7pyV+6oRNjJ1F2NB+WkmUCEzyKP6wkPlGWo1aOqKdyxzSdoIUt5PR14RlXGThrlaqaL3UH2636bwSg6K8n9XJHj/NBYe7/kgRBB0zPF214uOMaK7Mqz9RNGMg82sHW9kxyO9Qzvm/MJTfmpPzIAbJXILKS44ZRZyHd9393KkShBXaaMEMKHAFxxWtdfb+XfZ7SJqtgaS/5cuSR1nrN11k1+m9rddGvOjf9sBreqteKGe9TGfBlWV5uMhiltk83e6v2tNvWt9J80hxONzXskm19MGfRnxnfg0fYQV1SovWnX+Dg2gkUq77FLIMT2FHN+16PFmEkCptjPKcRyD4cYJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(5023799004)(11063799006)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NjhuQzJyejA3M2tlQW5qYVArdkE5T2RXbm1ycnM0aFJwWmRBMDkwZjI3dDA1?=
 =?utf-8?B?ck5nUWkvZ2lSajlBWVlpc1AwQ2lvUHJkempqUWFXRC90dFNENzNSM0hieVVm?=
 =?utf-8?B?SEc3bGcyek1Zc3NVckx5WXp4Z1VBY0FjTlBweU1OM0xmWnhrNzBZUlkvWVBL?=
 =?utf-8?B?dHRvd0xwNkRXVVRJNElkY25SVFB6dldyNGRlbkVEZko4NmdpeXV3UzVIalNa?=
 =?utf-8?B?YXNwQStiZjJrMkFhSnBiUFFWWXYxcHlKVHVMTkVtMWxzYU1INEx3YjZJUTQ3?=
 =?utf-8?B?Uzc5Y1R0c0dhV21xUXdOalMrazNxbENiUWFrQTIxUFhEaGhqM2d6dko3V094?=
 =?utf-8?B?OGJkTWR0WXd5SUYwazdTa1hrTWRQSjNlZHM3M0FXT1hRdHd2aklJNHRtTWMv?=
 =?utf-8?B?RUxIZndIL1hia2J3YVNwbzl2MnBvc1dDRFkrRXZPUUd0MmZsVCt5Tm1UbEtj?=
 =?utf-8?B?bkl6cldwVlJsUlhQQ3Q0Yk5Sc3JXOTNmN0NSTDk1bDFMd2Yxd1Z1UnJCYUx3?=
 =?utf-8?B?TVc5RUVIN2hiQlBhNWlQU250cU5oWU95RStTajh4NzNTNTF3MERxeGRhRkc0?=
 =?utf-8?B?TFlWZmdDeUtzK21vcmR5RjMzZHcvdjQ5NHJaZHp4dHF5RmlBeG81YlZyQzl1?=
 =?utf-8?B?TXo3V3NsT3dxSHFKb3JsL1ZsaVZUUGtkMmdHcm1VK1AzOXlvYzVOY0Z2K0xF?=
 =?utf-8?B?MnpiNjgrWWx4OFRmQVduOHk0VVpPT1lpZzhVb09IWTUyZTE0cFBvQjg5RUFj?=
 =?utf-8?B?S1pNcFBCU2hsQXRsME10ZXRVdmlXbXEzcENtcVh3emhiNjdHemR3ZWkrb05i?=
 =?utf-8?B?dFlpenowemsvcFV2RVZtS0NMOGE4TWV1aDNvWWkrT1YwM2NrcXpqWURZUXFC?=
 =?utf-8?B?VUpnLytYWGFWcVc4TlBRNzkrNlZUK0c1L1lKa3R5UzhMdlFNLzJKcFYwQjdv?=
 =?utf-8?B?OHJKd3hWVlVnYktGQjVFalZLcVJVRzBsUjNUOU13MTFxTWRsU0FkYVpqZDQ2?=
 =?utf-8?B?UXc0MElSNjluV2tvNlo1aWQyaDQzVWk1QmlyYXYwNlJEdi9XWFAvK1VSWVRB?=
 =?utf-8?B?S2gyQVlLaFVXbHlXZDhadGlOYllSdy8wd2FBWHN6Unc5ajV6Uy9BY2NoVFlP?=
 =?utf-8?B?MWcyaDAzSCsrSysrVkZNMmg5NURRMGJsSUVGQlBpQUFWbkxFTkNDeEtuZktq?=
 =?utf-8?B?UElxVUlzb2puclowYkNSVE5KNGlyRlNMUlQ4aWN5eGNaelNFdEFDYVUzTlJW?=
 =?utf-8?B?Umwra0N2VldXUnZGbGdzUDFURjVtdk53cE5ER1NjeFVsWHJSSFJMS1FJQk9J?=
 =?utf-8?B?a29OejhoaUF2T0YzRmhnRTE4UGN2am0yUmxtdnRodFFqWEpidGhSSythSktJ?=
 =?utf-8?B?ckpOVnFpRnI3U3hKRjgzQW52c1o5N3RHMjh6QnYvM3pnZ0pRNmo2VVBPeUUz?=
 =?utf-8?B?OU0vYytIYmppR1lTUitFNHVWTExjeDlsWk9FWWQvbGxNUE1MSVhQeFlFVlBL?=
 =?utf-8?B?MVRROTlxQVlQOFZKQ2JvenJRaktYSGlEeGw3NGFoVUUrRCtyTzRJYTVEK2Y4?=
 =?utf-8?B?cUFyNnNNdmRzdnVPdnIwV1ZpL0xFcVhiQXBxTDhHTVNkcHltZFk4RlE3MjNM?=
 =?utf-8?B?ZGZHK3BVbEpZeW1pQXBzRWQ0QjBPWkpFY3o2aWZCR08vZFdKUmljazZxT2h2?=
 =?utf-8?B?QU9weFNNYU8rWDdFVVhMM0JFS0ltd3o1VTNlb3RPNS8xNWZHVDU0U3FueHFw?=
 =?utf-8?B?em9YUlB3aXprclI5Q2tCNXp6c1NJWEtzOTBLS3VZYmlVOFBwdWhvNHpwZ1dl?=
 =?utf-8?B?NkxYVVBkYlhHZEVISXdMeGhkUnBsWVhwcDQ5STlxS0hYeXBQcjRPb3Bsa3JE?=
 =?utf-8?B?ODdMcFpiM1FFOXNBQ24rbllaaHlMc3hMMmNDNzRzcW9TbHNVSW9YdlYrbkZU?=
 =?utf-8?B?dWZMMG9lM2JRMkR2WmRPbU1xS0ZkY3RSNTc4UWR4ZFY0TjYxUVBkMW45c0Rk?=
 =?utf-8?B?Z29hdytmM2pPcWxTN09FalFrbGJKVzhxSW9mODVFTGdkVWhmTlNQbVFteUhD?=
 =?utf-8?B?VEtkWXlISmM2TnIrTXl6U21mMldYbC9mQXBoUmtwcGdjTjFlZU1PcUdtVndM?=
 =?utf-8?B?QWU1UEFBSlpndzhuM2JLdEUrdDZFTTJYSFRGQVdHL1dMSlVFQTJqd2hhWFlU?=
 =?utf-8?B?TjM4bW53WDExRGpjY3lRL0ZwVm1QL0hITmhiMEJVdGVuZm5MaXBZUllmZWxT?=
 =?utf-8?B?Ykk0VmREd0pIWE1QWktobkxvOS9yYy95a0k5NFFONHZtc0FZNDNwdWtrV2Fk?=
 =?utf-8?B?ZGVXSGJORmFDYi9zVlpaRzhsanBhSUpBaWFnSnRWRlN1NlpDQzFneUtmK1dW?=
 =?utf-8?Q?O2PHl6NAi7jMiCW4=3D?=
X-Exchange-RoutingPolicyChecked: a62lCKriIdnwgW1GQj1UE6DbnzNWci94/7Flopn3OEoUmkm/MiHOEJDENvaXHc/45km0Myoyz1QnAs9rXcqURkSRbnrcKbniOyZteIqWUyHQqrMIPoGXSfC8ye5OOnJQ2gE+snIXz/iJwmhnaJLtZxOtSoln2SE+wda5hwVrRAwIB5K1in+315gNRI+2mp3P8ntb8Nz/16d5xRHFQG+skhpO/pS7Q7xdaUA8eWvDgxlNt5JO72aRWLwnFoCbjmrJXyFGcjKUvuhab4RSGH/nVp3MwqOk+/TDXNfZPXe7xeB7wPtp+3ydUu3Z3VWy94Q6hPPOJNY7GbcBsHeS0RVm4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 983cedc1-a69a-4974-c279-08df5f35d905
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7215.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:41:39.7185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ie0tYNYEU6fmtn12yMOh3hYaCybWuDau+ugHG4sJLHhB8Yn+MQ3Nqg2VHBtomszOP3On3ZvA3lr3a6gXazOFQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB376285
X-OriginatorOrg: intel.com

On 11/12/2026 12:34, Artem Martus wrote:
> For non-removable and polled slots, sdhci_brcmstb_cfginit_2712() forces
> card presence through the SDCD test override. If the bootloader left
> the override disabled, as U-Boot releases before v2026.07 do for the
> Compute Module 5 eMMC, card detect still has to debounce after cfginit
> enables it. If SD Bus Power is switched on before card detect reports
> the card, the controller clears the power bit again, and
> sdhci_set_power_noreg(), which caches host->pwr, does not write it a
> second time. Every command then times out until the core power-cycles
> the card, which delays eMMC detection by more than two minutes.
> 
> Before powering up a slot whose card presence is forced, wait for
> PRESENT_STATE to report the card present and stable, similar to
> SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE in sdhci-of-arasan. Check the
> override in SDIO_CFG_CTRL rather than the host caps: the core adds
> MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO without an
> interrupt, as on the Raspberry Pi 5 SD slot, where card presence is not
> forced.
> 
> The problem was diagnosed and this patch drafted with the help of an AI
> coding assistant (Claude).

Not really necessary to mention which AI coding assistant - it just
gives them free advertising.

> 
> Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Artem Martus <artemmartus2012@gmail.com>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> Tested on a Compute Module 5 whose U-Boot leaves the override disabled,
> with the same check and wait on the Raspberry Pi rpi-6.18.y kernel:
> 100 of 100 warm reboots found the eMMC in under a second, with no
> request timeouts and no warning from the wait; without the change, 10
> of 10 found it only after 134 s. The tested build differs from this
> patch only in the helper's name and in using dev_warn() rather than
> dev_warn_once(). Mainline has no CM5 device tree yet, so on mainline
> this is build-tested only (arm64 defconfig, W=1).
> 
> Raspberry Pi kernel pull request: https://github.com/raspberrypi/linux/pull/7836
> ---
> Changes in v2:
> - Wait only while SDIO_CFG_CTRL shows card presence forced (TEST_EN set,
>   TEST_LEV clear) instead of on every NONREMOVABLE or NEEDS_POLL slot:
>   the core adds MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO
>   without an interrupt (Sashiko AI review).
> - Warn at most once (Stefan Wahren).
> - Shorter commit message, test results moved below the --- line
>   (Stefan Wahren).
> - Link to v1: https://lore.kernel.org/r/20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com
> ---
>  drivers/mmc/host/sdhci-brcmstb.c | 42 +++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 41 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
> index 7c17a3cd6a6c..e4171cf8a7ad 100644
> --- a/drivers/mmc/host/sdhci-brcmstb.c
> +++ b/drivers/mmc/host/sdhci-brcmstb.c
> @@ -293,6 +293,46 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci_host *host)
>  	}
>  }
>  
> +/*
> + * cfginit_2712 forces card presence through the SDCD test override, and card
> + * detect then takes a millisecond or two to report the card. If SD Bus Power
> + * is switched on before that, the controller clears the bit again, and
> + * sdhci_set_power_noreg(), which caches host->pwr, never writes it a second
> + * time: every command then times out until the core power-cycles the card.
> + */
> +static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct sdhci_brcmstb_priv *priv = sdhci_pltfm_priv(pltfm_host);
> +	u32 forced = SDIO_CFG_CTRL_SDCD_N_TEST_EN | SDIO_CFG_CTRL_SDCD_N_TEST_LEV;
> +	u32 want = SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
> +	u32 present;
> +
> +	/*
> +	 * Check the override itself rather than the caps: the core sets
> +	 * MMC_CAP_NEEDS_POLL after probe when a card-detect GPIO has no
> +	 * interrupt, as on the Raspberry Pi 5 SD slot, which is not forced.
> +	 */
> +	if ((readl(priv->cfg_regs + SDIO_CFG_CTRL) & forced) !=
> +	    SDIO_CFG_CTRL_SDCD_N_TEST_EN)
> +		return;
> +
> +	if (read_poll_timeout(sdhci_readl, present, (present & want) == want,
> +			      100, 50000, false, host, SDHCI_PRESENT_STATE))
> +		dev_warn_once(mmc_dev(host->mmc),
> +			      "forced card detect not settled before power-on (present %08x)\n",
> +			      present);
> +}
> +
> +static void sdhci_brcmstb_set_power_2712(struct sdhci_host *host,
> +					 unsigned char mode, unsigned short vdd)
> +{
> +	if (mode != MMC_POWER_OFF && !host->pwr)
> +		sdhci_brcmstb_wait_cd_2712(host);
> +
> +	sdhci_set_power_and_bus_voltage(host, mode, vdd);
> +}
> +
>  static void sdhci_brcmstb_set_72116_uhs_signaling(struct sdhci_host *host, unsigned int timing)
>  {
>  	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> @@ -342,7 +382,7 @@ static struct sdhci_ops sdhci_brcmstb_ops = {
>  
>  static struct sdhci_ops sdhci_brcmstb_ops_2712 = {
>  	.set_clock = sdhci_set_clock,
> -	.set_power = sdhci_set_power_and_bus_voltage,
> +	.set_power = sdhci_brcmstb_set_power_2712,
>  	.set_bus_width = sdhci_set_bus_width,
>  	.reset = sdhci_reset,
>  	.set_uhs_signaling = sdhci_set_uhs_signaling,
> 
> ---
> base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
> change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d
> 
> Best regards,

