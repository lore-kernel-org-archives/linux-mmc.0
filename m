Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314742;
	b=Lh5sgv+OED5g/Jk572PfnjWk0V/6MBZvapHsqhtROB0m69Q+6xFHDE7Xxb8ERJhI39zn
	 Xp+zgFEDVYVrf5DeWAbuKjIWenTkphKhwdT7RO9SkpKrH4E+sB7ElwXYHQo7+mZGaJA6Q
	 xBMHzReUTyrSGH31I2CXSDG27AL2f4ull4U7WnepXhxoParocTqHb9fE8qdi68fNSgF3F
	 stxyYkcAxzZR23iay9PRdhb+rIOOOVFnCddUcLPJObAkta9fM7tV0fyBkkvYIbVmanzzx
	 NxtFsYYq2LB88jAo5SuBEWRk13Ltvfbx2JAFiqhjUndT6FuM0Ha2mt2mBFhX0oT1MEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314742;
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
	bh=6xpgqIvVC2gPQZGFfkyOwu6QDe4b7ThHevLb475NUfY=;
	b=EThpwK7dWlVnLZF3rrkXKtE+9gNLwsn9KQ83GJpgibz0sLiuNHErTqaZ8P4o0ERSKwFy
	 CFiDDMjsiG1zWM4rIG0tTEFC5QP0jKCzlC9xq5ImBVQBfkNrSxbV0nKSenPFHSVhkmf1n
	 xCsCaAwzCDNAfvHzOCyNS+7ipojbLG8ra+jUgxIpjubGiGN4vXOMYYnI29eMQ+U0JipNY
	 ks7EC9PwBntfk9FY38d6nfZnFJc7JzWfcAPEvNpVR4+YfqjE0EQmBQ8X/TFqbuNbDrnhH
	 kbfBBfFxLkt+36GRcY+ofCToGInhosae9kbG7Al/AnDBg82Ursri4I1J87nnWWr7Llw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YFtWHDVw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9778606A322;
	Thu,  3 Dec 2026 16:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9778606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YFtWHDVw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796314741; x=1827850741;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6xpgqIvVC2gPQZGFfkyOwu6QDe4b7ThHevLb475NUfY=;
  b=YFtWHDVws9FlKa6MkQxor7w+Efb6NlX4HrHmBl1gX+KSVfQIrgUzJs1e
   Vi0g3ctLVN+Zk+gn9twGTmwB3u3Zm00j4HVSzlYEuG1Qj+dQCzqtrw+JV
   QoqSNok7sXKrkQNn/x93rraRoltK27RXph2Wc8/FOmMQdlLQfHxUfQqSo
   0sR3gfkh1poDKEhlAFqHYfgYqxYmJOdwdVotW9H7l5zKKrjEqrUYNHiAq
   IJlEYYU6EAvwjDD1wdC7DhtqdJn0nGsTSQf3sBZUygZUPCy0TTlp1y8Zw
   wQSwqZZEsBh+qaSW1q1tRSK2ZKdo8NTmsV7hjt4iT2jyPualyvXgys7O/
   A==;
X-CSE-ConnectionGUID: Y1tqrYwNRo22JLxqVacLow==
X-CSE-MsgGUID: CIWLaKrHR560zIYMlrHesA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5186644"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5186644"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:19:00 -0800
X-CSE-ConnectionGUID: V1lECJnaQMSgIuhdlsnF/g==
X-CSE-MsgGUID: 7z9G/8CKTM+qMbK0iIBUkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14121570"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:19:00 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:18:59 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 08:18:59 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.3) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:18:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ht40M4zPoVPve+Vg837/GCDZjaAmwSSgI465kw6/4AZ3t/O3gVrvpA+gbKYZKbOZxh6fvt3zuSrPKxlLfEjoO4axQNQSqR/Km90xZMB93XsiYA1O3hI8ksk2tX1PogEWOxxsU9oOpqruWLP6kN8PssCQsSTGDsCzfi147yVIKjp6BCawzvpNcKrKTfd2xq64GjzCLlghWU9GUt435BYTqer3BVb53vksYi3fcIgE0QpStFoAqNkBg4d8tiKhsD+n8tLwC1ZVtX9zr/Vby70BaxK5+PLb4633WnSnV7gFfoW5JqO8DsYJuA9VFq4V516myOdx1QKL+kSMv3K9QFE9jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xpgqIvVC2gPQZGFfkyOwu6QDe4b7ThHevLb475NUfY=;
 b=VyUXL7H+hwuqA0YMPaw/ZeQs7XhbtOOY5At+P4EHI0ufGhdUV81JVAO2/8SaN0wewnWAUkwbQWMjo9c0/jNcLmx0PPCFuffrPFIi6o4S8LW0sTQtjbg0CS0jT44VjfxgJDCat+STjHVezA8tlyz+r0jYYXt6jD19+YXzdCyIW9qjKpsfPN78eeoeE1A2CCJYHhQeQZAnHxpiwiXvyQWmcINyhxKhdEWQ2VPojHD6J9Rp/FUrp8+LhAszPiRI2AmdcE/h3UyI/zghNGxWmroCo5XGfTI73Jzm36QUViJ6YYcAcUNl5IpWO+2pHIXA+NwNhJqk0wwudUvuB8vyWn+v4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA1PR11MB7175.namprd11.prod.outlook.com (2603:10b6:208:419::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:18:55 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:18:55 +0000
Message-ID: <521ebb5e-6acc-43f6-aa0c-aa7048644800@intel.com>
Date: Thu, 3 Dec 2026 18:18:49 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 5/8] mmc: sdhci-of-k1: Configure PHY mode
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell
	<troy.mitchell@linux.spacemit.com>, Hung-Chun Tseng
	<alan.tseng.cs@gmail.com>, Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon
	<linux.amoon@gmail.com>, Trevor Gamblin <tgamblin@baylibre.com>, "Vincent
 Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-5-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-5-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP191CA0028.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::24) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA1PR11MB7175:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b95e491-a984-4986-c729-08df5159206b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|56012099006|261021121427099003|261021123027099003|261102123227099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: r/HeipwaFallfuwbeoiGlWwdsGoGKNj7Gc6/m5D/tjt+DjnCQ9puBmbDcGJZYqR96TjL3ephnVMwdpkUqt0O5ZnLwjSWMxY2FccaKCLmHHB7UiFFrdulFLKnsPNUsoU0epLhqm9sOITbKN0h2Xj3ayHuK90debR4Y2l+Kk+34+8/iq8ctKVzLbqT5Ogzmx2gtog6A4/9sB9fDdclIwz+DTBPyXvP5eL1CZsbs2UZ/a3QXqqnZXKB1dL+9ge/8l67VMfJvLLg0GNsWBF2GNc81gDn++qHo6StlBZCqVTC+Hjul8c8KsI7jh2mCX8pxFFNXyGo6yEWcAsjAbjApXespdgSz44r1X7464TNbaDq40k6oTDTpUcgAuj1R5tmiMJJiEPktL8Hms6uR7Lj24REq/x07FbraQYNI2I2X/TqCRk1upfKN/q9Y1S8s0FFrVAEbjam9FrxBA97CvYl46eVaxzWEp+6m4CwnnIEKsvdFleXSBNhKWTm6m6x6nY0irDNtF8zJTZvDbWnK41c2rjPYx64QsYhNSguCt7E3db7PRKAP0L769V9MRddoFabwenxMMUBmOo/Kw98kp7BPVi0SKVeSPH9UZHDjBbCQxO9Ue+OYB67aqtmz1OPM/5biJDA8+QxLrTG/b7zOIi5QGIj13Sakp2yXm3SYK+NC9tod2c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UWNvUHJCUUszazF0NExkdFIyZEJhYWFsSWRrWmp4TEo4akNOUUpDRkl3RnJ1?=
 =?utf-8?B?WGg0RW5zWENySGZwYk9oNXlFaTR3eUZYdmN1cmJOUVNyQWN5SER5OEdqNi9j?=
 =?utf-8?B?YWJiVm5US21rNlNueXA3dUhwOGdBRWVsekw4N2RPSGJUZ0ZiRndSZ2oweGIv?=
 =?utf-8?B?cVZCN0ZTQ00yd2VUanVyUjlyaktzV1U1dG9TVytTNDRyUExESkVIMFdiVFBr?=
 =?utf-8?B?TktiV3I2NkFKTUQ2SGcyZmFzMk4zTUFZaTd6L0xjbFkzVTU3eEIwdkRkd3hI?=
 =?utf-8?B?VXRmbVRPNWYvSmJ5alZqMXlMWUJaREpRcXJESHNFTVlTaTQwMTlhakhYMTQr?=
 =?utf-8?B?eGxDeU5HdFpRNWEyV0Zwb0lZNGoyd05JRlRDZ2ttNFNpSm9XVjFhQkhDVis2?=
 =?utf-8?B?U1hhNEVMb3k5WENhQldpUUR3dEo5K1hYbCsxRUFxNUdjU1VpSGRjakpmb3hU?=
 =?utf-8?B?bjhuVlUrbE1mbmxBZ2RsdWFWN0QwOENPc09wZStndzQ3SEV2dEV0dzdxTGtW?=
 =?utf-8?B?NkYrdGNBb0ZoWFNLRzBoUmJLUk5OdW9yUGNBcm8xZ2VkbjY5LzRqTVYxWWNK?=
 =?utf-8?B?RWtJTm0zcHM4R3FKN1lZeXpBdk9NZTIySTV1bFNiWFBWTWlRR0VaN2VkNVFW?=
 =?utf-8?B?TUgyMk54M3E4cFR6KytEeklkS2FpaTMybnBIT3k5a25kNDR0dnpHa0V6c3ZF?=
 =?utf-8?B?R1RTRHlEVGl6WTFET0JnaXM5bEZkU25seXV0TkUwYXZNMFF3ekxaME4zTEha?=
 =?utf-8?B?RFJmbGloeWp3cFNNMjg4NzhPMWVxWjYxVTV0ZnNGY3g0MlY5WC9DRmNHRTVn?=
 =?utf-8?B?ck04ZFJ6Z29ta1RScVlqLzBCYUVhN0dmdERwMmFjbU5XNFk5d0VnSlFid0dL?=
 =?utf-8?B?eXM5bThZTDJZTDBmMXhOcllta1VVZ0JWejlISlZwbnNLSERTV29tb2dSaFJo?=
 =?utf-8?B?eGVTVDJLc2FkeDlrcXFSc3dSbFBLOEdqcjBqT3VTNElZc3FVNXBwWGxHS0tl?=
 =?utf-8?B?dXlhQzJkUU9sQkRmMU1WRUNoRG5BNHdRbzBRVm1oaTVHN3NDUWlvWWk2aXpy?=
 =?utf-8?B?MnQ5NHJEN3NUOUxWZGNlYnN3c1dEYjdEWUkyK3Z3anRLWXdodW5KUFZmMUc0?=
 =?utf-8?B?c21RQlJJT2NudmdqcHVJQkQ3UVVESXdwdmtiME1TS01KNTVzSGRPZlljRlJB?=
 =?utf-8?B?aVVZMlNwc1JlZU5WUSsySjkxQlowcjFMVnNsaWFNZGU0Qkg1aDZUS3BCL2w5?=
 =?utf-8?B?KzFXd3V0N3U5NDdFM2FNVkk1WW81VGp2azh2Uy84VWR3NXlVaEhnYng3OGRr?=
 =?utf-8?B?bUkyVDhUVVY3TXVqSFltQXVkTzZYS1lCT2c4OWJEbTZGUUFBSHlCSHpSSFEy?=
 =?utf-8?B?NE9WaW5pY2YwaVphU20xRkRaZ0llNjFuTHBPempyc0p2Y09pNGlMRjd2QUtG?=
 =?utf-8?B?MnMvV1BGY0pFQXQ5VVY3Z0FoVnd3TU1DZTNBK3hydC9YM1JHNDhhQXVyVDBu?=
 =?utf-8?B?Y1QvMWNZa2ZzaUtJbDhTdEtMV0pkWCtRNjdweHVGdzVRWkc3WVBhSHBENCtM?=
 =?utf-8?B?L1BxL0xGb3JTdUZqNlg4RlArb1owN2xUUCtSUEwvWGROYmI1VjhpUGhhZGRw?=
 =?utf-8?B?V2prQ000YkhqY215SGU5YnBic29OM2RnQVBZUFBTNHMxSXNDeTU1T1N3WUFN?=
 =?utf-8?B?WjlMbGJkMlhZRzZRVEFFemVNakM0OHl2MjhVWklmeWo0ZHE5dmNWK2NvcnYr?=
 =?utf-8?B?QjN6SE9BL1pPWm9WenNQSE1DbHNjSmM5UnoxUHNLbmRHbU9jUmtDV3ZpNmI3?=
 =?utf-8?B?bmxKNVJhN2RTN3hhY0RGRGRmSkp3c0t3Mzd3bkNVbEFLZEF3MjZhVGtQREZM?=
 =?utf-8?B?cDMwakRSdGNVS0RqSUtwRjR2dlRJNWNEd1o0dHpyV01jZFd0VjEwZSswZTVR?=
 =?utf-8?B?eE9tREdENlNrOWhqc05HOTR0YUFpWEE2WU5SZWJ0Q1M2VEdRWGlROUQwNnBZ?=
 =?utf-8?B?Tmd1NThDbGxpT3pnZ0xUaUNHOXRqclpCcUZ2Y2Z3MXJRTUQ4UVE5ZGNIT05j?=
 =?utf-8?B?RWZTVWVMTlBCcUhSSk5vOHlRL0FubFpuNHR2U051TjlqbTNhN0hMU29hblRq?=
 =?utf-8?B?aSt4dk1tM2VlRzJDZWxGRXBVQ0Y0OFp6bTdMeDFkcjBTVW5jV0hCYXpadGVC?=
 =?utf-8?B?SnpUZHZ4WllQUlMyN0lXU25iemhIWFRjZjlkVGdCT1VlM2owUGxuYmZQKzUy?=
 =?utf-8?B?NWRBNHJtL0dRVEJ2RjU2VmtTWGJwaUppbUh0bWVKMWx4Q3ljTk50aUIzUjNH?=
 =?utf-8?B?OVNSVW9LN0MzMnBJb2dRV3RyaVNVdnh1ZG0wbUJDSlBXMzdEejN2cjZIOWdl?=
 =?utf-8?Q?ADBiR4B0SDvrE/wc=3D?=
X-Exchange-RoutingPolicyChecked: RoKtQNzsPi9o/M1jSlcmfZbGHQm4UTYvndhqr8GSHUWZoGA76+qozerwn6qhbULTiGM+7ZC/sCZmJm6dD9Yw8zAqIHMTnXqT9piXf+kK3Czt/oLy9cDdVxJpO180TfU059tIw13BoqyzjhwbRoGExYXuZ8KqMOfu1qBwM2s8zg88Sq6AYJ2qx+JvaWi9GYB6nAU2FIbWU5Gigqld41EG+aVSHmL8MgER6kq+l41eCi/p2Hmqf8pj+udL9H4MeWs2ANclHKQEii0U9jL0LMyghNEqEuujMzaGXBx+petWTp3Znmcxh9mj3rwph3fqlm97CmaDLuVOPAWCZHHLAf1faQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b95e491-a984-4986-c729-08df5159206b
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:18:55.0810
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J8d7HOePkHjEEnbQuMATeaQbpwUHrNUJdj1+SfKM2T+AKOu2rX25JR0Emb/U9tMrRStNbV52ilW4GC4H76Sp4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7175
X-OriginatorOrg: intel.com

On 01/12/2026 12:54, Yixun Lan wrote:
> From: Long Wan <long.wan@linux.spacemit.com>
> 
> Apply PHY configuration only for eMMC hosts which enable PHY function mode,
> and configure drive strength and bias. While for SD/SDIO hosts mode, bypass
> the PHY mode and select TX internal clock instead.

Could use an explanation of what happens without this fix.

> 
> Fixes: f87b273e4b6d ("mmc: sdhci-of-k1: enable essential clock infrastructure for SD operation")
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Otherwise:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-k1.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 5fb4692b58cd..01bc0f4bd6de 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -169,21 +169,25 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
>  	if (mask != SDHCI_RESET_ALL)
>  		return;
>  
> -	spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
> -			       SPACEMIT_SDHC_PHY_CTRL_REG);
> +	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
> +		/* SD/SDIO: bypass PHY, use TX internal clock */
> +		spacemit_sdhci_setbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
> +
> +		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> +				       SPACEMIT_SDHC_OP_EXT_REG);
> +	} else {
> +		/* eMMC: use PHY function mode */
> +		spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
> +				       SPACEMIT_SDHC_PHY_CTRL_REG);
>  
> -	spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
> -				  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
> -				  SPACEMIT_SDHC_PHY_PADCFG_REG);
> +		spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
> +					  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
> +					  SPACEMIT_SDHC_PHY_PADCFG_REG);
>  
> -	if (!(host->mmc->caps2 & MMC_CAP2_NO_MMC))
>  		spacemit_sdhci_setbits(host, SDHC_MMC_CARD_MODE, SPACEMIT_SDHC_MMC_CTRL_REG);
> +	}
>  
>  	spacemit_sdhci_setbits(host, SDHC_GEN_PAD_CLK_ON, SPACEMIT_SDHC_LEGACY_CTRL_REG);
> -
> -	if (host->mmc->caps2 & MMC_CAP2_NO_MMC)
> -		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> -				       SPACEMIT_SDHC_OP_EXT_REG);
>  }
>  
>  static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned int timing)
> 

