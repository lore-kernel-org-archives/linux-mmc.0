Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315178;
	b=Hbw4/2XdyzcgCyxM8c/12CJyWRl56xGz74UnNDHIWrJtmlxF7WU3vxPMXWzYlrE9J4kr
	 uZ2Mj8RFOVcEA8zqJwVOrRIyW/Ub6Wlz3u4/9Z3EN+1Dw09OlAfOHiwWstTWgUeIEknT4
	 olEvKPKqfThtV+/q/+VFKk678Qrqq3RE3Z1rJlzlDwi18urLQbcDGPobM+aLxNYRO6lc7
	 nrqTmSidMMUR9LTbc8jtMig2Co1VXSgJI6FTtIZNw0UFu4AwHsU1f6cpMhm9SF6wrLhxb
	 ereY2BGiNVva+FdZRFpDZs6wK3JQqiczVTT7xVAF6V9HyHEhy0JSphnHlKwAExezi0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315178;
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
	bh=C2yofdq5l94Vl2+elbDyTAmCPGfp+PlQjisrJXGtma4=;
	b=Xo6a35/PCCJufl1vQQNfLIGn8OGu70q3XKp+BmYK9si9AJKBzAjsS3QbksrX21jcty8r
	 kbaYdJylIt6dV/q9YmJgvSdwmVjnBloOL3pLJ69jxcf782klLM6KL513y2/gIOzte89Ed
	 pSMqv9V+SZL5Iph1+OjvMpMwN7VB8O9/ueym9rFo3X6w+1lnUVWr1wfHih0ZpY5FJd0Zj
	 cfjaKbAJtgUBgHbVrVsy4bu7Ap3OXwUjPpeOwDbI7C8h4BDyXW9PKz7BvMOSLeaD8dggI
	 Yr3RzYMCIm6xQ0M8wsJrfNMCsnhNARSJm0OonrFdtyc7gqZbfcWz0MlApebMS+Hyq7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kLKdxHt6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F68606A322;
	Thu,  3 Dec 2026 16:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kLKdxHt6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796315178; x=1827851178;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=C2yofdq5l94Vl2+elbDyTAmCPGfp+PlQjisrJXGtma4=;
  b=kLKdxHt6bWiSzao/IYh+LU3jY2qr4OU+O/ND8TRQYtoYVuUKFO8AQxaE
   PHNXZAAzNeuzPoMMQ2955BfKW9HegpQcBq8W+hM8cwATCOlmpVK6q48Cd
   Iwn2E2J8I5TTpYAMiSO6r+2eJkfd6oYZmpiFKqW4/29Tj0ih8RljjX+qO
   PYfr6P/IxYmQVkklLDeq8nwu9HrojJ8pQ+aBXsW0BCnxpen4YxEeEAAfh
   0KbkVjwTfISQuj9T0AOMaqfKm9pVC9cncaBMKZvuvVfZqdMEAgULM7rFP
   XLPGDnLQ8InuCDLnddcTTKZxU8RgpkU3tw7yMhgCsRc9N+w2P9dDrKKhY
   g==;
X-CSE-ConnectionGUID: qLAACiWqTQymazWywThG1Q==
X-CSE-MsgGUID: IhdumQEWRd+iqW/F8QuhtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5386857"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5386857"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:26:17 -0800
X-CSE-ConnectionGUID: Fbflb15KT5KxrYv7qGsT+g==
X-CSE-MsgGUID: rdTWkrD9TAmS6ndg6pWCcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14237553"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:26:16 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:26:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 08:26:16 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.14) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:26:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IYSDWUU7OHI/aUO2NMiZH0NyTztif0QmMhnRuAEdjM+dlZpUOaWLZKQA7lQ+cs3JLB66j9/S1BEWHaDNvYy0sGoEfTo3kXjS9YC44nnvC//w6o8a6I5ClVK5CacUPUO5RTmgPKpFvgf3RFJe+4qNZWvof9przF2iP+uzXrMiq/EnAxQY9IlboeX4kWIiRMA7Fq8RteQN3ddA6XvurC+g8M5SbQmhACjEgwi/JwlJNywCAlYr0sps0YwYG73hTdAlNmuWEHI8yMaKdNM6k2OVIkMMgB+jAG+aYhjfva9nkyZLw7kkYwMGiMHcgi1BCC8D0GD6wnPem28OUEHbiE3Irg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C2yofdq5l94Vl2+elbDyTAmCPGfp+PlQjisrJXGtma4=;
 b=mrKFfTAl/8UZAylkfW0DWNht0PV65x+s6LbUdYR6ZfC4omSxoYiPxmtfZrK6+ontp/RS5HyN8bxKt5nE8lr1UV2n2tIYHA9D4MX6VQ4D2TTnt1In5Yrnk29MRGS7yI3IPhrt+MxAl/KTT3xdWJJ0s3laM94B1lHrhXqn9GTIewSg7+JnUSwEdT2K4srEcRg5V2TnIjeXu+66gHjolbJgnLdJN1bc+zRkWmci5hh7GU5iQzs/C36TWV4ELCpm8Qe60o2CTvdU9KkV8ewx5TgPxUcFu+IqL3PQF0KPstR66IPH76Xj44n4vwqqomxT+1pMborUUvBzGdCW5nA4l9FJig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DS6PR11MB017978.namprd11.prod.outlook.com (2603:10b6:8:469::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 16:26:14 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:26:14 +0000
Message-ID: <4c248c7b-9f83-4098-b22b-2691a2139027@intel.com>
Date: Thu, 3 Dec 2026 18:26:08 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 6/8] mmc: sdhci-of-k1: Use finest delay
 granularity for RX tuning
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell
	<troy.mitchell@linux.spacemit.com>, Hung-Chun Tseng
	<alan.tseng.cs@gmail.com>, Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon
	<linux.amoon@gmail.com>, Trevor Gamblin <tgamblin@baylibre.com>, "Vincent
 Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-6-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-6-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB9PR01CA0028.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::33) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DS6PR11MB017978:EE_
X-MS-Office365-Filtering-Correlation-Id: 27691378-8846-4601-453a-08df515a2655
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: I4H+aXl22HzlR2foAPimxZmSrlknUqUbFLEGx4o9fDO1KeuekVbOBIkyj5sMiaBuFBugMlyHJlG7UtZu7r3uzQQ6o4gmyFLyeL96i57ya+sF9R1ijze4/OCP0wrmSxZPpy2zXerWLQoiR4iaWVX2XFntMza7jh0zfgyL/yKUJ5iMKK0piuHJhKZ8TeHHYCDVtteVbZgFA8xBUF36LICHDEp3ylKSLsriZEFFMjy+O9upr7mAdHAebzT1ts76gt3IYp4OHR5UmTMoLGBcpnG0/LSV7NeM3xDJfiYKKR7QcNo+ZOgO2G8taHHUlPo2jS6cF4vIFZMqK6WNN25Jk8DZ9yxxcjdNQvBLnZA9JeJE7tU0waZVhdq49DfITDNE0XjMxuEjE3Owf3i6dmId0KS+ysBne28To5q5lRBNjEfwhKh+AtEkQiCpGWRcUzMMO5mlLi1gNjPqid9jGGcmR+U6JDSvU9pRFGVdWeBm5ezNpjtOPeVZxCzt5Fwee/yzlUf+StnjbR96cVnQPr+JiuxxHuRHVcAMYpiREiXVGD7wbXXFdgxiaiw5ITJV+Ifgi4GrM9l8nP5cAPt17FkSKRoDBilsDvqmyWTyg/3dTliauD/MFX+cmsrLM4JMGvg6iyDj0PHpkscJFdUKy77GsNg0XYBcKIFM4Y3R9JXxUSpy8A4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eVFldjVkb01sdnhtUFhReExtTEJWNloydTM0S0ljRzhaVmU1NmVnbGRkQ3pW?=
 =?utf-8?B?cER6TWRVeWdGUVhQWU55OXJJTUd1ckgxU2RXN1RCSm44MnlCdGdodnlUMzVs?=
 =?utf-8?B?OUlQRTZqekd6Y2IwNnZaS2dsS3VLRXg0ZklPNUhUMG9nT2Fka1lDdTA3T251?=
 =?utf-8?B?ajhJN0xvbEIwWk1UU2lSU0xaTFYyM0VMWGd5azFsREI1WEZ0YkRoNHJpY0kw?=
 =?utf-8?B?MEJoZUdXY1lrMGp3RFZsQkJzL0RvWUZiVWtFSjFka3ZPNmp0SzVKRVJEajJS?=
 =?utf-8?B?ak5jN0R2NHllbmg4Y1gzSmFRV1hHMmFkUStibklPWlpjREpoZFZTdi9nQnk2?=
 =?utf-8?B?M3JXczRZVFZvcGNUYUkxOUIrRjh2ZXdXUmdoNHZhRHNPa29OMjJIYmtZUW4w?=
 =?utf-8?B?eER2ZHorSlk5TXpHRnRNWHJSMXptWTk2NE56dTArRTFIV1djSS8wUlZIZnFP?=
 =?utf-8?B?N2pFWk10NXpqMUdLRUhaUG9pQUtjb1c5WVBkVkR6N1hWdzNBTnJzcVhpbEtm?=
 =?utf-8?B?Q1JRaElBVHA3SnI4YUxhZlZEdWhLVmpyL25INUtCdVZnV2pOUS9lcFRpNjA4?=
 =?utf-8?B?TENodGxiVWpIL0tndDlrbnZSR0xhQ2NiTFNZTzVsNDYraUo5TlJucys0cm0r?=
 =?utf-8?B?Z3lrRWhoMW1jVlNGVGRyNHhrbVVGMlBFVzhtRmR1SVBZK2twOWc3M1BDU213?=
 =?utf-8?B?RXpZMUgvclVKeWd4N3ZMaEJrNE15bG9wWmFIdmU1clhCcC9Pdkg1clV0cGQ1?=
 =?utf-8?B?Z29wYTZSck9VR1BiZytsSC8wamlhdWZkWWMyMkdmQmJwMTUxSHJUa095Zkpp?=
 =?utf-8?B?ZHo3aDFOdWRQZTY5aVU4M3ludFJQdTJpUHA5d1R0enZtUWs1NXd1cUNKaktm?=
 =?utf-8?B?d2duVGErOVFUVzYwWXFxQWJNVVI0UHNtNnkzTjBXVXVRblJQZU5UYnh1M0lG?=
 =?utf-8?B?dmpyTHZJOU10T3gxQVVFMWNCUjRySWxYcWlGN1lDMFovNHRsRkV1MXRkTHBq?=
 =?utf-8?B?aTg1QVNUYzZRSnFnRlFnV2JrR2pDS0N4T3hYejk3eXY3Q3ZXQTJlMFNINUhm?=
 =?utf-8?B?bXNXdWR2Z3FKVzgwMXVPNUw0V1hrdVBIOG5PWjJ5WUxvWEFoWHA1a0I1ZU5t?=
 =?utf-8?B?LzJKdlBYdEFKOHlYZjlxVHdad0FqZkJCRjVQK0JuTVBvY0RnSDNaU0RkN2lF?=
 =?utf-8?B?cXlxdWhhV3lvMmxsdU4vaEpFY1ZVaGhDLzNHek84N2pMMmk5ZzNPUjY2QU5G?=
 =?utf-8?B?UlBGSkpKL3llUFVDQ3RXanBLM2I1Und4alhnek0xaVNoUVRNN3VqZzdEeDdN?=
 =?utf-8?B?ME5jUVlKQy9jY2p4THdpQS9KVENCU3Z3WEs1c2VNWGYySS9TWGloNW1OU3NW?=
 =?utf-8?B?RnBmdFNuTmgybFBDRVk2Smh5VTZ1a0o3UERtakxyUys4L1RBdmxGOEhTczdx?=
 =?utf-8?B?OUdXQkRBMEErNlZFbUl6Z1VwUUNYVGwrWXY5cXBJK0lqa1N3eCsrNnFwTFpm?=
 =?utf-8?B?blpSeFhuSCt4dFNHT3FQdXVlQmQ1TkZ0akRNZWJ3N0FST1NuekhUZndBd0pp?=
 =?utf-8?B?eVFmZTE0Qm9MczZZZXBsM3FQY0NXa0hhUHoyVy80eEQ3TkF0emJYVVMxS2Zl?=
 =?utf-8?B?SlJrdE9aUll6NTR4dmd3Q3RETHdFRjByZThyUk5OZ25mK3VNckh6R2NoZ1pY?=
 =?utf-8?B?UEhaTzhhZ25DUDNQeko4cmpKbURCN1B0RjFCZGx3THpKenBsMlI1Z1N6d3Zh?=
 =?utf-8?B?VWtuRkU0NUhneWRIOGJac2NLb1hDQ2VRclJTRmpoM0YxT2EzenlTVWpKbVkr?=
 =?utf-8?B?SW1sUUpFMVhtKzl5b0JTV2p5TFFPQXI0YU5aR3VCdndWVDRaTkVuNGNyVloy?=
 =?utf-8?B?NDZFWHk2SWFCZjV3WWMyMURlRjdqNzN2S3FCb1hZajFVSVdHVVAybFFRMVU2?=
 =?utf-8?B?UytidEo1Q3p4UEQyNGhOOU53bmREQ29sNWFnRkI2RWJxNXFOU2VQMnBsYjBt?=
 =?utf-8?B?RjhXNWlDaDRXQkdac1pZV1BPdXhiUGk0a2xxRU85R0tpRG1zTnRNUEhtdktm?=
 =?utf-8?B?NUZmTnNzQUtMMkZrQjROclY0QnJTSmJVd3YwQ01jY3JpT1p2MFY4Q2E1Nkhz?=
 =?utf-8?B?d1FyWDBlckJ2emdhYTRaaXY1SVdNTDFJcSttWlZIR0IySElwVGd2MW40U3cv?=
 =?utf-8?B?WkErWFFlSEF5Mk9MSjQxKzZiQzMxZ1FhUnNOOFF0Z1VLcE05NjBtTjQwQkt0?=
 =?utf-8?B?NmdXY1lJU05ZbWlkTTZSR0JxOHdPbDRCcVJmZ2hqSFdTQXVXMUZacUEydjBL?=
 =?utf-8?B?R2hDbnRRWW9rQnh3Rk9RQnpONjlJSTJIQlI0emRhNy9ibU1EODFBY3NuTEVE?=
 =?utf-8?Q?WIgmMur2pu31IfVg=3D?=
X-Exchange-RoutingPolicyChecked: WOaDYny8gxa4XLyRX0IQv1XT2ddKBeYAfYTZYyYHR/VjK/X+F33VuA4+w8fNFGvdXk3I8rIrYOeFt0wf4e5QsOTAnDK0tOLIep8PSAe0YOYGmpasAyi/QEfCVMcr++ZNQn3ydhAgNM7ZXUECvArmSRA20J7h7h5fJ2O84BztvBbHE/WL/+wLAClDoyu74KZsJaHyiUTKZbbI5/2Zgztg2iSZmAlRTYBv6qKN7+w6p8YqzQ4MmY78OYPiA0Epq02YYUer7MKhUNFsADnqM3788HuLN9iRlsh/cTmWaVGpeXSHR119B9FiZwCgIyMer11CXDZqkpBQG/RlL8TpgzrQ9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 27691378-8846-4601-453a-08df515a2655
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:26:14.4383
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wvM5KeVx0HrcEjd6nMZAUodjIsB87TkezsCbgM/oRW9kFIfR4TvttcqRNQ0SkVnggSWCngnvBPZJkencW9GM8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB017978
X-OriginatorOrg: intel.com

On 01/12/2026 12:54, Yixun Lan wrote:
> From: Long Wan <long.wan@linux.spacemit.com>
> 
> Initialize the RX delay line to 0 (finest step size) instead of 9.
> This improves tuning precision by allowing smaller delay increments
> when searching for the optimal sampling point.

If the step size is smaller, does there also need to be more steps
somewhere e.g. the next patch?

Also what happens without this fix?

> 
> Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
>  drivers/mmc/host/sdhci-of-k1.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 01bc0f4bd6de..ba01434284eb 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -84,7 +84,7 @@
>  #define  SDHC_RX_DLINE_GAIN             BIT(8)
>  #define  SDHC_TX_DLINE_REG_MASK         GENMASK(23, 16)
>  
> -#define SPACEMIT_RX_DLINE_REG		9
> +#define SPACEMIT_RX_DLINE_REG		0
>  #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
>  #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
>  
> 

