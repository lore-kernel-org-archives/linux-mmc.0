Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970164;
	b=GAlBOxqCOrBsJRZtCI69dYomBDvlkaAwQYDqk0Z0Xfak2efOaWn/N89W5GF4dNpjFmzv
	 rNhoPBZmGX1ckeFn/mv5VFP8mt3wjkJ8kUvN6pfaFUtgph5x/fOcaaAOR5cp+9t+XbnWW
	 GKOGouvJAv4yWBrLXDgJWzwKG8YuhwL/BW6nHOCEFHp6K+FMH+M3rt4c0l95q6A0JSgTW
	 q/JFR8CpmPjqU+9vB0L74iI/UMTjIhBiecJm/9n1DWIPMykowSPBT3drOxF6QbjqYNJ48
	 0LhWWUM/uKjossUJ+bV1KUi2m2ttV6+E59UfFAkHVq9U9iOv7wxioL5er6mDXN/zxRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970164;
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
	bh=NNjLzFxQ4AvmZCGXCjH9shaz65nJWDOAbDGLbn6DrA4=;
	b=m49Gk2/9H64LY8qPRiT2ioWDgqhIRmt0uEsSxBUvmK2vlpb1adq28iD2YkQZNQ2bHXgg
	 dKBUxBJF+hVLMl+IZ9zO9uMXVZH/L62eAdXLVYnw3fysnHklDpl0tR2hnZ50QyZIHY58u
	 QDNlLjhlsutuOWvqV+EWaMbVqLJcI73FQZbls5OFgRQ+J0NTEzjsxNsqvaY3/pSNA4/56
	 snrDt7uPvofMbO4ik3xbcscAKs69utnNf+q2kvMHf1p4kUKdcmOw6wgt00YcfzU5v6T/T
	 u7lWR7UmMKqNyHr93i2Thw0D8IU8J4/vi4ornQUYD2BPrJbM4c8DMoOBqYQ2g5LKHDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UJiWWgex;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630BF606A31C;
	Sun, 29 Nov 2026 16:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 630BF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UJiWWgex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795970163; x=1827506163;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kr95/1NjBK0jZVwczUrEeRiYlRXtTJdNnDtCRk6HtxA=;
  b=UJiWWgexxYD9AXs92FbBnM6qOoL/bY2k59Kl3SxpWOsziCdpEClfZ+af
   OjvXAnUdFPuSxPF2hzTr8UZ/9+diRtz8gn3hjfZG7San7oOCLuHmij/VX
   ucilRus+zO2Y6qi88uf1ituIkozOCVh0v+v6FmN7ev0uerKEaYY6/lOVP
   Y87HzwAQINNLrM9b6iMtvrdNUdqA63UNJfNa7LJDxMzcIv9yTW+PKibbt
   pDX+7qsajNUymlGIa8zI49TBIeQAmkLTKWJSgrZDu/T9JmFEQQ6cseFm9
   F8Wmzd1aEQRAfzc+9RLa/gOrVHRYHph3AkvtK97EXNwRNW8OTduxfsh8X
   w==;
X-CSE-ConnectionGUID: BR6/ZxJIR3SMkm3tYevnSg==
X-CSE-MsgGUID: mOSZasheQRaYv+GduarZ5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4809846"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4809846"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:36:03 -0800
X-CSE-ConnectionGUID: PUKGACNiRoGmN/mRrLcgvA==
X-CSE-MsgGUID: bGlrb01PQv+UTJ3kdX/pwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12773515"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:36:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 08:36:02 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 08:36:02 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 08:36:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZMTdGHIB6Ke5KRW4udKK1W8Ha5Yk+JPscQDYPxbJO1Ov19cbBdCd+Rs2YuOJivGw2KvRVgIHjTpHehmLY1P5qynO48Qv+ujS2XRrQJ2h4MtZy1fT9MZ18OG0EZqjDdK/dI2L2rcQlwn0ieBlFI9frEzVg8Z+MU/nQM8QfxJ5V5ctvNtu+3LQWd7BbFXxd3i0A92p2DBq2G2lm9YNR314mzKUaP3cbAZ887JjOkMaolQspKMBddrQ00J3mUB0VO76rrD/nzNldpC1C+LaMATp7vFrATpDr3x7XKv60dk5cSTXPY3Sqcr6uI3XqYKpoBjylDTUoFqaAqwc50Op40QBdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NNjLzFxQ4AvmZCGXCjH9shaz65nJWDOAbDGLbn6DrA4=;
 b=QBMF1+jxx6qoL6gYkFk5LCyF0s9FKczf0JSelE0IwpU7IbcDiAaGAJ8CwmQ4671E1/BYxnIICcybZoVDgQH8dg5wRni1JvLBl1jplxOHmjM30rf2zkKdZTvFeCUfUmzmQqEjaoSrUExRSD2ysEPxFDou30Mpuiro7rlPTE9eX+6xOghWD9TA+zPR/X1+8gUIs6xADTJxwJCOJ2+4gc9j2FTR76TM9iuhbBtDLo1RtFWfnihqHqzUuBY2uWOEnw9MDD4c/QqKM4mfyTeK6LFR4C+OyAGw30u5NEUsRHsC30sZPN0LxkBJVq3GlUYWZDEKzGy8gKQl/bkwMumToxh7Hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA4PR11MB336487.namprd11.prod.outlook.com (2603:10b6:207:10c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 16:36:00 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:36:00 +0000
Message-ID: <e48e5228-2aac-43a9-ae55-a53d0d7f2807@intel.com>
Date: Sun, 29 Nov 2026 18:35:55 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and restore
 hw settings on resume
To: Ben Chuang <ben.chuang@genesyslogic.com.tw>, Victor Shih
	<victor.shih@genesyslogic.com.tw>
CC: <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>,
	Tomasz Figa <tfiga@chromium.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>,
	<palliprath@chromium.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261126-gl9763e-lpm-ordering-v1-1-71ce1b4edb89@chromium.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261126-gl9763e-lpm-ordering-v1-1-71ce1b4edb89@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP191CA0063.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::7) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA4PR11MB336487:EE_
X-MS-Office365-Filtering-Correlation-Id: 297cf7a5-1cdb-4e8e-a039-08df4e36da0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: GMk7Urg83Y4jSPmL8T4XMfIrWnG0CueKF5tjen7u5oTq2YLfxNO26p7f8UgtcRpWDwiao1hhYW0anInQEZqxMq7bnclJmwopzmHAz8EScrXcn4Pu6S8ziwpcHEKiQ3jg+IraZj9tnnh6w2+2/vGkTvrcnlI9V1in4NX7wU24lFjXiyvNA7t6us60CkGh7cXPoZbr0HIGdXC1tzvX+sfVQOt+KpTRQ32czIatGc9sDZtdG/b5qrKOt4H3FaVYdQPuofL2xfjnF3PX4tqG/P0rybqLAKfJoNFq+Dj30jMNU4VtOVcE5JNCgteFbOdA5FbyynyM1KU3eW8kgc43zrGrUsEkh+xMViVnPKop6VjeZ4JFhgxNMSIfIs0pX6kyeDI3jWiqY0GdR66tu2Tk8LrNF8ZY+H/YBGRoo1Gbj2jBQcGYrKpUqYD4yCwMjbil4VMvjw7D6+gM7So/M7mMaRAd95yp9VG5qqTGNdFaqi6cWejodGogEtWVuUtbBdh3BX8mRl2VG57QzKNTL1v2DjxuLOf5CoZHiXD/sbYyDj+var7gr0h2UNfbvAfyxdKJ4w19prH05c1mJFWrFW1XMGSj3C3JbkYXV9RjbcGGQwdIic0E7eXIqO2l9zBSO28iAm9ZXMn3FVfPrrw+NEoIwr0Npu2hYKaOosp89i9FKueG2qY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dE5wajc1U2dPNWJkZUlZNGNvMTVOc2ZBZi9pYlhoTWhqTFlUWFZIei9la3ph?=
 =?utf-8?B?Z3llejZBZE1vb211eDRQcmNlUmtJZTk2cU5HeEFMekJTM3hqa05MUXhlQ04v?=
 =?utf-8?B?dGRoK09UNk9yVHMvaGhuUVpTWUk2UmRBQXpvR3hiN1pHZ21aMjIyd2xNZlBa?=
 =?utf-8?B?c21hSTRXUGlSMk5Na0hNT1FKVkF4VzhxRkZrc3l5QytQL2UyMlF6R3hWbjJR?=
 =?utf-8?B?TCtaZ2xOUGUzRm5qOW9FanFLOXF0UlRKeUNaU0NxVG55U2U4Wm1uU3NPd2xr?=
 =?utf-8?B?MGFLZzhyZVdKYXErSGNiUE5Lb1lkVnlZSm9sTUZYZmszL1M4QjFtREVwL2NI?=
 =?utf-8?B?MXRoakZ6L1dsM0VaR3lhZFVuSS92bDFTeWt0NDgvcG9zMlhka3VEaWlDVzNw?=
 =?utf-8?B?QmlJMWxHZUdOUzJkOE10RUlJbVpna2I5eU1zV1NGY1RqTlVjMmhGNHB2SVY4?=
 =?utf-8?B?aTZVRnpBMkdkbzRJNkw2dWF1M1pRbHZIdCtnRUl0eC9MNWVycUkxa1V0ZFU2?=
 =?utf-8?B?azBud016Wnl5V2V1YlY2Z2MrR1kycnRzZFpFSEVVMzF5ZkEwMFBaNThieGlK?=
 =?utf-8?B?amRUci9GVnIzQ1gwZFJuQzFmb0k1YTNPdm02UExISU4wb3FCWFNaTHhSbUJJ?=
 =?utf-8?B?QXEvcE9ubnhQTjFUL2t2MGUrZFQwbllPcTA3N1pZMDN3aTZXTExUTlRXbG94?=
 =?utf-8?B?YVhwaldpUE9zdFA4dlFMcU8zN2gzYmtoeThRWkYwVHFHbjFPT2ZoVUNVdmFK?=
 =?utf-8?B?dFY2ODBnSDVidnAyc3BkclB4UDJPamVmVGZmSDhGcXZZdUVJc0oxKzFYVkll?=
 =?utf-8?B?QVBnUmtraEZoME9EcVo2YkV0VXVsL2hKU3Jmc2pZR3FjazBvWEQ4S2Y5Ky9y?=
 =?utf-8?B?VVVvamwyckg0emFLaXlOeExhNElsUnFMeXhJaEtxMG83Wk1hcnNqU1IrWUV2?=
 =?utf-8?B?Nzd6MUVkLzM2NXJ2WkVaVVpZbHpjVVk1RzVjWG85ZHVFUXQvTEJzTHZvUzdR?=
 =?utf-8?B?T0ZQMTV6TWlqdVJRTVVHTVpiWUtGRE1HeHlibFlmR1JnQ2FkM1lBRTFsTWwv?=
 =?utf-8?B?SlIxcU9DT0liTFoyV3oxL1JzVkx6OGhWMXRTYTZ0UXZFTHRJWGNDaGVpc3hy?=
 =?utf-8?B?cWZJVlFjS01jT2w5ZzQyb05xU3lKVDJQRlduOGY3UjEyZUZsdFNocEZiZjUz?=
 =?utf-8?B?VTRrRWhjbHJTMUU4ZHIxR0VlYjJNbDQ1WXJKS0d3S3lNZlBSRGVIcFRJMUxn?=
 =?utf-8?B?L0FQWVNjbnRPN0pMT0VXZFBtRzFVOXJjU3FFcmtaeEZTODBTcmQ1QXJtYWYy?=
 =?utf-8?B?UTZFdUt6R0pzUERUb0w5eXRwblpXRjdiNlFLV2htSDk2eHZhb2FWSXNoYzgr?=
 =?utf-8?B?cGUyYkhBTUNONENZYmJBT0IzZ1RhV01ZNkhPem92SWNWNjlVNEZMNWp5ZkJX?=
 =?utf-8?B?bFcwZWZvNU45L20xNHVVc0tlbEdORFhtcmdINW9OekN3cldLNGdtaHBsUHYw?=
 =?utf-8?B?UklHMkN0UXJtb21TZ0MyZEh6K2tGamI1TjhrZy9HSEE0aHV0d2NlejE5Z2ZP?=
 =?utf-8?B?UE12VHVWeFZqOHFReTZvTy9WR1RKTDhHZDVPdnVjM256Y2VCd082TlZUTENp?=
 =?utf-8?B?eTNubWNkdVFGRFd5WUc2MGpmWkFVK1RzNStjdkkyRitkMUlvRVVRQUFNdnc3?=
 =?utf-8?B?YVlma2xKS0hiSHlmQlJleTF0S0orbVFQeG1YeldFYkQ1QTFxY1Q0QlJpUWFp?=
 =?utf-8?B?SlpVRnFwT25sc1hwTnVwY2hiVTU0OTgvQ0Q4L0pZVm01SjdLbHlSMTdsaDlo?=
 =?utf-8?B?YWdTNG5IOGVCOTF4MmFxU2xDSk9BczFrVTF6M01YZDE2OUhwWmJ2bkpSMlVV?=
 =?utf-8?B?YWxOTGJwRFVKUXVJL2lOalU5RmJRYi9uTDJZOThlUmo0Tm0wNXhYL1MwU2Jw?=
 =?utf-8?B?c25LUTMyOStBdjJTWDNDbmRseEplMHU3ZUhVZXpSQmU5Z2pvNm53YVdTQTV0?=
 =?utf-8?B?a011YkdhTTJtdlBXTm8yZXZpT0trN1JpSVZ0NmdNV3lJODdCcFJzb3JiaDNY?=
 =?utf-8?B?VkpRZlhuQXRsdEF2VUZJLzFxWGxwZmIvT3d4OC96eDlkcUpoMjRBYnUyTWFO?=
 =?utf-8?B?ZlFrQ3BESWtYSHZyblJXdXcvc1RtbVdwUks5U0ZxcFJsYlQzcnpJanByaHNr?=
 =?utf-8?B?VGhrKzFlalJ4SktvWVp1ZkxKZGtMUExyemZndWZ2QnRSNk9yek1aanMzUmh0?=
 =?utf-8?B?dmVhbzJrcmhBNTM0TjNmeEdPV3NVY09iOVR5V1NsQ1pJNEpmWVdhNDVWVWRw?=
 =?utf-8?B?dCtObFZkeU1EMU1iNHdGZXY1Qk16V0pzU3dpRTN1THZ4bUtJN0QzamZJcWw1?=
 =?utf-8?Q?xQtNtpwA7LG3TxiI=3D?=
X-Exchange-RoutingPolicyChecked: L9llbnqBZ134oJu5EH/Mmf/UQS03gDmTp8KPR7GsCQNESYmpxZ1eIFagu4bhl8zbD8uFKTV8GrPXynhHUv2xgp0Om8HqqWz4e12N1HfObGA6ohCZ/8SQBjSxV0WhDWWIP9K+T2vH4YAk4Bp/3VcwXLI6r8K9RdgcK6MrP5y+dlzzzsCYTiwSqrKLaikP29jqCJbi5ZqNKZhsSfZYveFEcd3zZBWwtESUg2gsNTe4dhbki7DaZoq2I7+TuZ8zFWKgJTrBqCBYr+66oeZpSnQ5O/M6JAyLWEWdNlWPa+9Peuvts6Nb0WklQ8Ni4WyepcUMvx2xqnDmMIuCECKrYYA+uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 297cf7a5-1cdb-4e8e-a039-08df4e36da0c
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 16:36:00.5348
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H5JsPbaE3SQIxNTKif5NfDrPoa2Q4utOpKeBCVBydBpCMNLnTi42aY0JT4zf+sqJGVCCOBkoyOYSS1tnCRS/tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB336487
X-OriginatorOrg: intel.com

Hi Ben,

Any comments on this?

On 26/11/2026 11:04, Athira Palliprath via B4 Relay wrote:
> From: Athira Palliprath <palliprath@chromium.org>
> 
> In gl9763e_runtime_suspend() and gl9763e_suspend(), LPM negotiation is
> currently enabled before SDHCI/CQHCI MMIO register accesses finish, and
> in gl9763e_runtime_resume() and gl9763e_resume(), SDHCI/CQHCI MMIO
> registers are accessed before LPM negotiation is disabled. Because the
> GL9763E has known hardware ASPM/L1 exit and replay-timer issues when
> accessed while L1 negotiation is enabled, this ordering allows the
> controller to enter L1 mid-transition and become inaccessible (0xffffffff
> MMIO reads).
> 
> In addition, gl9763e_hw_setting() (which programs AXI_REQ, L1DLY,
> HS400_RXDLY, and masks the AER replay timer timeout) is only executed
> during probe and is not restored after D3cold or a controller reset.
> 
> Fix the ordering so LPM negotiation is disabled (and gl9763e_hw_setting()
> is re-applied) before touching SDHCI/CQHCI MMIO on resume, and LPM
> negotiation is re-enabled only after MMIO accesses complete on suspend.
> 
> Fixes: f9e5b33934ce ("mmc: host: Improve I/O read/write performance for GL9763E")
> Fixes: 1202d617e3d0 ("mmc: sdhci-pci-gli: fix LPM negotiation so x86/S0ix SoCs can suspend")
> Fixes: 340be332e420 ("mmc: sdhci-pci-gli: GL9763e: Mask the replay timer timeout of AER")
> Cc: stable@vger.kernel.org
> Signed-off-by: Athira Palliprath <palliprath@chromium.org>
> ---
>  drivers/mmc/host/sdhci-pci-gli.c | 56 ++++++++++++++++++++--------------------
>  1 file changed, 28 insertions(+), 28 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-pci-gli.c b/drivers/mmc/host/sdhci-pci-gli.c
> index 66452ed8c..da3ee8b90 100644
> --- a/drivers/mmc/host/sdhci-pci-gli.c
> +++ b/drivers/mmc/host/sdhci-pci-gli.c
> @@ -1880,13 +1880,13 @@ static int gl9763e_runtime_suspend(struct sdhci_pci_chip *chip)
>  	struct sdhci_host *host = slot->host;
>  	u16 clock;
>  
> -	/* Enable LPM negotiation to allow entering L1 state */
> -	gl9763e_set_low_power_negotiation(slot, true);
> -
>  	clock = sdhci_readw(host, SDHCI_CLOCK_CONTROL);
>  	clock &= ~(SDHCI_CLOCK_PLL_EN | SDHCI_CLOCK_CARD_EN);
>  	sdhci_writew(host, clock, SDHCI_CLOCK_CONTROL);
>  
> +	/* Enable LPM negotiation only after SDHCI MMIO accesses complete. */
> +	gl9763e_set_low_power_negotiation(slot, true);
> +
>  	return 0;
>  }
>  
> @@ -1896,6 +1896,13 @@ static int gl9763e_runtime_resume(struct sdhci_pci_chip *chip)
>  	struct sdhci_host *host = slot->host;
>  	u16 clock;
>  
> +	/*
> +	 * Restore vendor PCI settings (lost across D3cold/reset) and disable
> +	 * LPM negotiation before touching SDHCI MMIO registers.
> +	 */
> +	gl9763e_hw_setting(slot);
> +	gl9763e_set_low_power_negotiation(slot, false);
> +
>  	if (host->mmc->ios.power_mode != MMC_POWER_ON)
>  		return 0;
>  
> @@ -1916,9 +1923,6 @@ static int gl9763e_runtime_resume(struct sdhci_pci_chip *chip)
>  	clock |= SDHCI_CLOCK_CARD_EN;
>  	sdhci_writew(host, clock, SDHCI_CLOCK_CONTROL);
>  
> -	/* Disable LPM negotiation to avoid entering L1 state. */
> -	gl9763e_set_low_power_negotiation(slot, false);
> -
>  	return 0;
>  }
>  #endif
> @@ -1939,21 +1943,19 @@ static int gl9763e_resume(struct sdhci_pci_chip *chip)
>  	struct sdhci_pci_slot *slot = chip->slots[0];
>  	int ret;
>  
> -	ret = sdhci_pci_gli_resume(chip);
> -	if (ret)
> -		return ret;
> -
> -	ret = cqhci_resume(slot->host->mmc);
> -	if (ret)
> -		return ret;
> -
>  	/*
> -	 * Disable LPM negotiation to bring device back in sync
> -	 * with its runtime_pm state.
> +	 * Restore vendor PCI config settings (AXI_REQ, L1DLY, HS400_RXDLY,
> +	 * AER replay-timer-timeout mask) lost across D3cold/reset and disable
> +	 * LPM negotiation before touching SDHCI/CQHCI MMIO registers.
>  	 */
> +	gl9763e_hw_setting(slot);
>  	gl9763e_set_low_power_negotiation(slot, false);
>  
> -	return 0;
> +	ret = sdhci_pci_gli_resume(chip);
> +	if (ret)
> +		return ret;
> +
> +	return cqhci_resume(slot->host->mmc);
>  }
>  
>  static int gl9763e_suspend(struct sdhci_pci_chip *chip)
> @@ -1961,28 +1963,26 @@ static int gl9763e_suspend(struct sdhci_pci_chip *chip)
>  	struct sdhci_pci_slot *slot = chip->slots[0];
>  	int ret;
>  
> -	/*
> -	 * Certain SoCs can suspend only with the bus in low-
> -	 * power state, notably x86 SoCs when using S0ix.
> -	 * Re-enable LPM negotiation to allow entering L1 state
> -	 * and entering system suspend.
> -	 */
> -	gl9763e_set_low_power_negotiation(slot, true);
> -
>  	ret = cqhci_suspend(slot->host->mmc);
>  	if (ret)
> -		goto err_suspend;
> +		return ret;
>  
>  	ret = sdhci_suspend_host(slot->host);
>  	if (ret)
>  		goto err_suspend_host;
>  
> +	/*
> +	 * Certain SoCs can suspend only with the bus in low-
> +	 * power state, notably x86 SoCs when using S0ix.
> +	 * Re-enable LPM negotiation to allow entering L1 state
> +	 * only after CQHCI/SDHCI MMIO suspend accesses finish.
> +	 */
> +	gl9763e_set_low_power_negotiation(slot, true);
> +
>  	return 0;
>  
>  err_suspend_host:
>  	cqhci_resume(slot->host->mmc);
> -err_suspend:
> -	gl9763e_set_low_power_negotiation(slot, false);
>  	return ret;
>  }
>  #endif
> 
> ---
> base-commit: d2616724e01132376c78872b8324f38659af9f28
> change-id: 20261126-gl9763e-lpm-ordering-cd55919f8cc2
> 
> Best regards,

