Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291067;
	b=2Vup5RMpQE8Z9wo3lp/wsERTqe7Ok5Hty/p6x0LEvuuQ6doFDm2Bzc91SXGhjj9QbiXe
	 tIYDqa2aUYkV+1L/oRmUsNcUan4RrrG7QCfz+dMKSYDx3A5YSVtJS16Nx6qHCeADO2J2v
	 OAU2aZB8XvvE8IBJUvGav0+h0iz54XtAoRAtOLt3aI/FlfI26W4bd19CjK5XtHEIvmpEl
	 ryI8qLquToxzCYXs5b8br3fdvFpNMircqwRutYeym+aoyK9Ogjg0fRAYYO9q6/abys9Lk
	 THSchpmLrtfs/aLEs7Z895ZsPZTw7a5IFpspRTf1qTjyh2Y+wxxVcxMMgkNcZol7w5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291067;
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
	bh=8Impn4TnC1zNNHdMop6bwIEAv5l2PzsBgL2CmMwn/nc=;
	b=TMLHS+WoN7PuD7f4y4fv191X0a3k8yyMehhxokQFbXCpFn6HPe1wWS+jEu5DWpLme6E6
	 hI08/2XkmjCCNwzO/3vRbauckTVwnaN8KMsHrG+L+FN/D3XZZVMtstGx0KIaDuTpGamaJ
	 Teim6WOYRZjOlGoi5GnPIJsdwhAaFahGcptvN9OCPOf3RO6rjzN0PLZ2yTA82YSbjSmYv
	 E+/c6UFuaKGjBaEiutvv4v4630m+N5WmjEIDDyuFfSegntjYSi/YnZyQVHyBJqqWZnxDt
	 OXk5exnXRmUMSCOXOmn4MpDr7O64NXz4SRi7J6z5N7XRGoD2GtzxYtnEh/ItamUGWsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i5Pvkh98;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE54606A333;
	Thu,  3 Dec 2026 09:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE54606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i5Pvkh98
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796291067; x=1827827067;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=8Impn4TnC1zNNHdMop6bwIEAv5l2PzsBgL2CmMwn/nc=;
  b=i5Pvkh98V4k/cYqtEjaU8WgYVCD3w70T+2cL3Sz9GUYFNqkTAuolU7xf
   k1DRZNNwNJI+ujkABCIgOSQGyCHG26dQqfh9vnJpUDMsGR95XjxrD2VRw
   p/8hTZmgOQocpdTAn9k8lTm/uonRPDGf9pCEjVeG5A+kNju+0vH02ztg4
   LLGm05ZzsV1O0FvaTDqtU2xmRuaF8sUCV38rNRO6BCNE2OU9B7tubGYhq
   1HPHIkV1O2zRjCUnSw+wfwSA68up8nr9gKOioque4kB8I6QryIf3M24lJ
   R0Mgo4SqcximBwdV53/0YrWS4uuBbsIJis5lyNOE+GQXJpqYi2xNZx6Nl
   w==;
X-CSE-ConnectionGUID: /nnTF/bvS9aSwyeouipniA==
X-CSE-MsgGUID: aI3dfOS5SfS+KCXCJ10H2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5290637"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5290637"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:44:26 -0800
X-CSE-ConnectionGUID: aalp8IUPQXCoKdi+UWxBaQ==
X-CSE-MsgGUID: gzQs+OfxRmSxIy9ZW51eRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15528129"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:44:26 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 01:44:25 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 01:44:25 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.66) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 01:44:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EG6wzqfzHTCR7xoR6CqDTlRh/9J1rJidvyz1Y7DMJiy4xLIXk0/xgwy3kHZ+/T3PBLJyiRKgXNDQSlImYFtX8I6I5gpxnKrblCUAFV4UXyVE6Y3kUJ0g2x6tTeUtoOh0ux3srSzOqfZgphX327wwrMJ5oK1otKm5swynIvfB62kPJjyYEjTVHDTAkAakwuUmxSXwyQzc2Ge6MeEdfUmuZRan9CtmhGE4c9YzEheCcJTng5gFdmGdUAoPSYgzAy2eCsI24iUVo8lx3Jyl1GQdeu5K0Mp8OHvqNqpxEosTLu05Ll592hkyvKMbkI0wWwOLlXgPpF+OgnZYIC+85lC5Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Impn4TnC1zNNHdMop6bwIEAv5l2PzsBgL2CmMwn/nc=;
 b=yVNG1J8xCfgY1QC9aO5IC+gEMscKzQEO4Bjqw7vnnvxIZas+G93HHR04Uho5r5FuAUNwypCZguGgYVimtE0ReOG1T52Y3QQrWF7ER8LRLR5ZaX0KQ1q3GlmMzzAIG82Nmrhh4rJ6wridOK/1GNDQlRDPvWtZ9mCEv24rVcBLdN1xfEe3ji29Q+Z+1WfCQ42SyV7jG5w/fh1mq4APf12nS4+R/yluNOJPBuE9Xid6IjL1e+JVIIhCwGVoTgaT0zNWcX4wrm2O1B7R8SLZp72f6nSUfp7hUX1fNZTEtYnT0ASomCsSCXpjwLueVTkjFGJKp1I42Y7y2cbkkCOUikm03w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA1PR11MB6146.namprd11.prod.outlook.com (2603:10b6:208:3ee::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 09:44:22 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:44:22 +0000
Message-ID: <43fdd0f1-7a6d-4d2b-b8bc-2621319909c5@intel.com>
Date: Thu, 3 Dec 2026 11:44:17 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 2/8] mmc: sdhci-of-k1: Handle clock probe
 deferral
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell
	<troy.mitchell@linux.spacemit.com>, Hung-Chun Tseng
	<alan.tseng.cs@gmail.com>, Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon
	<linux.amoon@gmail.com>, Trevor Gamblin <tgamblin@baylibre.com>, "Vincent
 Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-2-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-2-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0214.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::19) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA1PR11MB6146:EE_
X-MS-Office365-Filtering-Correlation-Id: a538b814-32a3-4002-a5b3-08df512202b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: JBcI4tFhnErICnUq0JXfMQFcdgz+RX6ZHOd0GFDWOlc6YDg1KFWjOOqtsT7rDhfik1QoX1nBifvpVQG1Ewo0kPNHO7bz7LCrBTEZvjBZ4lfYK8fdIFkfIBolLSl2ruZwLqeKswmD0iitDjwOHKZm8CJWWg8cxKjYdxvbtc6lu0wZysZMPXcJ0XoPKrkUwNG3xA8X4FnfO8e7/Tt4DYFmvPTUYvykrL5M/l3l71DtqtOWc59iQdzi7p+HH3E47F949x51tsiUYTpDHwToGyO3XVWWRoxWD+NlyTX66vVOUosFdzzcFrLU/VJJfhXt0Pejf2xdza2CrylWvSvY8lKtEDl3SFoKvkSD1l2ZKd9MNfxV75mCDDvISdwhOgtoAM3LnnGJZvYzjvomFQqvLshzs8B8OPfauR4eTgdbjtVOhccG1nISKtFTLLwTbyGQRmcWoVkArhl8vltteWr+HNP6e765gitNEF8v047Nt/qDVTyCh5k2RJDJIRnW1j3Qrp4VcKwSV1unYqvzgs3Yd81xuE8psgxVp+DzTF1k29HPXZlXmkerhE+tq5Fmrr69Zd8bOPLAxiSLJKLPuQCH3QeCtZUVgf7tIk03qrwy93AItLKJWpD3OJ3AF/EdI5O1AK0zbywy9jStyAPiJ/FT9dhBngLN0a0b4eOMTS+iaTunyLA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cHNod1M1SmxLN3lMTFJ0VlpvTEJQYkFqNG5uY0NzVGVZeUY5TUFITHlqQXUx?=
 =?utf-8?B?eUJmU25UZVEwMHZkTSthOXNQeVVFUk92aHYrMnRpL0R1d3hxQVFuWVlhZ2hF?=
 =?utf-8?B?ZnF6WHlKTVhqemErUnhnWkM2RDA2TjhGYzcxczg2WTZsc2d2Wlk5MjZnakxp?=
 =?utf-8?B?WFhDbFRnUmllQldLMzRqWDk0SWIvYlpESWU2VlJQaTYxcCtSMzFoaVlBNlFD?=
 =?utf-8?B?TUFEZXFQTjNMT2xOVmdXMkJsdnM1V2FjbTluWFNybzF1aDZ3Z2ttQzhRSldx?=
 =?utf-8?B?OXNSL0trVGZHVHZsQ2dqSFF4RWw2bSs4NTNtVDE5R01IYm1TN0gxZWVRWlJR?=
 =?utf-8?B?UjNoRmhsaXhtV2VITjE4TTRhMWlGOEFPNjVMd01XbVVsYW5LemJmVDlLYzg3?=
 =?utf-8?B?QktOOWJ3eVlqb3RSa2dGTlhBWTJ6ZFdZMkt5YXlVZkxNa1RxWGhiamU1RFdZ?=
 =?utf-8?B?aDU1ZEF0bGJydFl3ZXpqYW9aTXBPUDBMd1VISUszTlZnVnM1eXlwNXE1UXkv?=
 =?utf-8?B?S1Y3bGJaMTBKTDM4S3o0YmxhMkxtZ1B6eWFERmNjMm4yYXhSS09ubUNDVVRm?=
 =?utf-8?B?S1lmWHVlVkliV29WQ1BFVU1IS0Q4enVLSG9aaEpDQUlnUlR6MnYwcVhZbVpp?=
 =?utf-8?B?cVcyODlUS3cvVG52WWl6QTdUSktVSnFmSnZhbVZRN3dVZUgreXltcHprQWho?=
 =?utf-8?B?cHVhanFnbXlHSU9TY1dsM29qWkNFcGdub2E4T042ZzM0TDVlUUdUdnExQkJa?=
 =?utf-8?B?T1pCeU9HMU1rUG1qNVFKZnJtSU9VWXJSVFpvTTdQUnNpRnA5QzZjelhHSWgz?=
 =?utf-8?B?elFyNTgrY3QvRGxrOElmR3JmZ3FLbFk4WStQcXNGOGJ1Um4vVzhSc1ZZbVJO?=
 =?utf-8?B?RUdsRkNQc25yWE52NEF1RWJ6cUx2QzVCdk5iUHdQbDhzbUhsNXY1NGlhV3gy?=
 =?utf-8?B?WXBXTnhaQVdaL0xQcTRaQkxIUWFkQThwK2NFb0tiV3UxNWdQV0JYK21ma214?=
 =?utf-8?B?ZHlGRHdqdGszNE8vOGhOR1c3M3dycVJuN2RDSWROUzY3aCtnMXg1eDFLbXVO?=
 =?utf-8?B?SWxiVkFDcW1jUEdCMkZobThYamRuMXpFVHdTVnBWNlBkVzdFd0lmaUNtV2Z4?=
 =?utf-8?B?ZmVJc0MwUW5nbWtHelhKZFJLZnVSbUZaWjhnTTladDdoaGZlS0VZYlVJZ3ZP?=
 =?utf-8?B?YWcyVDRsVVZ4d3hsaWNnYjQ2ekRsZzRwWFdmbjZYSEtkUWZkSTNPRHVCZ081?=
 =?utf-8?B?bHM1L1RjL2ZCUzdXcmFuemRLRFZrVkRuUjgrT1l3WVJ3R2drZ1YzMHZ5eGkz?=
 =?utf-8?B?QUljaEt1V2syVkJ1ZmpJRUNFWFpVNmpXbUNKUlN2R2h3aHY2U0I1STc2N1NT?=
 =?utf-8?B?eUJVQm5JbGFiVlhGY2pMcGhXaWNReFFJMGYxWkdCbFd4a3ZoT3RtSFlrNUNM?=
 =?utf-8?B?Z1FXL1FxYVFQbDFJcXhxSWdFZDBIdlZMcDIyU1FxRzN1enQyengyL3puMDBN?=
 =?utf-8?B?N0hWVDYxU1FJY1Rob0xaMVE2RTZ3cXJaRTF4QUcra05LSHl4YllCSm40NUdo?=
 =?utf-8?B?cUp4TEZWRkcreUh0eVA5TlVPaTRBc2MwUGVVS3hMOVpTVzlxUU1WMTlQbU5s?=
 =?utf-8?B?ekJzZmlkVTF2c1Y5WEFUTVg2UnY5c3RLSjd1YU5makNNaitCV21Ua0w1aFd2?=
 =?utf-8?B?YmpGRm1MSVVqTW5BNTNOckhIM0ZOZDZqVFRvR0c2ZmxtZ2dQMFcvdjY3NStM?=
 =?utf-8?B?UlR2eXBHaDgwRDRXcXl0eEFuZHc1dUgyT2MxNkxsNFpYRkVKa0QwdTJwVXVR?=
 =?utf-8?B?ejlubEE1ODhObEVaOERYVS9pSFFHbjNybHNHcUpkejZnTkUvb0lQNktGanJ2?=
 =?utf-8?B?NHFFZ0hiUVl0Qk9ZYUlEdUN0anZieklaNi9FSlR6RHhwZytNV2hXbm81ZWV5?=
 =?utf-8?B?Z3ZDak93bm1hSXZEczE5NVV1VlRxV2RsL0tNRUd1cXVEam81YkgxYWFINDN1?=
 =?utf-8?B?dTJ2NWFFelppcTBoeHB2cFdMcVNsY1JzYWhLNTlyRktzcWVpcDdmQ0c0MGgz?=
 =?utf-8?B?R2VpTnRPWjdKckQ3c2J4c3l5YlBNWHpwcDFNcldnN3pFTEtTaFlxWHF6azgv?=
 =?utf-8?B?T3l1SFBhTmNTeXJyamt6c2hHdUxyMHkzd1BabEF0N3c4bW1JUnVOYXNDb3ZT?=
 =?utf-8?B?cUdYcWYyaXBoaW9vb0pqLzBLZDdMWElWMmFLKzlGRGRFWmVVNUt2U0YzcFZv?=
 =?utf-8?B?Mk0zSUJIb0k2U0dMUXppamRENTJKb0M5QWhQbFh2WEo4SVFmNE9TUXJZeWsx?=
 =?utf-8?B?dTBodmQ2YVhkdXh3RWd2LzZ0cC9hcXVHL3IrNHZ5ZzY4OWhrSmc3QT09?=
X-Exchange-RoutingPolicyChecked: DjZsfN1SN+Qq8zES1oh4rIiknlWfZRtXKqdBNiMY6/E5TDVZAe/jiWUi0erRBsI8fJW0tGUEmRjGhPxwusGj0bYAPX2ZTiylTojkzWcQ+1lQBXKlRxM/vOPuknONWzKQVjvm+pzfcymb0XcH101HFt7dV9pwRqTMI/10R/0eV+nCw8PHd7aOju0AwhOAKzWqmXnL1foG8YmWZIng4zVCQdR2cA7tRRPbDVuwKZagoAFl4Mvj7WCNZA8FRKKDwBWhkyDJssP3z9bKlxlUqKgKPVSMICDX0T+PGww8RUFPNmvnQM3GzcvSO8LBT+5MvsOZfKePXYSAB6r7zgde6U5FxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a538b814-32a3-4002-a5b3-08df512202b2
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:44:22.7562
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u7bDahjiLtqJbUJVRXASzH3tifyR4OhUL5WW7P1lcfjgfIb54UirN+5fvWJqqT8z9GqhQZPH4s7imIuQQ6oT5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6146
X-OriginatorOrg: intel.com

On 01/12/2026 12:54, Yixun Lan wrote:
> Propagate the error code when clock subsystem isn't ready, so
> it will fallback to proper probe deferral mechanism.
> 
> Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-k1.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 9596d79fa97f..68b9958f8683 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -445,11 +445,11 @@ static inline int spacemit_sdhci_get_clocks(struct device *dev,
>  
>  	sdhst->clk_core = devm_clk_get_enabled(dev, "core");
>  	if (IS_ERR(sdhst->clk_core))
> -		return -EINVAL;
> +		return PTR_ERR(sdhst->clk_core);
>  
>  	sdhst->clk_io = devm_clk_get_enabled(dev, "io");
>  	if (IS_ERR(sdhst->clk_io))
> -		return -EINVAL;
> +		return PTR_ERR(sdhst->clk_io);
>  
>  	pltfm_host->clk = sdhst->clk_io;
>  
> 

