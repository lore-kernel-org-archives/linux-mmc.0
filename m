Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297036;
	b=tt181UJaJIZeEIy9xMJzeFBpKb43xCwsXCr5ZRz9apRQdoLIB3TJrEOmCqZHRphU9rPm
	 T1QsOKWifqbzSHhEF38u4x2YiCaePwj59PIYfls6cIWPEWFz408inQUaZp/dlS0HlgxgW
	 ZFa50IzvDssOEEK/Pu3LnlRr2vSxzQxNOF5aKuwwXTFO6ZMtm2t/zRv47a8eD/xh5z58b
	 uKrRrAUyyhSJniODNnQhmozkTkzK2ISG+q9iFMMjs/bYyKVfVgPJ7qrxYofKGwt1eKYAQ
	 9Ba1Er8OlL5MV/qzHs1MOBsQfhUgUT9fpUBqQcYNBV5NMqNyz2QQrtSuGNFLDeXzJyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297036;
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
	bh=HfeMynCPNRwJaHVPXWba9Pb9BqS0XoP5TmV8ATYl9JM=;
	b=s2Vkzu2hFpegufabFemToWTao6ENoScx9CrZy2nLiLjU7QJIl0UipUQ3zR0Vf+2AWoy+
	 PQXcJZ2CNDmLftioZYzJG0ElOf2qj85G9t2dldbSI9I1CQVn2ENerPU8vDS8KfEyHbdEW
	 Zi9cH4xSAC66gBhI/g7jkAnMMUMeduBaoQ0HpA0RmQRFnY8ZvlQPaS8J1C1FF0NWBCa9h
	 EQWc3v8n0gRbGoSfPWIfBoAUFil+Mn7aSDdhsv2hyFPF8uW+sQF4D3x6bt03GLSOQYXoX
	 9+Ahy6DDeU1is3JVosSYEK+BZBXtDFCwLSVJW23J1C9ifAThk2Rq8cNNzxAs57JQmTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ijv5IWsV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBE0606A322;
	Thu,  3 Dec 2026 11:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ijv5IWsV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297036; x=1827833036;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HfeMynCPNRwJaHVPXWba9Pb9BqS0XoP5TmV8ATYl9JM=;
  b=Ijv5IWsVixKoPx8XQOT1kEPQmoFfGfke90sUrqnME7s0jb5yBv1U2Lyz
   CzK193zIoazW4jvZO1nn8AEHUzjDa6MC7cozgwaLVV2XVOBy+efnPZKhC
   V98Jp5BwlGTAidsSTAAKL70tre7FXsuhn8uv4Nrv3sMXQs4P3cojH3DfL
   mf7bd4m7zBzk8u8jSAuFOdeeONxSSUTGZDwmNTDsasuZ0UPNHToFQimgi
   9vnWqyyJBaVmnKr0M26DWu65b6ouGiuJklSWMPzKtX5VSv9Vv0b/3bqy6
   B35TesH5A2puBTR3oPFqCSQHljmqfFha0iZh9JlklTuRiGU4/aj2ylsYQ
   Q==;
X-CSE-ConnectionGUID: QGeJEouIQ/2GUcWLZlEKbA==
X-CSE-MsgGUID: Y5fa6yQwSD6U1U8Rp3V1SA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5263419"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5263419"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:23:55 -0800
X-CSE-ConnectionGUID: LBokar1WR2CuIwO4BAQuuw==
X-CSE-MsgGUID: tziBqELTTNO3gKwNYm5tyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13719251"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:23:55 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:23:54 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 03:23:54 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.70) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:23:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yDf67hmCHllxfrn+RDWljkOUAPV85IiS8grIiSEnkVQfi/ENGBZQs//V2UdqcJUYMSlvAAWB4dhi4jGhXRazxQqTj+BCuG4zKnpUefQmi2g7dOKFmXjqeQom/TMxg+cwGTAEbI9Otx5qpUOhzwGJ92s836J/Z67HKfX/Tc4RuPuxIFaE+o1JdRkBC9XBwprImznUYIC1Te5+j1g72MtRXW33Xu9kOfVZeZN8CE5rMGbqru71LbvIakTJBa9SMsQIv+0qS1sdmXpsKJ1RAO/ocol4VZfYx9n0SjAwcgi3FrcqodNxJjR2+eVYVQm+me/QfWEWJopDNBuGx54cjM/urA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HfeMynCPNRwJaHVPXWba9Pb9BqS0XoP5TmV8ATYl9JM=;
 b=rXO+G1Gdta+qMZOm6BwoSA+A1MyWFnTE3KcLa5+NLkg3356iGehQhPAifkA1YXQW/wECli/6HfMABH+fno7JDWFvRC2jsXGnv9/kXVAeH1h9iZ2/wwVdxdNFzj9xe8rRpx0nC3jV3wbQiQDDOgH24kUsUFynHBk8iY3WaX492K/3CPmqWJ6JEeo1YVjK9+OsbLcEOy/y8z+q8kaG8RARyiXKkGJ1XRYXu7F7+CJj1nq04vP37J0jC543zOcheAI8HTi4sonTNdJtWZBHutVbAumzziu/yoiFaC+SwLtYUZO0D2fAeWv0qMCNomn4MB4ezYiz97oE2VdkL6Oedpu1IA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by CYYPR11MB8308.namprd11.prod.outlook.com (2603:10b6:930:b9::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:23:46 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:23:46 +0000
Message-ID: <0439f572-54b4-439f-9eb9-7bde696f2a5e@intel.com>
Date: Thu, 3 Dec 2026 13:23:40 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 3/8] mmc: sdhci-of-k1: Drop duplicated voltage
 settings
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell
	<troy.mitchell@linux.spacemit.com>, Hung-Chun Tseng
	<alan.tseng.cs@gmail.com>, Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon
	<linux.amoon@gmail.com>, Trevor Gamblin <tgamblin@baylibre.com>, "Vincent
 Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-3-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-3-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU6P191CA0071.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53e::28) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|CYYPR11MB8308:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d7ba8db-4661-47a8-c929-08df512fe53c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|261028144727099003|10067099003|11063799006|56012099006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|261022075727099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: gyIODrzEHCto0miU6toBOIlkt3FIqwIZ6lYnyCc1NBSP4gW8NTFV5rC8XP6noBDvNyr4uBd4APBBRE69Co9c2hlHLI/bASIFuAhSJK8496yjxVAzAb+Imjoh4pskMo1HL2xYwQZozpowtLeQW75FV21C/4rdvxSKiwOIjeAbX90I+IOF46wW+NtTUMBz6WX0pGy+ij+N4D+7TLCljxTdgicYzOQP7JiwXJaPZTjXXXveLKHiVtDhymeS8hn5wI/Y1yVSN17FqizdvUb6VjwXEPkzPnP/xQPZJ7UlUgrrJSgBdZvG1yPqr09B45H8Yl/hUQjqH+gDS3GXZ1WPSNxtON2OKIG9TSs78g9fbaWfu0aTrOoY6j3dvnheRU99XVOh+CH/UILyNj01B7O50wZ3UNTtWewTKOveHk1FMKlYFHq8eC1CZHeaaxlBlIJpwln2p0IvT81GIpIlaKYrfMavBUdRl+y/63V97hgDphELYZm8TuBJj6L1R3gdqYNhF4x0fc1N1rCHa57t4kEyaeuh8/+OI7cXVExzbwf0sDTl3H0D7FvGXgc+WWu8K1Uc9acjFpc5WfVlqaz8B+jYa5Q/7fwe4vt77TjJsw6z1/Qh+4JND48AV5ErgtaxTXBPyjAfGvwuOzpmPEgS4IzJiLZxC4XLJw6aB7fGj8S8IfgFJvU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(261028144727099003)(10067099003)(11063799006)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S1BXaUl0UTVPNmJFTE1WNmZCa3VTRlhoejY1RXRGdUVleURHVlkvd0ZsdVR6?=
 =?utf-8?B?MFFwMHdwYjRtSkFLemhZaU01K2lncVFlcGltOXJ2WnpuVFFudTBrTEVHdVRp?=
 =?utf-8?B?M1NXUTlRcE01Sm5uZXFNOWZ6eVVZc2R6Ymg0ZSsxMzBoeDQzYjNtR1IrWXJB?=
 =?utf-8?B?em9RYS96OVIraldOa01UM3VoUkNaaXVLWlpTd3dUOG9qLzFMVHY0QjV2Y1Fl?=
 =?utf-8?B?ellTVVFYdjExdkhIZjlvVnJmRnZtMmZEVjhrdE5vWHJZM3VhdDNia0lmNUha?=
 =?utf-8?B?U3pPMkZJSE1Md1d6NVVlM09JSHhHejlPeXYzSEQ2SVJUZUxrWlluNGZid0s4?=
 =?utf-8?B?Zm9xQWl0RWd6WTZ5dFF3WDlRWUdrYnpwSlc5anZHMWJtNFZkZytyRnRlTnM0?=
 =?utf-8?B?ckdObmdIa29uZGZRc3F4NG5zdlJwQkRwbGZQbzQ4cXMvaTVoN0ovSEhCYnFZ?=
 =?utf-8?B?MHd1bE1sdlhxT3NSbktsaEdqL2Nuc0FNQ1JIcXp3enEwWWgyYUNUSjhVbWJy?=
 =?utf-8?B?WWFNOFBJc0t3cjNGZlZ1WnpJcXFCTktYUzlNazFmTy9qRzJrNWFLQ1pyN2lO?=
 =?utf-8?B?U0tydjVwUm41b1EySm93MVBNTExRd3c4ZDQwYUNsQjRLSERTd2dJd3RYSHdv?=
 =?utf-8?B?RDlDWWhjaUJ6MklUMHdUY0tVZEYyV1V0enJTSUo3V0FuRkUrbHZFYlJTUU80?=
 =?utf-8?B?K0d1R1RkVFFGZWRZdU05OWhqbWx0Q29XSUxSSnkyOXhkR0VnanJ6N3NHVkxC?=
 =?utf-8?B?MmQ0TXdRQkZsM3NBOVZuMk1XS3NUcFMveklMK3Y0aTRqK1FMbDE1T0NTR1FF?=
 =?utf-8?B?aFAzaUprdjZ3RjJvVnl1OHBIT3duOUh2RnRyZW5la01yQXcyMjN1cDZsaC8w?=
 =?utf-8?B?L3ZVdzN3ckd5dis1OTdyb1V4eFRQV294RVlUdlQ4YXgrSmlUbHZPcHlsVWlR?=
 =?utf-8?B?UlFBSG5sRy8vcE5Fc2p4QXpKZ214c2k2OTJYamxyV1pKN05TWnlYZDgwRnQx?=
 =?utf-8?B?YUdzZlM4RGtnVVZPcGI4QmJoa0VZTWNmTHRiS2VIRjg5SG4xWWZ5V2UyR29s?=
 =?utf-8?B?M1dqWm1VT0xKWHovQ0FVNmtxK0JtdFhqVE1YeXhpUW9QdHoyeGRtM3ozMzRo?=
 =?utf-8?B?MXhIU2p3V0VJRm1xbjlrQlRwYk1neDBrZWNZcGRyOHZ0Sm5Fd0lZVi9KZ3Ew?=
 =?utf-8?B?RjI4L3UwS0RmeGoxcHVFRjg3Z3hFelhrUEpBWWZ3MUwzYmFYT3NKVTRQTTN3?=
 =?utf-8?B?ZWd0OFhhMGMrbWc4YUZxSS8xd282SDlyNW1vRzd5c0FaOS9QSE11NXVaYnV0?=
 =?utf-8?B?Q29Sc25Da1o4YnZXV29FTmRha3NPNkYzVjc1QVdZQXFObzk2Y05FVU9OV3lN?=
 =?utf-8?B?SmhCai9sditjbzVDTWQyTi9nVGNYZWFOMlZYNlhPamdVOThWUVRKWDA2aWZi?=
 =?utf-8?B?amFJc016S25NOFR3ZG9FbjV5L0NISlZKVGdVQWo3NnZCeE1rUDNEYk9iclR1?=
 =?utf-8?B?TjRFR29WZUY5V05LanlNaG91YzVlUjNUcmFleUdEbkVWVDJVS3p2dURkZE9Y?=
 =?utf-8?B?enpxTnlVQXhxWGI0cWk0a1QyVWVGb25QUVhvaUFJUVRrQkhtNXVmSG5ad2lz?=
 =?utf-8?B?QlkwT0VXYnVsRUs4N2JCcE1GMzJFL1duTzEwYk9HV0s5Z1l1OW9ZUzE0SjdL?=
 =?utf-8?B?ZmlmbHJiaTVIajJTZkcyL0hzejhaWElEQVNPNHpGTldMSGZkZm8vVmRRaUhs?=
 =?utf-8?B?ZUJ2akdBR1h1TmVzQzFFY3RiSXN1SFBnblRDTEVqSG5RVEZVdnpnNVpyc3or?=
 =?utf-8?B?Z1M3SXFPR2ZOaU9MZHBTKzN1TjhQaTJmdHBLWDJkRTlkZ2tVa2tUWU9iMlNN?=
 =?utf-8?B?OVo2MzdmUzEyUlZDK3NCemFjRmdFaU15QlAvcGVpeXFPUjdyWnJEWDVvTXRn?=
 =?utf-8?B?Y3owRXg3amNTYVQzZW9VMWlyZ0pNVkdzcGE0amd2UzBGNjVrT2JKbHZ5WDRD?=
 =?utf-8?B?djJaSE1aZFFqVnhESnFSSFY2YU9oSksyWjdmUTdaRWRKellCVVFYSXJZQjVn?=
 =?utf-8?B?MWZHcUNFWkw0MWpkMk1oMWhieGpNdmVnQ2ZndDIvaHdoZ2hpdGYybjRqTCtB?=
 =?utf-8?B?MlVxOGMwb0E4SklhRm4yeVdYWnR5TXlVblhHemJWcVJYNFdXRmJHcE5nTjU5?=
 =?utf-8?B?VjZGN0J0azRheFJPWTkvRU5MN2hSSjRhT3ZaV3NEMlZCc05jekpScnNKbWlG?=
 =?utf-8?B?QUlIOFFmQzFFZkI3NVN2ODlFWDJjY1RmY1VrSk15WlJDbVZkQ1VEdHUvMTIv?=
 =?utf-8?B?dmZTK0Nmbk9TRjJ1b29sMDBSQXRCQzRLUlZpU3pmbVp2Q1ZJbUxqbGwzc1Fr?=
 =?utf-8?Q?I+tj1Hz5M36MCFTU=3D?=
X-Exchange-RoutingPolicyChecked: P0j5GKg0MZu6tR1xH+VZ/obxmfuTttQdOQ6uGi+sSnp+jMoWVw2AC6aF2iynDbu8Xc4u8yRMZFekyLWhEyMpPXG54zQAYMq8HfR59KKCLBCfo5B755FHSdBm7HiHxu6/wcuKksUnXymttXpu3qdVZkvYfiCCUGah9Y8Xcn9YsS4rcD3T1NjN03tkMqiCjJZi+1Xx7XfB0t+TFzFeLox83aQlNoHhyAVPotaBFn8bAiHK6+DUaWYPNqO7vuOztSLBMLTQwUQFGnKiqsOHsHxt1+e1CZ3W+ZgNazgyeKK9bUarnfjo8+/pd3SUw9a/SKGYVHs1W5f/w84iKHbsg6xIJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d7ba8db-4661-47a8-c929-08df512fe53c
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:23:46.3181
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ChZ2idYnkRr2gr/ZWXiybdu3fQrKTufBBWEiABD5JU17+AADDZBI+ESyK7Eaz+PATa77faXznq+CFY8b6UciHQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8308
X-OriginatorOrg: intel.com

On 01/12/2026 12:54, Yixun Lan wrote:
> No need to set 1.8V Signal for non-SDIO hosts, it will duplicate

"!(host->mmc->caps2 & MMC_CAP2_NO_SDIO)" is a double negative so it
is aimed at SDIO.  Please clarify the commit message.

spacemit_sdhci_setbits() is for 32-bit registers but SDHCI_HOST_CONTROL2
is 16-bit, so it was wrong in that way also, which is worth a mention.

Otherwise:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> what sdhci_start_signal_voltage_switch() already handled there.
> 
> Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
>  drivers/mmc/host/sdhci-of-k1.c | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 68b9958f8683..f86f3636f5a9 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -195,9 +195,6 @@ static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned i
>  		spacemit_sdhci_setbits(host, SDHC_MMC_HS400, SPACEMIT_SDHC_MMC_CTRL_REG);
>  
>  	sdhci_set_uhs_signaling(host, timing);
> -
> -	if (!(host->mmc->caps2 & MMC_CAP2_NO_SDIO))
> -		spacemit_sdhci_setbits(host, SDHCI_CTRL_VDD_180, SDHCI_HOST_CONTROL2);
>  }
>  
>  static void spacemit_sdhci_set_clock(struct sdhci_host *host, unsigned int clock)
> 

