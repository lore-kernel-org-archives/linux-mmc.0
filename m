Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854526;
	b=jRdPlV+AOh8XzVUPVoyBqRDbYxO5Ooaz7pCKxja1FG2OAIVGLcW0ChV5kkRmW3Hpa6Dm
	 farE/nkY8HHfs20xO+y5Q5IO/82oS102/B8+OH0U4RHRi1IF2tt+SVUUSMXKDSeZdn6yv
	 nnz/8s1xcsl12yy7E6d28GVavUZYisC2NuWJ612qfoKwmXMsoKc7k4FHnMa/oMDUulbgQ
	 9RN6wf2cRDX2pgYo1gYP8F8x41f6S+n380NtVKUsp6G+/0rQuofzB+94Wye+Gr4BrDTYP
	 ARLZMEZ2iT7cM6hIbmcw31+ikvrbY6xBuqz2IeqoUBqBXnNF9rG1Oi+6FHxeqCbUzCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854526;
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
	bh=r9otAWsn9jqSWm00tL2rYvzlM/sGcySpGAX8UovWQSw=;
	b=QYPKSKD1Ux9TAxSgjpgWyL2Ht8iqu/3Fjpd0f3zOwxlxW7txv0hc+ieXhFFDRn+oAxue
	 7iCuo4Sofpv++RuhNMvgJVNVRajRN6LVoqMZr3png1WUxuc4hlcWbqAtlt25oP6MStoZo
	 4P5XtOVDpv/V+StD0Q9fH7ctVFrWJ+XME6PRri2GM2VXaB2otsFNW19b9ZByomvEW+uu6
	 QESEmqAehgA8bFwCzURRPOOvpKOfs5OKtg/8nhkJg9szp8wvBsvhAgd+3XQTfHWewQM3M
	 EckRzkn841huSxLgvQlz3jor5uAumfnCL3gKbw3t47J7lvmqGs8HmzXIeTlP3GcaGpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGvDoWSs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E45606A332;
	Mon, 21 Dec 2026 12:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E45606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGvDoWSs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797854525; x=1829390525;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=D0wUzcseuoWpOgH8tnEQSAyXX80Eg767DIaVO+dJI0g=;
  b=XGvDoWSs+UZlP5vNp0klCdYud3hVh9cDwvY/JfeAutffS7MVf1dKovn3
   4eY1nWC6VnxODNnmFHZFraGWRvFDbJi3wOQwFsOFPb5iJ6aUor6do9mPT
   dhPXLex9m3+l8Qkfx91ip1835xi2AvxyJrNc6a8dYU4ZfE6eMjNw2nPZN
   Sks96NI1Jiwmf/BrTwhpsl9OdogD4PNP4Eky27x4S3pFUxMlrl5yvu48O
   TtWmJbjKi9z294u0lOEVbgNxGGMul3G0HDSXMrClbrdWKGEorhBPN6U2j
   X6dlrGu0kV8RutlUY8qXIoPnCEqrXOpcatnGxTyO0sxwk424F6i28P8rU
   Q==;
X-CSE-ConnectionGUID: KnHnZSbOS1OQ2aGeADZIYg==
X-CSE-MsgGUID: 7dapFqm6RzqwGvWM+4ymvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="953866"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="953866"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:02:04 -0800
X-CSE-ConnectionGUID: 1uR/Q3z3RzGSXEs4oBP6Eg==
X-CSE-MsgGUID: THtqrxiwS+mTUsQ+zb++UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18501557"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:02:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:02:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 04:02:03 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.40) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:02:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QPzLSU6T7CZ5aLCZ5IGvEoQ58wW3WudcqL9gmLn1Zai4/A6OYnGGlovATHWAF9HBd4LOrG5LX4pOg/+bkV6uPuixYmUbeezZQQ0YjkmFTVl3PAHDgVEVFS66VHH/atQ6BCbHqp9JE7vBAUFrZEIOB6SaFjYbWL5xEc1VoigTsBwuqSAZGBs9RzLsQ8EWgMMgMqBd8vLYzoMqg4t4/wVGLtRq1HzYKA94lfmSV0cCHeGcBHZ3Tl/WHBfUjVmvsb9++2snPIXrDptbjeDJDo+sT48Yt0YMh8/WX77WLWWBWVpBCvw2HZcSYgH46P87eMEfB88FYwnDyftSCNptk+ooPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r9otAWsn9jqSWm00tL2rYvzlM/sGcySpGAX8UovWQSw=;
 b=FHjOqDOcGYHwZGG0P99JhZGXcaHEGWspRZF5bTfiWBL8aWtL7c2t1eYMgC4CEL6ZONtD+Rlc6Js/dg+R7bEkZWzkCM8o+P9+pvU2Etbshw8t2jonLq2jkPzmD8wE2p7f2pX0mMgV29igGgRErfoZGYYMZkiREijHys8Oitpos4LLGly88wS6ZXrG/RFwlUhZtioY6/XN1q0aG1bZg5GxYgG1owPoGsb/2GeVoxwFE7d8xqatT//acojBTjKwpUVxQAGVq0mhDLhTitOIDlhwctJqMHRwUw5iWHxF5RzgX+PLt5V0pvmnw8MIjOAPhOaS/kA2az0AvK4EJT3HBudnig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by PH0PR11MB5062.namprd11.prod.outlook.com (2603:10b6:510:3e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:01:54 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:01:54 +0000
Message-ID: <9e189793-06e1-48d2-b94b-10c3cbcbb7fd@intel.com>
Date: Mon, 21 Dec 2026 14:01:49 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-of-esdhc: only exit HS400 when actually
 leaving HS400
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Ulf Hansson <ulfh@kernel.org>
CC: Yangbo Lu <yangbo.lu@nxp.com>, Lei Xu <lei.xu@nxp.com>,
	<LnxRevLi@nxp.com>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261214123823.2078429-1-stefan.ghetu@nxp.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261214123823.2078429-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0167.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::8) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|PH0PR11MB5062:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bf7abd3-6917-49ea-0f72-08df5f5a344f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: jiaHjFOoO9HNti06DFI6zjsaYgy9koAT3k0eXI9X+vZRwLyRdRw6JeiwrZ+DvCzS51DGhdMPtbRrFCvn3LLOuPrsv+P3NS1u9WxITaaiSwjxuldSQKaRlWbjhv4M+Ir0WUvSshLBx5Cn4bsSLK/wXiTlPsp0CtwoQi4HHf4oz3kfxadtmVbjwwtXL8Y4nIEK4XgjT84BDcIwf+EM2NDSnI7rXuh+Xz3VEpKpvmJtH2tPu+mvXTy3Xgss3xRx/Y/RMgW23+6KQ836HLNjP1qrGXtehZioVomjk+91+yNAoq8DqJPSrIiAlDoTm9zrey7dCD6fxZkufoHvjA5sj76UZLRfAQpsfHSn0NcLYwaQ3GeKC24IM54M9CS8IkIG5kyeVT3xM+wWYZY2yH0GhnPpBaq6hywd7KiWEGwsl4kFBv9TEdnPXTBkLu5nfmPcIIdIwDyvoAEe7Xc3rddfl2Ub6uGUKM6d8MpgFajxIxYPT/S4F//s0ZFKAcsZx0EVee1FSPDssZ0ACxGKUXD1H9DF+jJ09wdm1vw4XQ7o+9H3EK2Ewad1oKhMjtup/UksFfQg4jGOt5mu22UFb0cFQFTYvxMHwfkGtIwOXNDgEf8Y16lYN4kLvsdD5c/FMpgCoHVpn0Yb7LJII8UFlc63SAni9iQ947Y9U870hBXaD5wxNXI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T050Y1AzdFRUMEZ6L3JqNTZiQ05JV3gyYlRaT0lKbVR0V2pucGNVOVJ6YkpV?=
 =?utf-8?B?dTJqdGsxNnNFdGFxaXBBTmFWYjNVVGhWa0NCYnU3QzFtaWFkUU10WElMOHZX?=
 =?utf-8?B?a2Q3bG85b0JMdit4ZWI4M0tCUFAzbDRoQ21qSlNKSEdtdWxLdmpEODVxL2xk?=
 =?utf-8?B?ZXNlR240ZE5yVTE3dWRsY1ZocUx2UjFiYmJzSlNBV1FkdnhTQm1OOVR5U1N4?=
 =?utf-8?B?SE9QdGJpYUtTOEwyYU1aK2xXdG9KVEFTR0VBaWg4WEJMME5MOVo1OUFZa3NQ?=
 =?utf-8?B?WHhTV0VuL0dyc3hFTThiZjc0djFKVzdsMSs2RWNkdU56N1JrdUJLU2lBZmU0?=
 =?utf-8?B?eXdNTHBPWXkyOEpCT1hQRlcrbzR3dmtjUmRRSHNaMHhpaVFRSTR3Y1V6WjRW?=
 =?utf-8?B?aEcrOXF1TVZBS3lxbXZuSmFzN0g3bnVlRlR2eTBFMURid251NklSRGcrK21E?=
 =?utf-8?B?dXNZVlZLcUVudkhMSEJQdHFxa3AzaW45SmhvUFowNnNwSWZHTjg4RzNobjFs?=
 =?utf-8?B?bFdtSkdZdTJuckZJRGxoNGZmTDFQb0FEUXJnZnpjckk2MDBUSU13U1hNbTFS?=
 =?utf-8?B?NXdjTmprelB0Mml4YU5IaUpiQ1gwbGJkT1g2blNxTlI1UzBIRzQ5ZDB5QkFp?=
 =?utf-8?B?Q1IyU1oxczJkemwxS1FPdTNFVEJETi9LQWRsU2IyTTZMK05sVTdSMHV5dlZJ?=
 =?utf-8?B?dlE4cmNPNU5WRWVxOXVrUnpOd0RsbnVuRFRrNjg3dU1HSmhmQ3phNktkOXpm?=
 =?utf-8?B?UTRmd1dkSmdBaittc1VRRWhKd0NmSmtYM3NvR2g2RlVJQjlhVUJSTlVNUnZm?=
 =?utf-8?B?eUhTblpHazUwNTdQUUtPZnh6L2hpbWx3NWtqQ1FyUXFZbVA1ZzlLWGpsNWpB?=
 =?utf-8?B?ZWE5OEtyK0lYWnM4N0FSeVB1MWpna1Z3ZUZFYkJjQ0FhUWd1aDdSK0xlVkp2?=
 =?utf-8?B?SGhlODFrclpUYVFUcXhzaDh3MkZMM09UWFBsWG0wOEMwS2QwM3Q4V2ZzWC9B?=
 =?utf-8?B?dGdxMEN5ZXpKdmhqVlIxTE9sVVEvQVlDVG45aUdOc21pK1ZFR1Jhdldic25X?=
 =?utf-8?B?emhpaFc5VUFnU2hGVzFyNUNwdkc1QWtDNkZYSkN2ZkJaR093SDdOeGU0L2Iy?=
 =?utf-8?B?VVFBTEZMOVorUm8wV2hxeVVmdFlGUkdIRURxR2M0Y2VJbWN1Z0ZzcFFMdDE3?=
 =?utf-8?B?WmhMRWo5WTRONFcvc2tBY083dHZXb3Y0Y3Bma3BsRUp3dHQyV21IcUE2ajVq?=
 =?utf-8?B?b0dPY0I1VHJZSkk4ZEVaazRyTGFzc1NTNU1GVVdLWWEzb1BqaDJSdlBtWDQ1?=
 =?utf-8?B?cFJLMFdOaEVLVDNyRFh3UFR5cGFqbTN4WnEvc203NVgxRTh3MEFjaGIyU2tk?=
 =?utf-8?B?VW9aNGlwOEp6MlAxR2pGOVd1QzVXOTRkUGxuR28yMVFsb0ZKcEVNeFF3M0oz?=
 =?utf-8?B?MklnVytLc1JvSHZ1azk5ckNkcFpXcGM0VDNqclp0TnRsVGVmQnlpVzJmdTVX?=
 =?utf-8?B?akJRby9Nb1JPTXFQT3I4a0xqRGszeFV3bk1mQXk5cTA1ejV4bGRvNjBKeUhU?=
 =?utf-8?B?Um1ja214NWJVdHZUVDduQkl4Tlh5cUQvQTlCRU9pUmI2c2VrNktTQ0ZjUkRP?=
 =?utf-8?B?WnlpR3MrMkhVQzl3a0hsN2N4TUZUQlN6NXR4YThNelkxWUdGNEZHaHJvS21m?=
 =?utf-8?B?VmIxcjBpYWZIemlDQXh4KzE1bEpwRk1FcXJlUlMwWTBxMVhLZmd4TDlpRXZ4?=
 =?utf-8?B?TXN3U052Z2NFRlB5cFNCZzduMDJYT3Y0ZkRQNzRESnBkWmUzY3JIN0ZqTW5K?=
 =?utf-8?B?Tk1STThXeHBTdFVvdWdrRlNZMkRnR1Ava1BKUjFJSWNNUXRwM1FXeWIxc09Y?=
 =?utf-8?B?UzlrQlg1Rk9yUHRMci83eWN6MDZBZzNzTERjMnh5RE40WDdDVjVMN1dSU040?=
 =?utf-8?B?ZHFjQmxLckhUb3VKMGtKUXQxL2NVTFpGQ0QxSjYrcXQzbWNvVUlySGNvbjJ3?=
 =?utf-8?B?ekxTUTB6Q1hqS09xZDR2eHhvOVY5UEc5VUlEQjRIZy9yZS9ZZlJqbFZpRGtk?=
 =?utf-8?B?K0lZc2JDaFpGOXk4UjhueWtxWlJpMVBTaUdQcGcwcmY1dnJqTnVSc3ZqWEN5?=
 =?utf-8?B?QVBtRG1CVlBVOGVCMC9STXhUZXlsa0FkaXhnOWszL05YY0NHSlBkdGZTS2M5?=
 =?utf-8?B?MXByV25qZEtXcVA0cEF5eUxRRUd4UmdoQmZWaGpmdlJCQzdDR2dsT3dTNW5v?=
 =?utf-8?B?TGRXQkFMd1BxSnBYZTExNTNSZ29WVDNNV1VLUEF4NHJrUmY3c1lqeHdFTnJR?=
 =?utf-8?B?OC9BRVg0N3lyYm5qRW4vc25qQVZ6aStzb00yMXpyZEVQa1lFMm15QzVOWGFv?=
 =?utf-8?Q?bKeFnrTcQG7fvrSw=3D?=
X-Exchange-RoutingPolicyChecked: ngliq1yCSl8iJmpZlEqXZ973HYkoK3lYFPiitDLpiCHpKAwxIg37KMy1uendwX5UmUFfYJZQEcEK8PhaDyImQVALKQZ002wcjJ6d+f1t9W8I8YRsCI7lWF3noQ4eR9+tq2RLdPM6EvZIgNZkx1JgFHtEw/FlZISk+MBw4l+dfI8kkR2WMoi577gA+qeMes/LJwdRXrn8D9qORkD/5eS+RKL27BEBxFmMJBeJ7OOsvHrb4TMY94bOZLeQfGEqbiAloilcIN3nX0TjQZpXpbv8uPpp5gFSPJ9ObHC50MrN1IbAZaCUtcZuldlOodO6WhBLqOl6TCjcDE5Bbop6SilaaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bf7abd3-6917-49ea-0f72-08df5f5a344f
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:01:54.1043
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ieNoD7wqnf23aDQOSMgk748bd/NGh1YTkq4jFLC8PYpyPEXPmk1ovf/Sq4ux7LLjWfQJawdIXx0BlrJLncR4Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5062
X-OriginatorOrg: intel.com

On 14/12/2026 14:38, Stefan Ghetu wrote:
> From: Lei Xu <lei.xu@nxp.com>
> 
> esdhc_set_uhs_signaling() runs the HS400-exit register cleanup whenever
> the TBCTL.HS400_MODE hardware bit is set, regardless of the mode being
> programmed. That is wrong during a runtime hw reset.
> 
> _mmc_hw_reset() does:
> 
> 	mmc_set_clock(host, host->f_init);  /* ios.timing still HS400 */
> 	host->ops->card_hw_reset(host);
> 	mmc_set_initial_state(host);        /* ios.timing -> LEGACY */
> 
> The first mmc_set_clock() reaches sdhci_set_ios() -> set_uhs_signaling()
> while ios.timing is still HS400. Testing only HS400_MODE, the cleanup
> runs there and clears HS400_MODE, but the trailing "if (timing == HS400)"
> re-enables the tuning block (TBCTL.TB_EN). When the core later programs
> LEGACY timing, the cleanup is skipped because HS400_MODE is already
> clear, so the tuning block is left enabled (TBCTL.TB_EN set) while the
> controller runs at the initial low clock.
> 
> Testing shows this residual TB_EN is what breaks the transfer: with the
> tuning block left enabled CMD2 (ALL_SEND_CID) returns -ETIMEDOUT, and
> preventing the trailing re-enable makes the timeout disappear. A clean
> boot is not affected because the controller starts from LEGACY.
> 
> Only run the HS400-exit cleanup when the controller is in HS400 and the
> target mode is not HS400, i.e. when actually downgrading out of HS400.
> This keeps using the hardware bit as the authoritative "currently in
> HS400" indicator and only adds the target-mode check, so the early
> set_clock() call during hw reset no longer triggers a premature exit.
> As a side effect the cleanup is no longer run needlessly (e.g. on a
> resume path where the controller already left HS400).
> 
> Fixes: 47e9e107fa31 ("mmc: sdhci-of-esdhc: exit HS400 properly before setting any speed mode")
> Signed-off-by: Lei Xu <lei.xu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

The Cc: stable@vger.kernel.org tag is needed here, otherwise:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-esdhc.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-esdhc.c b/drivers/mmc/host/sdhci-of-esdhc.c
> index 8345e2c5a0341..37a860217bab4 100644
> --- a/drivers/mmc/host/sdhci-of-esdhc.c
> +++ b/drivers/mmc/host/sdhci-of-esdhc.c
> @@ -1178,11 +1178,13 @@ static void esdhc_set_uhs_signaling(struct sdhci_host *host,
>  
>  	/*
>  	 * There are specific registers setting for HS400 mode.
> -	 * Clean all of them if controller is in HS400 mode to
> -	 * exit HS400 mode before re-setting any speed mode.
> +	 * Clean all of them only when actually leaving HS400, i.e. the
> +	 * controller is currently in HS400 (TBCTL.HS400_MODE set) and the
> +	 * target mode is not HS400, to exit HS400 timing properly before
> +	 * re-setting any speed mode.
>  	 */
>  	val = sdhci_readl(host, ESDHC_TBCTL);
> -	if (val & ESDHC_HS400_MODE) {
> +	if ((val & ESDHC_HS400_MODE) && timing != MMC_TIMING_MMC_HS400) {
>  		val = sdhci_readl(host, ESDHC_SDTIMNGCTL);
>  		val &= ~ESDHC_FLW_CTL_BG;
>  		sdhci_writel(host, val, ESDHC_SDTIMNGCTL);

