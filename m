Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849088;
	b=QAqCQaUzcM0kSUe72n41zpJ1XuDThhd9E1ptZYoc9MN512xjE6VSOhuqY4NNMr9fWs7I
	 xgSRiwT9u/Dl/YeOPxPc0DsnYWYwitXyqbHyM9yvrGjEOyc2Yur1En+Gqu//nq0dxwUDO
	 Dc4X/3nwwPTadB7lhfSqdZAytD0EoKpKHaOkP2lt96l8MfarAK34Dyw+92sz51eK57V8L
	 6aF/yjqDYxMfg3JYM103u0lrbiy3D/1J+Qoe/6SHSaQzUFuGURnFw0+vwA7RgF/NsjsfR
	 ZZ5UbQtnhmybrceCcEbFdIx45gLEckVm+1YkpqtAQ7ncWotr2ek2aZ0dgY7g5gNO1fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849088;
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
	bh=f+cjlA9tdoHJOXVX9BHpks8TBSnjP6Fxix8oCpA0Vsw=;
	b=um2NiI2AfxtdDneyfAvSaOgUGuERYFBmIcSPIy628XChHO5DBySl+h07gRZZ7Fvbzp3S
	 aYox0UVWxrwrso62JA3Uuh+YiyMW0oOQnvja+laEMycIW4iz6Eopk6UGODcjL/tnLJkE0
	 4ZI14ynuyOvy5MKIgT9TJX8kQ/7+HsoCOQVqAyRPdBKiL92kJK7kXEQVfwXwMNNY73IGU
	 B6qPxsI2wag0uTKD4wKrstkT/QYmAzQgFIcyj7IjUIhZmSgujg6OcDnq2DCXBvNH5nSLK
	 +0IjlMyw9kEgQPwL/aiBAKUNkp6lvzw1ezHSBMx5/iQ5/mOEbx01X+yh0Opvc6uK4xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GhMbZFfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE46606A31A;
	Mon, 21 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GhMbZFfE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797849088; x=1829385088;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cBQ7ALPkPNGtpXTw+ZWVg9B1O9Sbp4ve8XX5/axjaV8=;
  b=GhMbZFfEpcsxEirw4lvNmw41/7PDq15mTSGwPRL0xUABWI2clPmWOOv2
   gqcsrqmbujp5wtAP0l6qRdy0Q4NsRqGImE8btuU68SNRr4uBjMa0GUUYl
   EbOgu9fAAe5Jg0GI2YckC7D6MZeIuDqTFYKCz60jhQpfrmigiGUWh/k5Z
   Szd2g7rm9ZCdGTbwaOXC9O3AjXpURnj1CeB1x+jFFV6/aKlAX/fnzLmpa
   CjGjXje59VOf9zihzit+o18lpsMIDPEf9kkVqD+HVK4V0hHC3Ecz2FFll
   AWOd+gejiJMsrWd9MPXFCl+8opR0foxF2AUGhvY+i4CmtqKlH1wdiWpFm
   Q==;
X-CSE-ConnectionGUID: +iEvCoP7QMCyZwXlIjgY0w==
X-CSE-MsgGUID: hwBZJ8/BQQiYIWaHT8Gtkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="1689488"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1689488"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:31:27 -0800
X-CSE-ConnectionGUID: Q7nBBO1aR22psW0tv2iAGg==
X-CSE-MsgGUID: 9qBs5mJHSB+8hFWNEMUwiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18954868"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:31:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:31:26 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 02:31:26 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.64)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:31:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sPoIG+iQh+YNn3+cCCfS5kJzwPqKpZ/D3PzpDySmZgC6eZ2q82OeFBz/FkTS5Z2FixNfFeJsiGil2c1LHsgSsf5npfACcEkFuwAHpIXDkPAVBDbI+bh9o6r1IH8iAjIWQjRepXu8cQXB98qA+uBHzKudro005WAlTedpi7n8aVe7Qa98g/gi1WGJ8XXp4QBgAwxuQRqc27/GYaYZBeDMFZS2j7r1K9RQhdMVRPe1kDGevLcaUopd7EEZ5xEpP6+eYXABwLhu0fPmImnLQmzXIGw7/Z9LzzLYXefxLV1esA7GZG9Eo1QhdgXClS9ZZ03iQyCGqqxGVIBcsmUjcWmq4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f+cjlA9tdoHJOXVX9BHpks8TBSnjP6Fxix8oCpA0Vsw=;
 b=CrC8K8Xvgw+/BMQ8EwJXMZrK73KvW8aXk+CpRXdXRnsrvfkLeLXzjts1gW9GFuAyYlIGC4kN50rFD2iqXWZ23heVXfdoXSKFGuWan7xRkdGVaHEUC16zAOmzoYCQCcpMoAG92JSQWawrL4d+cSypBokdzuu5BxejGLtnxArJYKSC9CMxCjxSBNtYgTbPJtUsZA3x49n1U79kLFwYabPHUhq93D5Bm6BPi85/JT4MuxUgenq6jfFE+21jPfWt0nJd6Bymbb6pilcu2HeWNE1SED8V998uKDKtw6HyEuT37Uj29kWaoD8xLbz/YIodxnFmLNwtn3BFz2PA3ZyoXDIf8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MW3PR11MB4604.namprd11.prod.outlook.com (2603:10b6:303:2f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 21 Dec
 2026 10:31:23 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:31:22 +0000
Message-ID: <a921e837-c8af-4054-ab38-71d4560a82f9@intel.com>
Date: Mon, 21 Dec 2026 12:31:17 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] mmc: sdhci-dove: check return value of
 devm_clk_get_enabled()
To: Ziheng Wei <zihengw03@163.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261216-division-muck-85748442da43@spud>
 <20261217155652.552816-1-zihengw03@163.com>
 <20261217155652.552816-2-zihengw03@163.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261217155652.552816-2-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0040.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:468::18) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MW3PR11MB4604:EE_
X-MS-Office365-Filtering-Correlation-Id: 524b2e05-7ea4-4ed1-98da-08df5f4d8ef7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: y5Mbj+x/FFbQkGX+D1knYGlI3yRHNUAwBPliJJctR1hdd2ffB2bLQ0JHZnV1m0ozszU2zOQ5HRCwFdD1bJpY6bh7VClJRa12H7oz0fdz30Un07LvcKnShHOrpwZO6ujqiU66HmO7VzZvIwzlyH0d+zcz/Sd0yu2JYBuTAj1gmUJQoMITiPM9V5CESG9MEyPTKs1rodLVS1eEsX6mxegKSbJAp+oHcJNID/+j20J/3GunETe7tWb+Wm0IHC3HlT38ySY923V4iTNBLnjSrcHayfazL+yxjIX7OITxMJli6Am9tKudi9JMCVjf3IJd3apOvhhQfpa53oD4KjQy9xJfXPL7dmMQo96TbTe2Bg4qVeXkUSIrHtoysU03I4b6SnWhkusYUXzQxP38TR5WEufBxex6tipwP2Ld9rf6fHb8wTzXtXwWy5mf3SaXKJUk/8vr4Qm1hnz7DR978zwNrzdNsSWabzf8IEXY7v1B0WhWkb5jjVJzY4gDRnqtzJ1RBfMc2UFps4Shkjq6UamW/zQPgHxIBWisyjBYAB08ncNy5nay5N3X13KcONgVt8pLQAd+Katasf6EpJGloCSn+6h5ZD7GvMWukZmBwTGyrsmxFlxhLswJaWkAu3QXbQSyJkQ5
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEFHOFRtNmFwWkdsZjhZWjVONjRRcW4vOHd4a3BTclVrTEFBZnIzVDFGa3FG?=
 =?utf-8?B?TXJ0U0xEa1dLNGlFSFRHRm02TW9wMlF2Z1dJV1FCNmJUdTcrc2hUOHJHSm9s?=
 =?utf-8?B?dDJ1eXpQcHlScitCQlMxQkdxZ3drMXorc0VYdjAzS3hVOGs0Y29PWFRTUnN4?=
 =?utf-8?B?Tit2UVluRVFKTWxpSDB4dU84NW9jNUZPOUQyYzFEZWU1TVhSdlY4UkhITW4x?=
 =?utf-8?B?UzlGamxiYUcyK1Z6dmJybW1wYnJiUFhqa2FzNW1jaGVYRTJWRmhISHJUa2ZM?=
 =?utf-8?B?RFF4Y0hidFFrYzdYZDJYQWlxVGdldTQ4aE9IeFdzcVMwSHpCbVhZMDBlUEdY?=
 =?utf-8?B?RXovL0hpRThTakJLOHRkb3phNEYwUzBmVnpPSTlUay9mRWJteGl6eDgwU3h5?=
 =?utf-8?B?Z2lYRGl6dnZud0E3N3BiOUpWcnlBM3NCZWExb2JsRUdValpmZ0tzMXNQQmo0?=
 =?utf-8?B?ekJuYnkzVDhLblZRUFp0RUo1ZkNxcUVSMitJa0dKTklHN3NnNWtEcEdJMnFV?=
 =?utf-8?B?VEtlVEkzRXg2Q1JsNzl4R0E0YVg4ZWdNR2h3TGhFbjVLTXZzOUZIVUF5ZGY0?=
 =?utf-8?B?MmlwTGpaREdyV3ZKa1lQUnk3MHZBRTBMS3NKYVJrZElJVFRJQmMzN2w4YzZi?=
 =?utf-8?B?c1M5Wis1RWNiQ0FIS3cyWndlendkUXM1Wm5TZzN4SEU2N3pXeWRBeks3eFFi?=
 =?utf-8?B?S3NkV2hMcEMrN2phNk81T0lENXh0NXRzajN2a0swc1paWUphcUVENnhOZ0Mz?=
 =?utf-8?B?amlza1pQV1J6cEg3Rzc4bkFGMXN1ZlY3QmhYM2xBblNVdmwzb3JXeXpuRSsx?=
 =?utf-8?B?bm9WOVgwT3MrM0xPTlN3dWNlSEx3SWlnd3hPcEVuN2RqSVFCTG1rekZaUlZo?=
 =?utf-8?B?MWptTTZRRk1pR1UzTWRiQzJVUW5NNEFmbVFDQmkyaHgvUUUrSjVpbnV1WHFu?=
 =?utf-8?B?aDJtNS9hcFcyMXFwZ3ZSTkU5S2hOUHVjWW84YnlkSDFNTWNWQ1RZbFFpNlNT?=
 =?utf-8?B?YWFKWjVlcmFSZzVmSW1DL0RMOTZxNlBDdHhZSStjODZRM2dKblZxbzhhdGp6?=
 =?utf-8?B?WXUxbXo0dkJYKy91RjhTTUdIOURzSkZZZUtndG1GTUFoZ2M2R0RlQ0FOdlIr?=
 =?utf-8?B?SWFsWTE3Q2VuUXVUbnBvRHJwMXNiUjVHNnJhT0Y2ekVOUlp4YjUzYWR6VVpi?=
 =?utf-8?B?WklmSVd4T3VKZ202aUFUZ3hSSUYrRjFDMnZQeDRSUlFDSkhZa3F5MXYveGY3?=
 =?utf-8?B?SlFUMEQ2NWNGdEdvRWdRSkpKWlRITHhXK0hoODAwT0pSMlZMOHdKSnpEN0RU?=
 =?utf-8?B?bTBpdEJxVUJSakdLWnVPMEVUUFNpWGpuWkVoTzJPbWdHcGYwUGJ5U0F2TFZW?=
 =?utf-8?B?em4wK1dVS1pnL0lpVHQ3NzA5V2pMbTFNUWlOQ05BWkltUWdCZEthS2cwQ21D?=
 =?utf-8?B?SXdzajduYzh1U1ZIKzgxV0toTGk1MWtFZmowOHBjdE5QaW1tUzl6c010ZVVW?=
 =?utf-8?B?bDJBUVk2eXZ0akRxaldmQm1HTWcwb0xnQjZmU2s4UEREM1Q5UXVIQzgyci8r?=
 =?utf-8?B?UnB2MUw3QzhNL1JGdW82a3lqT1dGZE9zZEFyN0xqMXdCMEFPTmxERzUyUVpI?=
 =?utf-8?B?TS8zdE05K1IyRjkzVDQ5cHRpMklPTmpsODhZaUlYdTVHUUNTY1BsNkZPKytu?=
 =?utf-8?B?RHVFWWtFQ1lXY3RKTllmQWNYSlpHODJSZENoU2xLaFZocUZoM0FRZENYcFZ6?=
 =?utf-8?B?RXl6UXBzeHpyMlBNNVRxVmJUMC9MdXBzc0crTnNua1ZJc3krc2dETVBCek5X?=
 =?utf-8?B?U2s1YStHZWJTOHRMK3h1Q2dFOWhrTm9pNkNVbzloUHV3YVRPakNzOUdDT2Fa?=
 =?utf-8?B?SkFjVEVjSjZSUzNJbUhzS3VnK1orQ3JrUGJKS3BvWnVqWHEraWJwUXhrMy84?=
 =?utf-8?B?cjVlM21rR0xBc1Q0WGE2UFVoV3V0Q2lBSDdpbTdzY2pIYVN5WXI0SG1mczhs?=
 =?utf-8?B?QVBXTmpnZ0tNRThtbk9DZWhYbU5lYUo3N0pTanNNZkFHSG93SytIOUNUSTJt?=
 =?utf-8?B?eG9PWVhldzliazFzS1lYQlNYZ0UvMVVvUjhnVTVTNlJEbVlrQzNtbU1mS2Nl?=
 =?utf-8?B?SjlTNEVIM3ZRM1V2Q1Njb3hYcmxpN0pxNE02SlBiUDMwcHBBQTdvSDZnOXRW?=
 =?utf-8?B?R1NMekIrVzFDM3pFZDhWbmRGTzJYMXYwWkduQWZkalJrT2dXNVEwZkxMTjFH?=
 =?utf-8?B?UlBnQVZFTmQrOUx2NHRXMUdDL1RFWUZuM2syTFAzQUN4QjQ2akMxdWhrYmtL?=
 =?utf-8?B?MXU4NHh5TTYwMWkraSs4bG5SWlk5NGp0Zm5HQ1hFZUZub3pmcVYvSjkwQUpO?=
 =?utf-8?Q?bVYjuZHQmOU78a3c=3D?=
X-Exchange-RoutingPolicyChecked: KOCZfH9AgLSj2YHNUFFkjlfGD3vIf897A3P+FSBF0IRLoRpHFUIBABNQS0C4TBLcYtQqFjsFqbKU9mL7qKR99yv8SO7XJqaJqmEZxRtNVMmS9ggH/cFctV8tmbgRVKibc3CBoLH4M3F3wQgqvgu/lLHGdfDHJHQE51xAOEpb46GQTYgpCyGqlTPfOSMzNjArBgx2y6aPOOLvjrZSX5ukPEqti2OmUUT20GmPFCfFPoB5IFFwMz6xGazbwZuaXh5iUbXJrlis97jixtc4UzZmM2xEu5qsEDKb/FDKmx3RU3ERYyAgnZ/QKaH9BY3nx4Ae3ZlS2FPKfamaT7t3H763Ug==
X-MS-Exchange-CrossTenant-Network-Message-Id: 524b2e05-7ea4-4ed1-98da-08df5f4d8ef7
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:31:22.7423
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nj28dH5PPfYFaS0k0Bt1GZsvaihbQlBTjZEa43/4neNoCRR38Y0Y2SaF1I4sRnsXSyV3Sc1toI+tFKzAcZiu4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4604
X-OriginatorOrg: intel.com

On 17/12/2026 17:56, Ziheng Wei wrote:
> sdhci_dove_probe() assigns the return value of devm_clk_get_enabled()
> to pltfm_host->clk without checking IS_ERR(). If acquiring the clock
> fails, an ERR_PTR is stored in pltfm_host->clk while probe still
> returns 0.
> 
> Because sdhci_dove_driver uses sdhci_pltfm_pmops, sdhci_pltfm_resume()
> later passes pltfm_host->clk directly to clk_prepare_enable(). Unlike
> clk_disable_unprepare(), clk_prepare() and clk_enable() only guard
> against NULL and dereference clk->core on an ERR_PTR.
> 
> Since the clock is required by the marvell,dove-sdhci binding, propagate
> PTR_ERR(pltfm_host->clk) when IS_ERR() is true.
> 
> Found by LLM-assisted static analysis.
> Compile-tested on x86_64 with CONFIG_COMPILE_TEST=y; not tested on real
> hardware.
> 
> Fixes: 1ab0d2d79b9a ("mmc: sdhci: enable/disable the clock in sdhci_pltfm_suspend/resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> v3 -> v4:
> - No changes.
> 
> v3: https://lore.kernel.org/r/20261216084636.416904-2-zihengw03@163.com
> v2: https://lore.kernel.org/r/20261204093013.1769384-1-zihengw03@163.com
> v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
>  drivers/mmc/host/sdhci-dove.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/mmc/host/sdhci-dove.c b/drivers/mmc/host/sdhci-dove.c
> index dbfaee4a5..39258abde 100644
> --- a/drivers/mmc/host/sdhci-dove.c
> +++ b/drivers/mmc/host/sdhci-dove.c
> @@ -76,6 +76,8 @@ static int sdhci_dove_probe(struct platform_device *pdev)
>  
>  	pltfm_host = sdhci_priv(host);
>  	pltfm_host->clk = devm_clk_get_enabled(&pdev->dev, NULL);
> +	if (IS_ERR(pltfm_host->clk))
> +		return PTR_ERR(pltfm_host->clk);
>  
>  	ret = mmc_of_parse(host->mmc);
>  	if (ret)

