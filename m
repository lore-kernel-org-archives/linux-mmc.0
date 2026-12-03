Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308748;
	b=jx1IqCWifQHA58cyYiSTSeh46avCbg/hgNdQ1zy03Je8Z7snKxNInV8UxFH5ATrxUSXe
	 UDFMrwSqPoenDrBSamhnhRrRMc+jBn8zJaU1FYN/7liIxNtvI64UbDk5PYr66ytbt2EmY
	 fBa9q67ts+TTdFmUvSTl+3/1HbE2WHa1TQpKS5CVtYYXRnlcuIOUOSP2altKTcjuChUNs
	 GGE3MM1RPKUTbvSty2DVP1CE8SUcgh36gXa/0BwiWzyKgB+ob/CyLs8zD9gcENd4Bmc7T
	 QosXyLs7Wb6KlU9ood8FrrXn2hetOXCHORMirgI+5oor/OZbB1ST1tWt3xjEDKu80FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308748;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:From:To:
	 CC:References:Content-Language:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=kx5+HBkJKXukmtTogClV2U7ZcS9MDs7TPJkvXRoToDw=;
	b=VFliE56Fg2FL397MJ25p4JfbO6hxRDDfr9np2BuZFiK5VMTMC8trr0cT4/QFzzmGcX3S
	 vAamLVFvki3dhNoO19zRkr9HX6omVNPWRFqUV516nd5Va5I9PFYSNCoM4fzZA0Ri0Jihy
	 YH9/wz8BQv3qZ6gITGu8g7BGVgh5n4ix9NmRbCjTFH2fOeOf0e16/P6RBsPyydYgWQk5Q
	 JubrLdl3O6O6bVxfMj7F9nBh4f2DCoxrSTmqabiJggHu2eUveeLqB8nT6X2JWhSTSRk/x
	 s0Qilg8orZjbCIfb+qqNE4ECzUgNb/pbfIeIc0EFFJkIu3c2euCOHsQ35pjdyPAV3Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Z0/wwfzZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80395606A32C;
	Thu,  3 Dec 2026 14:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80395606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z0/wwfzZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796308747; x=1827844747;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kx5+HBkJKXukmtTogClV2U7ZcS9MDs7TPJkvXRoToDw=;
  b=Z0/wwfzZE9AZ6vt2K738l+adeKwpjbi/xV4AXcGG7uuy0o4B2A86afeZ
   f28npQxgbCGHGf0wxrbBTbj/LsTzzf9aoBFuttMvfbFF+A+jEu9pPBNLs
   YtocB6rGr2+3hwuZ9PAlo5SRIQa4YlpWnAalWMcSbAU5IwyegE5tRKCnv
   +P5ndwnH/fv2OTltJeAG+0nsMtPqBRcakLxAJcSBWnMSpWip5szBExrX2
   KEYV2ZgfE850QHMAnnXiyJSux3t0VtjyePUdFaMj8Gx/1hg+fnOkjbxpb
   Pbt560QzetzgiwNpRWDwv1l11b4qoKd+4pBxW5crJ1mSdRS75o0SVP1mX
   Q==;
X-CSE-ConnectionGUID: hBK8L5I1Reuoj0QiW6yCpQ==
X-CSE-MsgGUID: 20qZahbeQIOsRxI1Az8bWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5316895"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5316895"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:39:07 -0800
X-CSE-ConnectionGUID: KxRykRXWQMWctZYuEIZVMA==
X-CSE-MsgGUID: f94nH7fFRmyC1DJDmVwdYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14028438"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:39:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:39:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 06:39:06 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.29) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:39:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JKjr8th43oLzXc+PXrcFLRvxecVtOTGmMwVkJgyJTMovf6gTGE9cksT0tjWbtRDyCEnkloEhqIiJWmi0dhuATDO75ri/H4GAAFp9QAurqHSxg/ShKb7heguDw8ssD7FGu9JRNbePYj0sS8oeVr+P5MFqwkZNuCYNo+UsIX0zda8qKj62lWMpeW99Vii+1Kolgqk+u1XWwAO9QPnz/BHoNxFTag15EIcQo8dPhYc/cQ5zg0GgXGnwr7xrNGL1o1kbXla/rfK6KVXdgFdHoHW4cUNtB6OcvJ9zNW9COemiBc2GSEZ2ksTF+A+ff9PxCN41n6bIvZC+coKM0YaukgfOgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kx5+HBkJKXukmtTogClV2U7ZcS9MDs7TPJkvXRoToDw=;
 b=okOQCi2o/LwzRGhnPhugNz8SHhnbXbrybXt9IHHiXbQqoOgy2z/cn0DB95DLNVvNmSZItgqjrme0jysij0gb4z+DLYOdGZj6TDuQK26VOYm8AyUz5YcKQMtlxcM6CATTiK7xbTCFQbithsjCUbrIm1lYEkI7WIlmnu8y7FpPZMqCBkZbiuMOh5E+OmwrlouiPcytSbxYoaVmQBfzxjfwDZsq2RfVWqmohY5d9WDwrTMZshRMXDb0jqEoAYiCfBQyndkC+ZdVYcIXuvcKo39ZhPmZ4SCTrBaP/+7cUMiSJrgvDzxJzNqp4Fv4kSADp5wbVpwI/mPsajgkEAC4kId+gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA0PR11MB4655.namprd11.prod.outlook.com (2603:10b6:806:9d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:39:03 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 14:39:03 +0000
Message-ID: <14243aae-f715-4575-a4d6-c00d31a5fe6a@intel.com>
Date: Thu, 3 Dec 2026 16:38:57 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 4/8] mmc: sdhci-of-k1: Improve power control
From: Adrian Hunter <adrian.hunter@intel.com>
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell
	<troy.mitchell@linux.spacemit.com>, Hung-Chun Tseng
	<alan.tseng.cs@gmail.com>, Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon
	<linux.amoon@gmail.com>, Trevor Gamblin <tgamblin@baylibre.com>, "Vincent
 Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-4-6645f4fe6eb1@kernel.org>
 <ec0687b7-f608-46f6-882d-ed6bc7fdc7d8@intel.com>
Content-Language: en-US
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <ec0687b7-f608-46f6-882d-ed6bc7fdc7d8@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0250.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::6) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA0PR11MB4655:EE_
X-MS-Office365-Filtering-Correlation-Id: eb165f10-2898-4d77-723d-08df514b2cdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261021121427099003|261028144727099003|10067099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Zdc4jxO9TqJ8TKaNIbTf7sokJl3MJCEUCL/u1lgdv8++iz59tybnxRwPg3TygUhS+tP90g+WN3B0b6aIpKXsmNlooktaW8yvcRU+uoR+opN1iyka25gZTnOwjBL434a0IfjenBn9wbokgUFB0PzTnXtzmcqeLy4aoSdiqRnjysDd5emC/LXlkX6n01J9nq4Qv3k4/iCDMXvneOYVsz5VWtknmniHl2tm8HY/dRyRuQhMMRfv5skt9E5g8JrGjrFqlxe4Ho5240uSc6zU9qvHgxj7KGHS4iEeGdd2CjdxF7thfYoF5Y1p1sKAEzSllmQ1OthMcAMrrul/hJVko4He8Qfjg3Wlf0C6TnwkimJPnkWP9BqyDfSqwHdzho825DvHCppKQ3OZdv52S0RuOPISJehdvafoCpD5REL4s+pzNhrraY3FCQX7XkOJ4YIyHs34+Cb8wccTl8LtlfLWuqOU1gtECOTDcnuz8Pi4r5ozrDV2nNC+5u1GXuls+B6zxvKPYE7X7c+v372NvsoiVKUjV/CnNLMrMevqFwyXUgTqfKa36QLCeJFN3WxHIWeXEaYWcCc6ZQ35invJ4q6pGLfR359dxENKJDukZWcQ3so+1mO5XBSxaa/jUXM7vbxSWPIRSooqGIgAnaCEuQq6WnsZIdizrP3vlupBj7RuFQJkN98=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261021121427099003)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkYvMmtrTHNsVnpnU0tXUXpnM0ZZZFV0Z255bzdUOEt5bk1kUi9aSkttbGl4?=
 =?utf-8?B?T2hUMUJSYnFUUGFBVi94a0NYVGpFRFhKbU9zZkpSMGQyZTFPcnVvTWo2U0la?=
 =?utf-8?B?RVc4d2VXbS83Q2VYL0RORGVMcFhZVmhDbmpheFZpeXZQU3Q4V2dGN1hveUlD?=
 =?utf-8?B?aTUrOFRJa3ZnQ2IyTS9ha2RiWUlETkpKNjdoaU5EYm5pOEw0QVo4Q3BabmxJ?=
 =?utf-8?B?bHZuZHZqRURUcmJCTGVnM21BVzdJSDdEWkNOZ2JBakFTa0tzbE1xV0FQOTds?=
 =?utf-8?B?eE5tOHFFWlcwWUFZRGFGUStucXZnNDFET3VWbjQvcTZMbkZ3WjJtMldxN1U3?=
 =?utf-8?B?YklzYXRnS25CdkhXU3FySGgzL0pQb1RrTi9KVkpwWG56NTVFK05zUHRHUGEy?=
 =?utf-8?B?aUtERk04ekJWb3JCeCtqOW1vN3pPM2h0cjhoWmIvcnBUM1poMEd2dG5LRmxj?=
 =?utf-8?B?ek9lNlhkRTFhTzNwSHF2K01KMVJEanhCdlQyR1NSMVFjS1h4MHBOcFZVRXpP?=
 =?utf-8?B?L1JTUmJYOU1XSWxGVkg3ZEMrMEFJYThweVo2bVdRN052LzZRSmV0TytITGls?=
 =?utf-8?B?QUtTT1NuOXE0RUxOM3BxQkR3Ymt5ajVDUEtVbHBQcmllR3F2KzROeFNyNE1a?=
 =?utf-8?B?bFlXMUpOcFNTWUd3ZWNhNDlzbjllR1piTHo4V0NabG1wVHJJbHZkeERSWURB?=
 =?utf-8?B?bmQ3VCtUR1FSNEhLaE4wQ3JEOVlkbmZWZnAwNGo2WXpVUGd5TVdaNzM1ZU5W?=
 =?utf-8?B?eWJtVW5KNHkzQTBsSzNXeGRzNVZlVm1qK1MrN2YvYzdieEVSaXNkN0JseUZ4?=
 =?utf-8?B?MVl6ZnA5cndObEk1dGQxQXA3Tlo0V3E2cWtORHR0MmxtQ1poRkVlbFYzL1Ji?=
 =?utf-8?B?amNvbisxWTZuQUxwN0o5Q3lUT2s3cmc4bnVuUllxTm15MHdhYStsQWxzRThK?=
 =?utf-8?B?NmpqY3dpOFJDWkFyMTU3VzhrNlE1MjFWbGVjMWhEcVZlRmJwc0wzc28yM2xW?=
 =?utf-8?B?VllUMWJ5VUhhVFZWeXBabVVCRFZFYkp5dFpaOFRRWGhGL05UYVZaUXJQSkpl?=
 =?utf-8?B?WEFmdHlHNDNyUW82OWZ6TGM3T2ZSUVY1aHRUK2J5Q1RVY0JvdTdtTWZHTEZH?=
 =?utf-8?B?d2h1cHhETlpqOXJZY0NPVHZmY1RDTUJaeWdQZEdoOXFybmhEN2NhZGE1MGV0?=
 =?utf-8?B?MjRmTW52amZoRkxrWkllL0F5V3o0M1Y1UDZHclZBVko5eVpqMGJjVHMzQy9n?=
 =?utf-8?B?eWdkaG9SQ2FlWmxndzRnUWtKTWxEeXRMbWtPNzg5d1hmY2ZocHVqa21UeXJN?=
 =?utf-8?B?NkNoZTFzZnNFcURIbFF1RW1WSUM5OGxWZ0RJSkJjbHI1SW91KzZHb1V0WDht?=
 =?utf-8?B?bzhHc2o5MnJiWURnSWFjTDd4MUUxS2RYWTkwTUhYNytSZGh4K0tSTVJNOVNZ?=
 =?utf-8?B?bmV6RHFrNE5iSmswbGgrY05DdDFGK3FtMGM3NVlxTUp6eGZhL3VEN1B1c0xE?=
 =?utf-8?B?cEpKRGlRVkVkcFovODducGtaaHVQSHNJNitkakNoSjBPYm5WR3RDZ1NjSnBS?=
 =?utf-8?B?czRhMVVIbXpLSENidVJ2UXNWaXIwQVc2RVdqQ21PU2dVQjVOK25Oa0FTREhv?=
 =?utf-8?B?bnNPTTEyZ3Z3WkFYY01sd3FrMjdLK2VjVzVIQy9oZDZmdE9hSW42V3krMmIz?=
 =?utf-8?B?d0pFZ01MOVZHbWVIcStRRThsc3BsZjBqNW11ZTBMeVluejQ5Uk03VGJMckpM?=
 =?utf-8?B?V3paV0pJRWlVdk5MZlM4eTlUZGhtM1dsYW9PMVRLMHFzVkttZkJyVW03MHgr?=
 =?utf-8?B?ZDFMc2gzKzRpNUd6eG1GcUlYVE8vWlJjNkFDWHdxTWxGWjNUNHRlc2VtVWd1?=
 =?utf-8?B?Yi81eTZNVHRpQ2dSRVVUQys1UmlLSWlrcTJ3b09FWEs5cjdycGJKLzBDa1Vl?=
 =?utf-8?B?SG1aODZuZjlLT1ZDVmlDOFRNOFk4c0g2RlphZFh3YUdBdzVtMElFVS8rMjdB?=
 =?utf-8?B?SWRkbnhDeDNDQTNicTFxakZBRGp1STlvbnRjeG5RTng3VFEra1VrdGxKRUlB?=
 =?utf-8?B?SU9Tbk1zUERYbXFubHZyM0NlOW8rQ1N3NWdHaWd2WGhyaWwvQk9VWXFiNzM2?=
 =?utf-8?B?K242OWNuUTN3TTZpSTZJVjZldmIxeVZFdTdHaGd2dGg2cnIxU3BoSjU3bjNM?=
 =?utf-8?B?bmRFM2FQTEoxbVh0VlZBSmM3a3p0azFhLzdqTGw3cmt0eFZCbUFzbEtpQjlr?=
 =?utf-8?B?M2NTSnY0M0VIb05wa1JETjluM2UxcG1GTnphMDZpUGVRNzUycVdlYlh5VStB?=
 =?utf-8?B?Nko4WG9SbGIxUTdZM0FuK2prZnA0VGt3VjNzRHk5dXp2UEtkdEJ2YXR4RnZO?=
 =?utf-8?Q?+TQWW4Ye4XUFRkO4=3D?=
X-Exchange-RoutingPolicyChecked: nQlKV5rzJzqcpuej5WBqGZIUKagTPeqz/FX9SJtgymR5b423g2B/BcLLOq3ntSDd9KunVraogq/Zd7suWRiD0vTgNbqdzBS076FGG0aEWzcqLthZQlCnVqNSj8YURQkcloCFTBIX8qJJpNwGER/1YLcYPGBXFR4DrUmK+WjsxtHhe1xSsT/7Xhpg9JHIo+mdPWEZhOmoHanPt00Vek2QVaGtcZ8cSdA0hiKcfJQ/1liUsWnnKyla4rGbZC7FpTJjk9D/1SSbsLMvD+k6P4L790GWATFZqlAWXc0aDrjYFVEyRWB4zso+QzVp5+gUGZMQ2YKrqCOpK7VqWI/Y+cgAnQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: eb165f10-2898-4d77-723d-08df514b2cdd
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:39:02.9875
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gTx2rNqYnFxC/NbY2B2d9xeOVjE64CU41AgZbJB+Tj/A7WcP9zepQnh5vzeEeFcZqAYDkZIgkc7zf3xMEfjrmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4655
X-OriginatorOrg: intel.com

On 03/12/2026 16:03, Adrian Hunter wrote:
> On 01/12/2026 12:54, Yixun Lan wrote:
>> From: Long Wan <long.wan@linux.spacemit.com>
>>
>> The default sdhci_set_power() skips the SD bus voltage select field
>> entirely when a vmmc regulator is present, leaving SD Bus Power in off
>> state of the power control register. To fix this, configure the bus
>> voltage explicitly.
>>
>> Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
>> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
>> Signed-off-by: Yixun Lan <dlan@kernel.org>
> 
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>

Although it would be worth explaining in the commit message
how the issue manifests i.e. what happens without this fix?

> 
>> ---
>>  drivers/mmc/host/sdhci-of-k1.c | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
>> index f86f3636f5a9..5fb4692b58cd 100644
>> --- a/drivers/mmc/host/sdhci-of-k1.c
>> +++ b/drivers/mmc/host/sdhci-of-k1.c
>> @@ -497,6 +497,7 @@ static const struct sdhci_ops spacemit_sdhci_ops = {
>>  	.reset			= spacemit_sdhci_reset,
>>  	.set_bus_width		= sdhci_set_bus_width,
>>  	.set_clock		= spacemit_sdhci_set_clock,
>> +	.set_power		= sdhci_set_power_and_bus_voltage,
>>  	.set_uhs_signaling	= spacemit_sdhci_set_uhs_signaling,
>>  	.platform_execute_tuning = spacemit_sdhci_execute_tuning,
>>  };
>>
> 

