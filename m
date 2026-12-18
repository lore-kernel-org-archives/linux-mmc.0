Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598172;
	b=bgLXQEM8/WOFQsyT+/FTNEktIjsoEzTmW/UlF+ZC7NI9np2MTcFw6Z4xYCTS6M9a8vdr
	 SaOtXKnZdQQs+R1JplMMp2HKQE87VV1J2mf4z65FdrK3bwG76gXa7AHpnIEBLTFh9IlLe
	 R2UaDQgrVCO7JGzCVHCeghK+ykzybwbdi1gT0x4t4O2IVL+JRFaCacixoSS1sA86lNhgs
	 GzoiX7XFE7J0y58DSHzINnvdZUR1VMWkdVhnFLVuHAWMdfmn7MO5Rq+WBsFkEdpCU+GeN
	 AJWJZoZHIiE/nF+g+0M8cqjxR+Y4J9yt473LHYta6//dY9dLs9eCY/Kl6h0yVHejL7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598172;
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
	bh=uIWw+Q1thVYnMaKzoqB3roVLOwsHJgiYyjbNXMMubFA=;
	b=d4Bdyi+Kbm35/BpDRRxAUKULNPX75pJGIDmgZ7XkZUo6WmqduYyYAORDurw8F9O7qHbz
	 ASgqKY9K1sI2K/BtuTDdKeYRM2wZUytCFgiNVu5+WusVPUHiGVlZMl9oDltes+RM/wLE+
	 +is2sFsfjovd0HNc/BXDEKfnY9ErkFl4kF4wWa+IK14qQyXAl0nGMWPmXGpDoI5Qoi1fb
	 XrO01dTTIncz9zHpkpBJ0ozNQH9xcVdIfl0rtD30gBGw+8IemRx/M4ciMNjrcMeAmmyRV
	 fN6GjoWcPdp8B6d8qpmWhPb1Vw9d3yJLtSfeunNlTEAx3WBtjAwbkkcyofsqqQkGMGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MNlp+Z4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBE1606A68B;
	Fri, 18 Dec 2026 12:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBE1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MNlp+Z4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797598166; x=1829134166;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=uIWw+Q1thVYnMaKzoqB3roVLOwsHJgiYyjbNXMMubFA=;
  b=MNlp+Z4AsRTQG0pBKR5X97yXOSpLe8ongLJVQpgppKOaM+t9F1vvRWWP
   7ISxZsrssfyaHugvBA5d98xokYLwOcDQeGAfhEPn23LTmyNqPgXtI+j2a
   H5R87Dr6gGQi5RP/itHgtIePP4lelJQCZMdaKb5pgnUj+QuKyojkhq6k7
   0xv/cjkrfCgzBvF+2CIMWht9OTytZU2DWTrn+YhIklsKFggzv+kJ5idLb
   FXaReaAA9/lV+MjylmK460DzfFHLyrEvfbDKSAXB6PgeYN5ls/AujIZxz
   lV6lBrSMhKwwL8xoJCPbO7hzB24+a51CZ1nz7+4p69QqnEWmu/nFNYkIt
   Q==;
X-CSE-ConnectionGUID: TAHAWS0QS3KVsWjjb4ddXw==
X-CSE-MsgGUID: ftVgZhVeRwqpB3bP+Eq8eA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6661327"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6661327"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:49:25 -0800
X-CSE-ConnectionGUID: /jXo1Lg+SPGXjGTvkEVM5g==
X-CSE-MsgGUID: mr2Fic9aT4+PcxfKtlp5gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19640924"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:49:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:49:24 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:49:24 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.62)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:49:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lr69ULHs5P2ebRmUbZ9uO8C9I6WrQ6yqo+eE5TIGRJpnPaZNkurjn/7d/c+NjKNMqnoQHL0GBgMYgITWnS+lUzdmTn96hYKGls6z+JY6ZNYSRy+LDfwhv/tD6qW/Fr6lBAI3kb1wLHKYWuygA8aGd5fFUWt0PSB7x69pC5ysMtmw+dqzx3mp7wOlKxp8Tr0bgoX7LWsyLZfjKC8bzLSkA53QllBvaeeniaE8VmFnFpCgBgsB5LP5zNfrYvPUDwbdBI9ZDEVlm+xKghlVFHss2gPV0aiiRNkjDGLG3RTeTJdhcdJqZibgxFrvIQwhUK+Jn22LDLq1tIUFQW0kHsfkQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uIWw+Q1thVYnMaKzoqB3roVLOwsHJgiYyjbNXMMubFA=;
 b=FhO32MSeZj+RnSQDGgxlLAxBl8/hiIY21HS77rcCH4MwVmDEDoHtEvakwAKvPgFGvWJocdIIwciUIrbYDddaOYaSVk/j7vPjSGEGktKYbPyTlEXBv2kh1/42xtTfF9HW3IWY1tUFSt4twXohVTo4/eJoUl+X2Z5Iys+wq3v89X0kmLuN8+5nlubQf0xrryJ37V4HED2zsArUvxjCN99W79yS5QD7jK3YPS2AcjV/UKon2vBR6Fj1KzeFeuBVKnp0L3NA3hIoK8rhE4WaSG+Ddjk/38y3bvmGOfmOpvM0tEwJRik6XFnzU/1+E6P86vJ84aqFbB+ZbZBg0r9KNbFUGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by LVXPR11MB9778.namprd11.prod.outlook.com (2603:10b6:408:386::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 12:49:22 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:49:22 +0000
Message-ID: <05fa9175-a9db-4cc6-a6f1-061523b85e09@intel.com>
Date: Fri, 18 Dec 2026 14:49:17 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] mmc: cqhci: Log error IRQ details and card R1
 status on recovery
To: <palliprath@chromium.org>, Ritesh Harjani <ritesh.list@gmail.com>, "Ulf
 Hansson" <ulfh@kernel.org>
CC: <linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261207-cqe-recovery-fix-v2-0-e5fe843058aa@chromium.org>
 <20261207-cqe-recovery-fix-v2-1-e5fe843058aa@chromium.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261207-cqe-recovery-fix-v2-1-e5fe843058aa@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2P250CA0019.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::24) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|LVXPR11MB9778:EE_
X-MS-Office365-Filtering-Correlation-Id: 915fcdbd-fc9c-417e-2fe8-08df5d055680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261022075727099003|261022113327099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: h/YBgA1L8XAB9QHJSEA9VqyQMXBGgA4S/OCqEU1dFDfKHab5JrEDtxr2ksbbsiX6auXpDelih5kxGpdMwdj91tzRdzatMu01Aqpc892PMZfhy+pdoHbFTN9B6gkI2XapOEK7z9cOw52d8ZHG2v95QPSO+TDljVZXcLqAuoKFiB0v9R1zXJ+IXfpupxf0tTzNqJh2H7ARJxCQCPfcmxzVwNuYeuyadVmDv967EBISYDNBkRamz3/qI94YZgKMkJgO8+8HTJhI8yGD9T3vUKtBld/fHTl08H0/UHu0jNWKsy6QMQ+HvPOFu1W4IPUwLtIrz+Qor7Bch8KFM1yIJfqCu2xEbmATqMcE5USwqRk5ZhCeyTmD7lnGrYxTJNRkedcqhDH84AYzFVtK21uyp6Dc0r++A3U0SerCRUViRs8svZRPaq2FczncbXXuyYLAlOIwlzkZ0ndboIwpQczEPJ0mL/OhYJXw+Xmoc266SKhSBbSoSzR7hoTX4zhn8wG69uKp2gMJHHtJ0nHdvu8rzDmrKnKh680yNWk0bpvPeyOX3cMHkuoPKp5Rw2j3ithCbWY4yuYenqS+Sx160QFQtUdPaBnUniHbf7fHa2AIuxPge8cQAnVsM75Qm1S6nwkpEyU2OsJSEBOnMniaqWZ3AleW1M1mvc9ADvuMtD2IgRfKjiM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261022075727099003)(261022113327099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c0VzRlR1c0QzZUZia2lnVnozdnh4RjNVNkNNeXg4ZGZ2OVAvUERvMTk1T0Nw?=
 =?utf-8?B?cVZURFlXT1lNWUlSTytYTjNjU01wdnhDcUkzSTZlMEpEMGhlaE1JL3B2eHZT?=
 =?utf-8?B?UkFQbklQZHI5V1Y3eXBGRnBoRkd0OTZ3TGppVlgySWJkK0RGZFFpV2RLWUxr?=
 =?utf-8?B?QUtWZ0dDZ0VzOHdWSFh0Z0pFQTRzZTJSUlRCMzN0NEJqTGhPVkh2eTNtNk9E?=
 =?utf-8?B?RzEwTHQrTlU1VHZ3RFdkOXF0OHQzV3dFK3RiWUJvb1FLSjZUUGhjRytHN0Y3?=
 =?utf-8?B?bUNmd0VlY3NrV3dHaEIvZzVOcGJxMWRpUy80S2JXRVJDY3NSb0kzY2RvMHR0?=
 =?utf-8?B?c2F4Y0RSRVk1aDZmbGRvK0E0VDdJa2hRTmhpZ29taUJUMEE0NFpKK29oS2lo?=
 =?utf-8?B?RzlBbEVrU3d0MjlDN1JBcnZyVEYxQTZ4YlltNUhXQXdPYTkzSTlVSFFIeGo1?=
 =?utf-8?B?c2tWVEdRUzB6aEJvOWpDK0pwc1pZbnMxL1JjMVFuYlNjSDJWZ3VHdU0wZEhV?=
 =?utf-8?B?T0dyVmY0SUJIZy9wTDZIMDN2MCtwbGU1TzhaYi8yQkkrVGNjUTdkTnRTU0p2?=
 =?utf-8?B?dVdleG11RnVpcFJGNDJ1aW41ckJXeTdTQXNoYUV5RURjV3Vkb0ZHT0x5L1VT?=
 =?utf-8?B?ZWtzTUpBeStoSlR1aTd2TzN2K0NVdjFmWGw4dEx4djdMc3lCMm5QNGJ3UEZI?=
 =?utf-8?B?YlFpNTRFUlgrMU9mQUozVFRwc2tPRFhUWG4xZU1yN3EwK0kzRFRjYUgzbHpV?=
 =?utf-8?B?ZElMNERaK2F3My9oNWM5N05uK3k3eTYwbm91dW1OSFovcUl5a3B2VWdNcjVM?=
 =?utf-8?B?R3dKcmlpUWNDK01wWEVPOEl5TVpzTWFmbDhwaVhLTmV4RXpmeTdFZWQ3bWhP?=
 =?utf-8?B?WXA3ZTVGbm1FbHJNaHVMaHo0VS9RSTZ2K1V6Szh5bzlWbXI3RVU3VW56NWEz?=
 =?utf-8?B?aXd6RldUcG5tOW4xUWZ6T1BPTGo4ZWlnaXdNSEpPMy9TajY1VFRUcnJ2MDJ4?=
 =?utf-8?B?TUt5UVRhaWlSOUJUTkRGRzJnbmlocUpWSGt3Wk5taXJETjdBMHVjOVppRERK?=
 =?utf-8?B?KzFlQW5WNGM2RGpmYmU4WkFWS2pYSlZrWllxKzFxMG5CODhTZkhLRjVPZ2tl?=
 =?utf-8?B?Wlp5eFRpUGlwZ0RLalg3c0hWcDhBckgrTFR5UzBuOGd1RHg3S3JsbGhSMkpV?=
 =?utf-8?B?MEZZMFhVVmVrYmd1ZEV4R2QwVk53VTRFNkQ1a2hvaG5BYjA0M21aOEFMNmg2?=
 =?utf-8?B?UTRBY2FGOGVoWmFWTkRsZzlIV0pBSzRQSnQxQjM3MllXMi9iYWxpeFV6VFNs?=
 =?utf-8?B?cXduR2N2RTJ6Qzg5MTF5VXVvbVpGd0hkaFB2V252TGJwdFNFcm9MYWhreHR2?=
 =?utf-8?B?ZWhrUUZSNVhkaUkzSmJoMk8rL0E1T0lQWVJyRkovbFMwWXlrbGpkUTlzMG5I?=
 =?utf-8?B?VUlqSkVjWHhIbFZhSTVrRVh4bzRSL3A5U1d2RkMwZ1kramVGQmJnU3RIWXk0?=
 =?utf-8?B?QXZSUVl3Z2xaL0VOSUF5TUFoKys1dGZiUGloS3NBSFNUQWgyMU1malRMc1V4?=
 =?utf-8?B?ZUJNOGN0cUZQNWtFMVlXZVRjNHFsM0kvVTB3QTdVcHZrdmdUVm41K3NaQ1pi?=
 =?utf-8?B?QlphNlM3ZjAyUFVlbVk1RlZub1FZc0V1c3B0Q0FINE9NeUV6TjNkbjNwUnVu?=
 =?utf-8?B?bEh3N1FqZnpNaUNDYkZPK1d2c1pTNnJQV0xBMzdXQjZZUG9uNm5pSThrZjVU?=
 =?utf-8?B?MEYxVFhnWnZTT2RNT1BEM2pNVHd0RFFjWDJZUjZRRUZzVk9ORnFhRk1ubTIv?=
 =?utf-8?B?Y3NNYzQrVEpqeHgzMm9iZ212QnJ0RXErWTRTV0drVzZZakQxSk5zcEtEY2dY?=
 =?utf-8?B?WGkrUmdUby9QK09CSTdiS3pITk9DVTZRY3pmdmFTVmtnZzdiNE43eXRIeTFv?=
 =?utf-8?B?cFdJWFdzOEVMVXdiSk4yV3FZSno3WGlISk1ObWt6blRlWktkUGZNOFNoelRq?=
 =?utf-8?B?UE05RDZWcUh2U04xMGJoaDhrV3lrNGh2bm4rRk5uVlROYzhtcVZHQjE1aVZm?=
 =?utf-8?B?RHU2QlQrRElXMUJRanhkUVFEbUw1QU4zUlZrUGxlMHY1TWZMOU9hUUlGdnhT?=
 =?utf-8?B?Tmt6N0QyMk9JK29aaHdLK0ZISE5Peld2MmtOa2pMSTVvZDE2Y0NHK2JCcGZL?=
 =?utf-8?B?RjVYU1dDVjdSNlgrVU0rSjVlRk5RQzMvSlZVSjBBV05SeVorL01IV1N3V015?=
 =?utf-8?B?UlhuNjZvczRxZmhpWTZLcGhpK1ZsVGtjMHZBblZDdXJtM3FyVVVKell6SjIr?=
 =?utf-8?B?L1o3eWhWWm5tRzdWKzdYNW9tK1M1eExQNHFuL3ZMbVl2TXg4Qm11bXcyMDFD?=
 =?utf-8?Q?s53HdAwmt0AC/MZI=3D?=
X-Exchange-RoutingPolicyChecked: fF34SKnNHs0y14HsSnnIXws9pFfiTNVDeRtPJ4DKr8EcTgrOHVjGW44LgogxRa0xFXklZJtHR9b92d4i3b/0l1sKVBGZ4QYLF3Nc7dt/AHbVcsElVDKCvA0a3j/+nSV1eU9bgP/i8+MJwMPrKYJt4siOn27CkfXva+Gqc9K4LcIxMbjVDizuKARC0NmRsALtQ8kV55dP8p+1XbaM1X4/yCg3MSyK3l450XS3TiwAZsJx+haWjF0B7XPLyPUmcoZJKTAUmizU2K6x0bgSGQ+Y3d4V0Sap52XL9iLBHIc3K1OOntHWqLL2Z0tZIwXZTceHVhRqVxap4ziMS2N7gvNfpA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 915fcdbd-fc9c-417e-2fe8-08df5d055680
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:49:22.2652
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BrGvMMi7qtBn3oqLWgdlip6zQmWkW0e9cmgGZ2uFFVjm0Hn3PRhLmZLMLS0r0E8EtqgsZctH340X88dr0vqd9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9778
X-OriginatorOrg: intel.com

On 07/12/2026 11:55, Athira Palliprath via B4 Relay wrote:
> From: Athira Palliprath <palliprath@chromium.org>
> 
> Currently cqhci_error_irq() only logs the error IRQ status, cmd_error,
> data_error, and TERRI at pr_debug() level and never reads CQHCI_CRI or
> CQHCI_CRA (the eMMC R1 card response status on Response Error Detected).
> As a result, production kernel logs on CQE-enabled devices only record
> "running CQE recovery" without indicating whether recovery was triggered
> by an uncorrectable NAND ECC error (R1_CARD_ECC_FAILED), a bus CRC error
> (-EILSEQ), or a host timeout (-ETIMEDOUT).
> 
> While cqhci_irq() already increments debugfs err_stats counters,
> in-memory debugfs counters do not survive a rootfs panic/reboot (such as
> a dm-verity panic where only pstore/console-ramoops kernel logs are
> preserved), and debugfs is typically not enabled or collected on
> production systems.
> 
> Replace the pr_debug() with a pr_err_ratelimited() emitted once per
> recovery trigger (after the recovery_halt guard and idle check so normal
> I/O and in-progress recoveries emit zero extra messages), including
> CQHCI_CRI and CQHCI_CRA.
> 
> Signed-off-by: Athira Palliprath <palliprath@chromium.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/cqhci-core.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
> index a466cd88b..a5baee900 100644
> --- a/drivers/mmc/host/cqhci-core.c
> +++ b/drivers/mmc/host/cqhci-core.c
> @@ -710,9 +710,6 @@ static void cqhci_error_irq(struct mmc_host *mmc, u32 status, int cmd_error,
>  
>  	terri = cqhci_readl(cq_host, CQHCI_TERRI);
>  
> -	pr_debug("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x\n",
> -		 mmc_hostname(mmc), status, cmd_error, data_error, terri);
> -
>  	/* Forget about errors when recovery has already been triggered */
>  	if (cq_host->recovery_halt)
>  		goto out_unlock;
> @@ -724,6 +721,11 @@ static void cqhci_error_irq(struct mmc_host *mmc, u32 status, int cmd_error,
>  		goto out_unlock;
>  	}
>  
> +	pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
> +			   mmc_hostname(mmc), status, cmd_error, data_error,
> +			   terri, cqhci_readl(cq_host, CQHCI_CRI),
> +			   cqhci_readl(cq_host, CQHCI_CRA));
> +
>  	if (CQHCI_TERRI_C_VALID(terri)) {
>  		tag = CQHCI_TERRI_C_TASK(terri);
>  		slot = &cq_host->slot[tag];
> 

