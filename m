Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796128339;
	b=36a+HwYWL0vf/IZ0v7xhJAIcTvCbdo+90cBsSdyoTj88WUhBXtJ7KPKAg9pYK9XB36Ad
	 jx4HkDv0NKtX95pUNyqDYBZ9pQUg56NgSaTR7kkN91x89likjX0a/wpd7Nyn2RLa3ofHz
	 XpKb7hIJSMDi/C/KTu1OEkFwNvzAoHnPWoU5R3EgZsvwV2+CugRE5MavkcN2WmiMQnfzr
	 6S/6+fKveTRPM/2pTKTb7LmUlBpB0X2SStP6QQ6ObBTb2v0n8+0AKZDJm1avZlnxRIpIU
	 /dWCG8a0aG0DJjVFEpEUgPcVj9GscLUDQWSpSli5j28gZVXKttRW0KlwjzoIyaSciDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128339;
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
	bh=OxrsXuxGzdR5af2rquQxJy/7X7hIPzZBx2iQZ3GkIQw=;
	b=XkTAtbbm9jiKGErKH4wF9UWMcTOnDghaJlPnvaa5I1xLTWy/9xkFNkzRAadCCWepn7kC
	 5gayxeipgEoyrZLmEOaWwhqNankGKDFrfypO96a6xLhGrfOqq6rvUxH0dWQYS07PGZxqu
	 qzkBJKIKc4lNjXCHRgmfWEVTi0S2F7MLVJpxl7WPL6YSVpmo22C0f2LPJ3hnI3E0sPOZ/
	 RYoV2MUmNpEZscpNX0p790IVeMPMw6zNKiTYVAHqF2XULEi9Md5ame0IC1wFAAJXISQww
	 eWlenlDTIXzPKeCdPDljdz5EIOPXsnjAr5kbFQhhakB7cHhBg9iQMzEQmzu/SrCpTTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="F/5JzMYo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E791606A31A;
	Tue,  1 Dec 2026 12:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E791606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F/5JzMYo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796128338; x=1827664338;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OxrsXuxGzdR5af2rquQxJy/7X7hIPzZBx2iQZ3GkIQw=;
  b=F/5JzMYoPa7yf2y/kjIZQLOQL0d9qOHxb8ETMaF3TB71I3qPMZJHC4JZ
   sCvtsKwJVzwda9UNkSra6gAK76Nt78FkJUxB8JMuP6soHxRwzlqjNdyai
   LryG6LlWeX5TyyciyAOXG/uBVbSn+fxFj37Jy80ria99mWrZGAhB9ERtV
   DmKKc/ukC8bTFHcW4tK80jtlnueDRO1uRZVAIfRfmJ/zEDMFfZw3KXcBo
   9cttoX+uBq3pHi8yyKvrIBrcuGo5Xy0dKcIw8c+/kQ4/KuSZEKJQiyEwX
   3FKznE+CVtdOHKYklB7K4VJqK/LFCJ5LP990Sp2jkkpXWT6ZOhRgucm0v
   Q==;
X-CSE-ConnectionGUID: alBxTa7OR/27rT08bsNiVA==
X-CSE-MsgGUID: J1RTSWO4SziPMzwEJfmX7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4992591"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4992591"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:32:17 -0800
X-CSE-ConnectionGUID: 4jUF4Jw9SruEDKDCyUhp/A==
X-CSE-MsgGUID: J9n+CXvZTU682JQymIi50w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13546530"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:32:17 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:32:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 04:32:16 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:32:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqDbkqFJd6U64cMkUZMLrhkOK3gyENTYKyNzCOIFo7WK1rLt91fqlfrYWGTQ7Fkh9Eh6PzJOh+skxaBGfqpDKnqQO5tfDZ/xJpHj0wgQwTw/fxEyMBEIe/eSo9ffxPM4AwO2Qq4JtcbDONT6t9KfJ/wlrT6mEsxL6a5rXWf95VBT+A7/4zU+tS87tA/36L0yxYqLuIcKeGettuy3E/4iRR6kQzDId0Hvx/ElH7Sp/dNaVxj7VS2r8NsbufbgxgMeHoDoF0g9B7Iz25dirdE9XnDRprPA4F71QLlwKJGm3nXFwIxZ+JXzzD9iLaZ1TkChtEtiD+tov/77tWISzvpD4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxrsXuxGzdR5af2rquQxJy/7X7hIPzZBx2iQZ3GkIQw=;
 b=jvUbConAsbcdOlcIb7JQHySwVdadB5O2GnX77i4+0vXpZlXPOyayGNVHRKSgepWS5llNB+aEFQ/Tr6Uhc/O51rttbc7/fzIc2Zv+D3ZNO5cgYTDvFkqhaHZVkqGxRryHWMds+r44k1/EbfXXWsdaVmMsWycqGB8mOJR5SWb8wv/V4yFun2cmp4RgNq4Gq850PhTuWFpUcjqk/G2V7kCZKMtaQCcBNJDwjipLEIqdXXEns2gtgPRIBSIp3dBTNFYMXA29UkntaGEzuaU3WryfWdszmEk7+KGESd7q6BFsKZfUaCueM0xnS5MAjnvnM0ayPh4jeRJii3h07m5saWIOQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by CH9PR11MB801465.namprd11.prod.outlook.com (2603:10b6:610:311::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:32:15 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 12:32:14 +0000
Message-ID: <3d90d669-ab2b-479b-90f9-90912f9edb01@intel.com>
Date: Tue, 1 Dec 2026 14:32:09 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: block: Wait for idle before switching partitions
To: Bart Van Assche <bvanassche@acm.org>, Ulf Hansson <ulfh@kernel.org>
CC: <linux-mmc@vger.kernel.org>, =?UTF-8?Q?Christian_L=C3=B6hle?=
	<CLoehle@hyperstone.com>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <fab32f0412c96a10668e9c116abc19abc86710fc.1796065294.git.bvanassche@acm.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <fab32f0412c96a10668e9c116abc19abc86710fc.1796065294.git.bvanassche@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P191CA0019.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:54e::33) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|CH9PR11MB801465:EE_
X-MS-Office365-Filtering-Correlation-Id: b59276b1-bc63-43d1-2c18-08df4fa7211e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|18002099003|261009220027099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|3023799007|22082099003|10067099003|56012099006|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 3ZTIbu77n6A6yGF58DLHXfq2uXiiI5cNWw5nBZbUTBGMn7RrPu5/cgB2+8AL/qz7agKnM1x4zUf8tvrebxnO+qvplncB7IxqSTT6ZnFQLfY1a25skdyXMpHNVC6S9A/5oKilNGgoGfdvV48XCNFJz261D/uyIOe/9PgFHodTJP40gaEkuqONrp+bwaJKutBMdc6fKwBZGTeDiK1KhOeVY2Zxkd2N155f3lIPiS70VRzgIaQx8xZ3ckkbt7dSPM4Q0nBzfIBhG645UqRua3AS6zHBwzKqSr2tnAqSpO3eMXZ3GrifeIoQxjUuHYlTzKtpRXjY0lZXLQdj5hnMkF6xLx1OQGeX1Boo7y61/DX2/bxebF1yd2s1hLhbfvoEGRYKhWYlWCtaOnvBxHXThTk/vzRLmWde4BXkZZQlqUravyCco1NA/bqtLG6bmK5sqxs4fHog4JE5Rm8DafKFg4tOcB5CspKB6wGQyOZnyDsB5p8TwKxJVnLW2wLOK6wiOf/OWr5dnIodxgvzhwPYDclrjTz9d0M2pGnzVmDu1+mMy+Ebecmb8JIVupxY5LvRl1IwncZ1ZsLkoHVwa/GxHBonmHm324x6vFkvjMFTTmMR98ZuAdZb0QtNsyhjoyIy5zXkkP8wCjhnJ5Lp4A57lkQY57P5xL6z8gWVYziRhE58O4Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(18002099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(3023799007)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3VVTHVWclJ4TmR4UTVxUTU3WTQvMklIeVFOV2ZHeEt6YzB1dXh2N0FZMjdt?=
 =?utf-8?B?R1pIWXExaEQ2MWoxZDZJY1Y4Zytua0NaaEo1UHFxQVVxVFh3SHBlbC9XWG5i?=
 =?utf-8?B?bDQ3N0VTMy9qaTVoVjdEUWdybHNxeTRzTERBUWpGaEI4WWNDWVZSdE1hTXQz?=
 =?utf-8?B?U2J3U2RJT3lzdkZicHBseTkxd0pMQi9sZjdlK0U0YzBWYzRZYU83Y2hMUkVi?=
 =?utf-8?B?OUdTYU9LMVlVRW9ITGl3M09HVFZqbm5PU21wMXdXMVFQVlhsdVJHbUdudUhy?=
 =?utf-8?B?THBPZlYyZUZHdUdoUlByMmRBK1RTUlJvZFlUUHpDSTQ4UmJtVytNSS9PQVFk?=
 =?utf-8?B?aGRWcjJVamF0NG5SRzh2RjFkUEhERGk4dVpsM1RxQnc1YlQweDNKTmI4K3J3?=
 =?utf-8?B?elNBV0pWVE95VytlK2gyanV2YXZyVUsrWUVSNmVLVlM3Vys0R3p1OVBIOHcr?=
 =?utf-8?B?VDE4NW11bW9tOUI4RU5WKy83THRIWlRWTGNROTRwNFQvYnpvYUp6S2xvS3l1?=
 =?utf-8?B?Q2lMc09MMWJxVC9ZTGQyWEIvK0xUdlkzRzA5TVJNL1BmMzduM3VMNTBLZWZ4?=
 =?utf-8?B?UVZxVW5BdTNwQWVhZkwzL0NUTGhtS2xzd0dKRXlGT01Ud1NPajBUS2xuYVQ3?=
 =?utf-8?B?NjBkRjJYN0RGVFgwdUpFV1hiT216YzFhSk96VVByZTQyaXFVNW02T0tqbUVS?=
 =?utf-8?B?SXp3M3pwRWlxdmFHcHZlaTFFdTFINTVRbnhVQnFuUmVTOUNmM0tucG9iYW4z?=
 =?utf-8?B?cFlDbFI0ZUw2dVVydjdlNFppR0l5SW5uREFnZzRBK1VqTGhqQ0s4ZmQreFpK?=
 =?utf-8?B?NkFZbUVqR0pGb01mRDZVZmoybmRXMjAxd1AvM3RTeEpncEY4dWl0Zkcva25h?=
 =?utf-8?B?aHhRTmw4QlJleWtlSEllbldycWo0dFpsWmJLM3Q0VStqcVVTUWFrNXRzZE1s?=
 =?utf-8?B?VjJEbTd6cURBWUc5Vm1EQkcxNkhOY3hOeEdEVlc3R3dFV0FuU2grWCt2QmhU?=
 =?utf-8?B?SGNTQU5UMk1oclhQTHVxeDNmMGR2SU9EQlRpT200M0NHeW51VWQ3bHlPRkp3?=
 =?utf-8?B?RGJlKzRCbEhjTHpjaWZuVUFLOG05VHRTbUU3bm1IcDNQUHgwRml0bTN6REhv?=
 =?utf-8?B?ek90Snd2UmFVV3YzMi9rbUNnUXVpWmhiUHM3OWhvQmNvMGlLa3lxcjA0MXZW?=
 =?utf-8?B?TnIxQ1JEcG1peDBrbmc4bTYrL2M0N1pGQXJ4VnBGaDhtTW14NlB4OFZzZjlk?=
 =?utf-8?B?WS9XUlVYeGwxNHJQczdXQXB1MHhONlNYVkJ4dGh3bVM1QzV3dVJWbXRiUE84?=
 =?utf-8?B?LythK3JFYXFqbVM1OTZRRXdLMW5WU0xyTnBmVmkyb1dCTHJ2dTFla0lmMEdF?=
 =?utf-8?B?THJzY3JHcTNxWnJ6Qk9FSzYxUmpsMzVIaERJUWJid0tNL2lLQjR4alI2NkFC?=
 =?utf-8?B?QUFXZXpRaDdYWTVDSUhROHlvejRWTFRBZGpuTVRCVHBaTXB5SWVCRWlpcU9j?=
 =?utf-8?B?VUdHMHlIMFdnb0NrR1pNL01TT29BdHZiRjl4a2xSOUMyc0pVTXkwRFBhOWNP?=
 =?utf-8?B?ekVieFJjeG5hcENUbmpWUjVlN2xrdU4rSmpiZkVZV1pYcHNmclRCbVAvbXow?=
 =?utf-8?B?YXhUNUZLWTZyN0RDb09pdzVvdE1vV2NUa3pVNTJrMy9mVVJWRFAvKzJBdk9S?=
 =?utf-8?B?YnJHRkpmTmhzWmJ3MHRzNyttNkk4dXdrZmJacEEzWXZkVytlNllobk9jUlpk?=
 =?utf-8?B?NEZaSnBKTFlZcWk1emFpNnRtb3FQcnF1YXRvRlNZMFg1dngvZHRCby9ibGww?=
 =?utf-8?B?b3Q2cndTaFdXMHA5NlVFdE90ZldTNUVVc1gxN0xVeWRNaFlBcmpYSXZjb01X?=
 =?utf-8?B?WVJXblJDUVV3dGpVbDdQcnNZemFEeEZkMzlVQW9iemcwRXVQSHdrZDhtYTl4?=
 =?utf-8?B?a0tQY1N1NDVkeVJlZVY2OVF0WStweFdlcnVnbkNVOUFGWnF6TWtZSDdBMlF4?=
 =?utf-8?B?cE5lVmJROHphdVlGdkZnaDQ1Rnc3d3B4dDRISEl2T3ZPZUpSNGdIVVBUT3dY?=
 =?utf-8?B?bVF2ZkRlazZrM1RmNXZuT2NKYmZyZjRaRWZMOCt2WklzNFlWOGtJTzNHenZ0?=
 =?utf-8?B?WCttVVBEZjBubWlpWGhwYjNJU1hPMWtnTko4SnpQL0U4c3Nhc1ZUU0hyNVRZ?=
 =?utf-8?B?anRxdnpsd0JpYlo1aWUwNW05L2JoZVRoeXFVcGtHMXNNMllGc0hBR1VyZUcr?=
 =?utf-8?B?WUxCb1BaNjRuQUpDSnlWczJqWC9yUHdQZE1RaEFUVDErUWFtR2g4YlMzQzBj?=
 =?utf-8?B?RHhPOWt4cXJ2VlliOE9lazRrUE1KMTVacDhNM1RLeXd0QTFRYUxUOEtiNEdF?=
 =?utf-8?Q?pvj2HjGv1mabWaU0=3D?=
X-Exchange-RoutingPolicyChecked: bQf7qyN0dMeG1mrf+NDd2CnGhvLMF5e9S5jWVEfnGe8gWyqYTOhNxDUq8lIlq1dXs6Oc7idN4/b0O4KutDBrLJy1i0Lky/ZM8+eopyJzGlB1IzJsYv3JocnmihvYmQYFUCZxGLdgCnYSazB62AyMB3Pcgk3mqhFNeNjFMSAe/+H+PwCFE1GBD3KyLfbx8q+EekuyLj129/R4NaR+AiAliK9CuQcmIKeTf5Zm2LpdAX83o6fUdhr2eGzpsVKatIFnqfsdCtaO22KwvrFA/hFvPIGxsRZCVLmVK49pT90jn85e1uvC6ZIQfQalUb1rvHK/uq9T878pyjotkdZKDpFHuw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b59276b1-bc63-43d1-2c18-08df4fa7211e
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:32:14.5639
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PcJRovfquYekVm9GMf53v2hzoW50NdZRvhzfilzNzTlvwveSh099q76s5B5GqPY/g+nS9JnOlyvAKsWAS8f+MQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB801465
X-OriginatorOrg: intel.com

On 30/11/2026 21:02, Bart Van Assche wrote:
> mmc_blk_mq_issue_rq() calls mmc_blk_part_switch() before it waits for
> the previous request. That is safe as long as part_curr matches the
> partition of the request queue since no command is sent in that case.
> 
> Since commit 406e14808ee6 ("mmc: block: Remove error check of hw_reset
> on reset") mmc_blk_reset() sets part_curr to MMC_BLK_PART_INVALID if
> resetting the card failed. From then on every request submitted to the
> same queue sends CMD6 from mmc_blk_part_switch() while the previous
> request may still be in flight or while the mmc_complete work is still
> running error recovery for it. Two contexts then use the host at the
> same time, sdhci_send_command() overwrites host->cmd, the completion of
> the overwritten command is lost and its submitter sleeps forever in
> mmc_wait_for_req_done(). This has been observed with kernel v5.15.167:
> 
>   WARNING: drivers/mmc/host/sdhci.c:1612 sdhci_send_command+0x7b0/0xf0c
>   Workqueue: kblockd blk_mq_run_work_fn
>    sdhci_send_command
>    sdhci_send_command_retry
>    sdhci_request
>    mmc_start_request
>    mmc_wait_for_req
>    mmc_wait_for_cmd
>    __mmc_switch
>    mmc_switch
>    mmc_blk_mq_issue_rq
>    mmc_mq_queue_rq
>   [ ... ]
>   INFO: task kworker/0:2H:8115 blocked for more than 122 seconds.
>   Workqueue: mmc_complete mmc_blk_mq_complete_work
>    wait_for_completion
>    mmc_wait_for_req_done
>    mmc_wait_for_cmd
>    mmc_blk_fix_state
>    mmc_blk_mq_rw_recovery
>    mmc_blk_mq_poll_completion
>    mmc_blk_mq_complete_work
>   Kernel panic - not syncing: hung_task: blocked tasks
> 
> mmc_blk_reset() also modifies part_curr if resetting the card succeeded:
> it sets part_curr to the main partition before switching back to the
> partition of the request queue. Hence the same race can happen briefly
> for request queues of other partitions, e.g. boot partitions. That
> variant has existed since commit 81196976ed94 ("mmc: block: Add blk-mq
> support").
> 
> In addition, if a pipelined or synchronous request passes the initial
> part_curr check while the previous request is still in flight and that
> previous request's error recovery subsequently calls mmc_blk_reset()
> and fails during the wait, mmc_blk_rw_wait() still returns 0 and the
> waiting request is issued without switching back to the requested
> partition.
> 
> Fix both issues by:
> - Waiting for idle before calling mmc_blk_part_switch() inside the
>   part_curr != part_type check in mmc_blk_mq_issue_rq(), so CMD6 is
>   never sent concurrently with an in-flight request or error recovery
>   and the hot path is unaffected.
> - Calling mmc_blk_part_switch() again after mmc_blk_wait_for_idle() in
>   the MMC_ISSUE_SYNC path and after mmc_blk_rw_wait() in
>   mmc_blk_mq_issue_rw_rq(), so a partition change from the previous
>   request's error recovery is handled before issuing the new request.
> - Annotating concurrent accesses to part_curr with READ_ONCE() and
>   WRITE_ONCE().
> 
> Fixes: 406e14808ee6 ("mmc: block: Remove error check of hw_reset on reset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

Might be worth adding the fixes tag for 81196976ed94 e.g.

Fixes: 81196976ed94 ("mmc: block: Add blk-mq support")

Otherwise:

Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> 
> Changes compared to v1: fixed Sashiko findings.
> 
>  drivers/mmc/core/block.c | 42 +++++++++++++++++++++++++++++++++++-----
>  1 file changed, 37 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
> index a02bb2fee874..e9d355819961 100644
> --- a/drivers/mmc/core/block.c
> +++ b/drivers/mmc/core/block.c
> @@ -947,7 +947,7 @@ static inline int mmc_blk_part_switch(struct mmc_card *card,
>  		ret = mmc_blk_part_switch_post(card, main_md->part_curr);
>  	}
>  
> -	main_md->part_curr = part_type;
> +	WRITE_ONCE(main_md->part_curr, part_type);
>  	return ret;
>  }
>  
> @@ -1062,7 +1062,8 @@ static int mmc_blk_reset(struct mmc_blk_data *md, struct mmc_host *host,
>  	 * upon failure it might not be, so set it to MMC_BLK_PART_INVALID
>  	 * in that case.
>  	 */
> -	main_md->part_curr = err ? MMC_BLK_PART_INVALID : main_md->part_type;
> +	WRITE_ONCE(main_md->part_curr,
> +		   err ? MMC_BLK_PART_INVALID : main_md->part_type);
>  	if (err)
>  		return err;
>  	/* Ensure we switch back to the correct partition */
> @@ -2319,6 +2320,19 @@ static int mmc_blk_mq_issue_rw_rq(struct mmc_queue *mq,
>  	if (err)
>  		goto out_post_req;
>  
> +	/*
> +	 * Recovery of the previous request may have reset the card and
> +	 * changed part_curr while we were waiting.
> +	 */
> +	err = mmc_blk_part_switch(mq->card, mq->blkdata->part_type);
> +	if (err) {
> +		if (prev_req)
> +			mmc_blk_mq_post_req(mq, prev_req, true);
> +		if (err == -EBUSY)
> +			err = -EIO;
> +		goto out_post_req;
> +	}
> +
>  	mq->rw_wait = true;
>  
>  	err = mmc_start_request(host, &mqrq->brq.mrq);
> @@ -2353,17 +2367,35 @@ enum mmc_issued mmc_blk_mq_issue_rq(struct mmc_queue *mq, struct request *req)
>  	struct mmc_blk_data *md = mq->blkdata;
>  	struct mmc_card *card = md->queue.card;
>  	struct mmc_host *host = card->host;
> +	struct mmc_blk_data *main_md = dev_get_drvdata(&card->dev);
>  	int ret;
>  
> -	ret = mmc_blk_part_switch(card, md->part_type);
> -	if (ret)
> -		return MMC_REQ_FAILED_TO_START;
> +	/*
> +	 * mmc_blk_reset() sets part_curr to MMC_BLK_PART_INVALID if resetting
> +	 * the card failed and to the main partition if resetting the card
> +	 * succeeded. In both cases part_curr may differ from the partition of
> +	 * this queue and the partition switch below sends CMD6 to the card.
> +	 * Wait until the previous request has completed and its error recovery
> +	 * has finished before doing so, since the host can only process one
> +	 * request at a time.
> +	 */
> +	if (unlikely(READ_ONCE(main_md->part_curr) != md->part_type)) {
> +		ret = mmc_blk_wait_for_idle(mq, host);
> +		if (ret)
> +			return MMC_REQ_BUSY;
> +		ret = mmc_blk_part_switch(card, md->part_type);
> +		if (ret)
> +			return MMC_REQ_FAILED_TO_START;
> +	}
>  
>  	switch (mmc_issue_type(mq, req)) {
>  	case MMC_ISSUE_SYNC:
>  		ret = mmc_blk_wait_for_idle(mq, host);
>  		if (ret)
>  			return MMC_REQ_BUSY;
> +		ret = mmc_blk_part_switch(card, md->part_type);
> +		if (ret)
> +			return MMC_REQ_FAILED_TO_START;
>  		switch (req_op(req)) {
>  		case REQ_OP_DRV_IN:
>  		case REQ_OP_DRV_OUT:

