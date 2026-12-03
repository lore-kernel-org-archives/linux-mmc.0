Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796282923;
	b=Ay43LrNu5vcNDhB8+0voQ93SAPe94cQqlNQ1vc5KxP/oSnOIr1+9EolzJVjjK+dj4KtV
	 CBtFKwG8pueDQdNz/nG6PwmxWw8BhysHOz/EBpwISlsig2DhiGdAoF7y7UwprRRHIr7nw
	 43noUUzCkm6/XERIk/V9S+xJYXcJa1v182QP9xTmZ29qmfiI4hDVVSqqHeg1X0nqfN9qv
	 h1zm3HPIJoAGZ/SdyJPDQG1/XIet2Kb3GdTmE2R8wezzYG0vEQTbz7MfCYpZ8JLijd5eS
	 UKGNrDDXo8DYYMyJwnNtobefxdQG/KpnwqcB4gAsrhCaUSZ+oKHN5ddNIb1rQnPE9WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282923;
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
	bh=T88rLelfz/E8gqvopY8lwNdEnQJdL3Wf2XC5oZfSdzA=;
	b=oQsA25X03JiDJfEoyxrjHdUdFyzZXVyUCiSzXwIEOxp015nRjV7doJP3uAe5kN6eRFIg
	 SqZtgNt66OhD2Voj86VQbt/JdTbmJknCAsgZcdnXF32GpVcn8xycSKIRvqnYX76b8qRHo
	 i2spOkeAzZL1Fn2kh0U18dpOYOQbECFF+szA27ol/wM8c176o1KdlxTRAT8SPQBfIFUs4
	 ZKpEfQD1K8nK+h+veW3164cUYBKw7ytutFux84OgZr9qEd40RMCKOKAUMnH7AoqXuYw9k
	 wz1dmUBTLpChc7NGooSZpogodYyZm4JF6T11pMBJhDewSiF5dr4V/kcrEowGSmKeJSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YME6cl61;
	arc=fail smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D45606A333;
	Thu,  3 Dec 2026 07:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D45606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YME6cl61
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796282923; x=1827818923;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=T88rLelfz/E8gqvopY8lwNdEnQJdL3Wf2XC5oZfSdzA=;
  b=YME6cl61Be6+bEljFoPFnWYQToRiL5sxdL/O1i+OvPJ1fdszlEW9cMws
   DUaKvUIjRxq4QuYQUXdAUiuLa3yYjErqkFLA+ME1kFnTVvHdanXtm+BZ0
   IPvFaCSUVmRd8IpvA+4CHbygl+JbmhXTfo87UmDRUYDxTXcPMJxQibFBC
   vU2yZQrO8Jn/4x2zjiEPNwsnY1ee5sQPCQaJtNPa21HPHk+DSN81+sUBC
   MRhLV2G7U7jIayp6zg49W99cOmVXHMuHTXKDEkhqEYPFEQAyBwBG1ixIe
   NGsyCk7JNhlSgTnYubd0vVBP/cWZFIYUG8iZTPjZJyYL1xxzulFgS5fWa
   A==;
X-CSE-ConnectionGUID: d0E042U7QtaLAY+WPNX3sg==
X-CSE-MsgGUID: XYtIjzKsRSmkJauxVfl4ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5198093"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5198093"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:28:37 -0800
X-CSE-ConnectionGUID: I+101Ra+RJegWm7U8NZjjg==
X-CSE-MsgGUID: ZyBCpHCURsC/SO4XeuNcgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13543594"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:28:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:28:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:28:35 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.64) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:28:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BChCT5bzW2eVfQ2kA2AIKYngDxju5X9SeE0pDTghUk1mFBGE0vE9MfmN6L58A8Zt6gPvotWK75Tc20P0sdFuhXQ9JoVXnAPPp3gzcc507RIdkliycEBwfb3lnYGG/InMaqOTJuNm8zkXGysOA6+MJ1wGLcKrMwqmzCZVsO5sGnaLUlLDz02gKrYA58of6dp+AO1g9TtMpB4AEmxMLlC1MKtvXb6XAHp+01NFWEfXc/zbMxcSosw6+oNaomjCVjuCLpFK0Sk67aFPrSx5CYJxuFRXIbFz/mraGUlDg8aYqYNbM0p0D/RXKztp1Pke0kMfrjm4lSl4MXAGZAhTjKyQRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T88rLelfz/E8gqvopY8lwNdEnQJdL3Wf2XC5oZfSdzA=;
 b=qBFCzubXjcG7zzkEDse0zJtssvZX01cVK7LFO9dMvF/YeInTzE6r//QRLddf48nfiBTdE7H7C9EuRkWqK5BArVoiWXF3AOHWzf9gHfq0p8DUTogvhAXFYx6L16OgOgZfJP3W524tybeBRHgS6nyrH/JVVK3xTL3WruEOUL6RFfcIAWx8lEpS4oM+lq/cKfxutb50Pzt5gP11QGhE4reYwT4i3Bd1FnVu7COaq+Oa6st0z+PQITC8OY2RpkuqcljKxuBH6YyXdS8NJByZxffbI4fW2X4qx88PtXxor0e2A3Y0AlctXxuIRzgzuDIiNJHMtXTsvt9l7zRi5075q/8sOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DS0PR11MB7768.namprd11.prod.outlook.com (2603:10b6:8:138::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:28:32 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 07:28:32 +0000
Message-ID: <bb370ff2-c433-4161-81c9-cbf4f11679e7@intel.com>
Date: Thu, 3 Dec 2026 09:28:26 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-s3c: handle interface clock enable failures
To: Jiawen Liu <1298662399@qq.com>, Ben Dooks <ben-linux@fluff.org>, "Jaehoon
 Chung" <jh80.chung@samsung.com>, Ulf Hansson <ulfh@kernel.org>
CC: <linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0201.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::12) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DS0PR11MB7768:EE_
X-MS-Office365-Filtering-Correlation-Id: 805b3f27-a180-4799-52ca-08df510f088b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|260925022911599003|260925021911599003|260925021311599003|56012099006|11063799006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: K2n3j2d4RZSM0bBZ1kasdG0Ly5zImkVaOAQtGpGoB/vnj3LhpceJ1RrP5FwSxQ6m4Z3x1l5c6W8YWd1HZdHl3QGAIVtXLK2717i81or+w3C94g0Wxc3nvAp9h5H1XQJfvr/Imgssp+HVfdLr2QgUSIzJWlR62EG/LdbOTD2pesM0ttJnL5nVcpydywhihw4a489o1nAA6jWmXtaieiXxQRhEyxp25ZalLgzcUi7PENUclulG95PlgOU9TuCRzC919frftx/UzCtWDJp3tkMfiyBHvyI9XWDpYy4NfDkXj4oQoj3u+M0HAGAB9EJlFIuxBAl82PHa4134ZTD5Nse90Z/Ro1iXiHQ8w9/XPJ9wpTVkCtSbXg4Prz01bOwh4EJ5AdWjphqzCWvYzA5HN1Nd+XMe5Qghp5rmJBCc4W+X2UTYWkbhEiHNKAekQ+hxa6QSvODty3P9BRqO8v75WkHOQwBgNqEKUGNyKQugy5v+dRioAaT65LKLBdmxDEcJP4iM7+t/vQB2S8eLl9V/0V+0/FXyH8QMj6Tox5kZ7Ye46wjCpB0ln7DMU5QNbyciLAL8Omcx0mMxeqy7DK7v/6jdCxr1baLa7als0dT3XnsBKcqcsFquYuIwDvLGVTqM6THcDW+tgZd9A9pEUD/L9ktR2pTxIx5b7P8HQ0aAHxwPmes=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MWViaGEzWmtJY3p5RTRyQnpNTm9ZcHJack04dnFjVlNCbklSM3lkeXA0QURm?=
 =?utf-8?B?UDh2dVlxOWthVGhTMHRkdWh6KzkyM3JVMSs0T2dlTTJudDRRTkFXSlhtSmhQ?=
 =?utf-8?B?MjJtRWsvdU5zTm94V0NGL3J5ZzJjZEVlaFhTbk1iWEhuU1B1aDJzd2Faa05p?=
 =?utf-8?B?UjY4Vm5kTHRacDdYOG4zeWhhT1RzRXVMYmgrSnFLK2QxbTRZaVIrdTdKRXZ4?=
 =?utf-8?B?Q1p5QVVSdk9FdG1Xc1JTNGhUSE1vNzBoZ0ZGc0lkYkFUQTdLR3Bzc05CbTdw?=
 =?utf-8?B?OTVxZEE0Ykh3Q1g4RHA2RlozTkxyU2c5eldGUW5lWDJqaTR4NnFrdmdpNUdv?=
 =?utf-8?B?NHV5bGVsVGw1Y1VxNFo5UXowTDdJb3o3Vk1DQ2dMY2pUSkowYytRcTJpREJM?=
 =?utf-8?B?aHlPamxjQUtvZEswdzY2TmU4OHBuWGRTOVg3RlZJSy9jRXB2TllHQmxOSDVq?=
 =?utf-8?B?ZDBvYW04Ni9KY296Z3ZmTHhaUitnUW5OVWFoQ01ERmhmTlNieWtkL25Jbjg1?=
 =?utf-8?B?NG1LYUNVRnJWdFZ0eXlqUE5yZUJJaWFQcG96b0ZaNTVaUmVEQ1k2RXhId1dN?=
 =?utf-8?B?M09yeVN4SUtzQzJZd0xENkQ2ZUJiUTBNTGQ0YVFldDFMVmRHTWxKVTFwamE5?=
 =?utf-8?B?MlNoWGwyOTJkendoV3FUVUxRWlQzd1plbHJGTE9JZDl6cG9HN1k2MFo0M1ox?=
 =?utf-8?B?REZkUzNrNWlUbG1CZzVTV1ExaGcvK0MwLysrRXExQnBJNVNDa21RVlU3b0l5?=
 =?utf-8?B?V3ZhRi9GT0VpeHVUTGVXMjdPenl2eHBjclpKbmhXQ3hkdERtU09OZmdDYm5Q?=
 =?utf-8?B?WmhWdGJQdjR3SW0zVUpzUjV6alM4b0lmOFRBTmQvd0xvQU9tMUV6aS9tSU9C?=
 =?utf-8?B?VmJaaFk3blppdmhyRlY1REpxY1RzVDgwV3RpT2ViYm5IOTh3SG91N1BvOTg2?=
 =?utf-8?B?NmpDY3ZZSDl2b2F5enB0c2I1MDVocjBuaG1PaDkrZ0gxSHprSDgxdytncmNC?=
 =?utf-8?B?U290RzF5dVhWYzNZYmdvd3ZCaklKSUlKb2JyUkMwTXZsNVRMaHdvMFhxYm93?=
 =?utf-8?B?Z2hhNW1TVmRMa3ZERGhXMzZ1YzViN1pjVnBMTXp2WFlOS2xENXBBdlBhWlhX?=
 =?utf-8?B?cysxZGI5UXA0UzR3eUZWaVV2aGtRMGd0U1d0TCt2Z0pudkRpcUpFNy9ieTlJ?=
 =?utf-8?B?YnJQQ0pHY3k1RUtaekNNM01tYWJ4U0hOaHhHSjJQRlo5SXlUeWJ2NlFHK3J4?=
 =?utf-8?B?QXgzWExtK245RTBlZFFhRmpQUUtxODlzc3VhMzh2Z0VaY1BPMnV4TUZQUjBS?=
 =?utf-8?B?bk1HbEdGYW1keTZmSUVEd2c3YU96eXVTMkFIemFHMFU1cWhpVE5IN3BCcjNx?=
 =?utf-8?B?RlpsNXcxY29rQVlwZmo2UEFxNkJsWlFDVUxXNi9aM3BIS09YdUJRNFA3cTJY?=
 =?utf-8?B?c0owbHZ2NjV5b1FuUnIrT1B0RG0ydUZiUkUwK0t4UE14Q2tGVkhpS1NEZFht?=
 =?utf-8?B?MUJVK2kydkwrVjRuZ0ZGM2p2MjFUdGhGcmlTUGxzVGI1Ni9DaytzTmVtaEdX?=
 =?utf-8?B?OGNabHlmSUR0UkZoRGdwRkFiVkFqWk12bWVlQ2hLclllQ2lnZEp0Vmh6LzRy?=
 =?utf-8?B?VEF6VGZLZ3dqVG85a09QcXpwN21aaVdNYmhyRXoraFFMUHZPUUFXcW4wdUI5?=
 =?utf-8?B?MjdFYitRbmZHalQwbmxGeXNzR0ZDKzVxVENwWFFqZlMvTDM3eEVzNVI1alJ2?=
 =?utf-8?B?am5SQ1M3NndaTWxPS1EwYVVsVzNvZlJmMnlPdVRkSXQwdC93M2dGUURwVXp2?=
 =?utf-8?B?UVBidkNnNHVlVWJnbkRmOWxnU1BFcE9jVDZ2OGtBSUdpYmlKbFpMaFpQNnA0?=
 =?utf-8?B?QVNaVUwxcnFraU03OVFXMkhERlpNazN1NllqUXdEYVJrVnZRd1V3ZUltd3Yv?=
 =?utf-8?B?QU5hTTQybEJ1bWlXV1JWbnlneDlGZ0doYzlzbnFQRDE5MG5PS09QWTVUT09j?=
 =?utf-8?B?QndWeHVGcnhxUU5TRFJPMWdWcDFhZXNYaUpjQm95SXFvTnZUMk92ZzcxTWpG?=
 =?utf-8?B?Tk96Z2k0QWhybnVibitKK205cTRIb3gvOHVnY25WUTh2M1JPKzBUU2QwMGF3?=
 =?utf-8?B?WEJuekl1T056dHlERS92N1FQdVQyNmJTdXd6TE5QS0tucmYzSkFHazVGcTlq?=
 =?utf-8?B?Vkpucm9Lc0xaTnpXWHRUcmwyRUowdk5CdmdRalVwTkM1dWZxNFREbWJHNlZt?=
 =?utf-8?B?c1MzdXlnRnN0dE05RzhSdXh2REd0VDRuM2tQenJSOUQrU0ZlWm1XOGZVYkgx?=
 =?utf-8?B?dGZFS3VNWFVGYTdTS2cxNytXYmc1RXo4OEVkNnAxZS9jaFNkODFSQ3hrWkpy?=
 =?utf-8?Q?q8eDim20Gh+nPuAs=3D?=
X-Exchange-RoutingPolicyChecked: f+ktSEV691wsTVM+cErpdCOeE3eTthk26DOrimkk+6TqEQCnXvQaQUPpZka+Ov+J384Gw1wL1F8ecZjafD5WQBTVwLbaXeSZ6ljXhF4KloATLPmDqzolmUwb+lje2fk3frE/6CRVtjXEOSHTFb4ZsY5vWGcFQ9WDPsBh7Vk5i9kt9kdEAZqGx4VEumrjwzLQcbTb5jdQ2Qtf/Y53b+yifB0Fqm1Znt7+ZTB3c7eqyk4y+nnUKNwj9jEl2JY5fSqsL7aJFAEevHCQBFpsvzoUXKXOMSZQ5RZxJ+aQUjjPHzddLWWVGPqRNxJc3l74Pnpn+wivFUPVK7sveolT9z9H3w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 805b3f27-a180-4799-52ca-08df510f088b
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:28:32.1924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JTCDxuEq7K+LQHJoVZzgnTCWAmrNZkZCyetjLUXFIGQMEns/xEUbWj1hIPr4/y8kN+RDOX5GRiL1sU2Vb5gWUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7768
X-OriginatorOrg: intel.com

On 29/11/2026 14:58, Jiawen Liu wrote:
> sdhci_s3c_probe() ignores the result of enabling the hsmmc interface
> clock. The clock helper unwinds partial preparation on failure, but probe
> continues into controller setup without a successful enable. A later
> probe error also reaches cleanup that assumes the clock was enabled.
> 
> Propagate the original error immediately and leave the successful-enable
> cleanup labels for paths that actually acquired the reference.
> 
> Fixes: 0f310a057feb ("mmc: sdhci-s3c: use clk_prepare_enable and clk_disable_unprepare")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-s3c.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-s3c.c b/drivers/mmc/host/sdhci-s3c.c
> index ca6120adb21ed..e847ed93a42e9 100644
> --- a/drivers/mmc/host/sdhci-s3c.c
> +++ b/drivers/mmc/host/sdhci-s3c.c
> @@ -534,7 +534,9 @@ static int sdhci_s3c_probe(struct platform_device *pdev)
>  	}
>  
>  	/* enable the local io clock and keep it running for the moment. */
> -	clk_prepare_enable(sc->clk_io);
> +	ret = clk_prepare_enable(sc->clk_io);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to enable io clock\n");
>  
>  	for (clks = 0, ptr = 0; ptr < MAX_BUS_CLK; ptr++) {
>  		char name[14];

