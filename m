Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795969797;
	b=d6bS4wqzQoy1RnurXnvfBWRH2/A5bx4kUKjYX4HCFTalMr+WoA0o3vvCO480RytwB/+m
	 DGXT8koPJFCPnDrR4iYPJjg67/vz1TReGWbpJMmlx5H5whHZzTVywp/I0iAlKB+UAhxb0
	 JlqRjce/VL06Uzcik2ruz0MeQxRP3bVR3fxXwkVmK9kC1JE5ki9L6I4CRuRIXRSojCwpU
	 1fHhv7bjlJFRptxcQhvi6Q+QJRp5cJk9ztZkd0ukPvVRlHeiXmQP/PoEQKTRkK2ignVHB
	 L72ELsZRkL9ezyE5Ik8XxGxSbUIZ1nFI1LLARd+FG242zqbcGkyRWTkY7C4WPsV+UcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969797;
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
	bh=VAT0m4sPIRURPE9tPXyDTBMINbssH/ni7zjz+GFfEiw=;
	b=x3OuGX42+iWxF17Beq5Fq3ek44HVpofyWzhJFWX/lSajr8nKpWW649IrSs9eP1C1+rYM
	 V73A8xo4Y6OdPYkFp6FSoxSWq6JxIuy0bYeN3C3oRCpF9EaUl3I4JngsmV1n+lHRIFXbc
	 yrMdlzYqlTsAbGYp34e7Q1GNQc1kOqsqMCgQw2kuydakc+DFShREyKiMMEAraH3Z8jVGI
	 flIKXWCk3BU9oZZEgmleaNUmUa6UEW0n4D+XoI8cWiZU1U0aVjfgvH5Y7Xjh9fX782x+9
	 UfsYAm0DH/6n6OH+QwkCsgs0fqIzzXrRZGpq0hUdjDntF0SnHR0DfL2gXTdgq5s2ksA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OwKhNwW8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079A5606A323;
	Sun, 29 Nov 2026 16:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079A5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OwKhNwW8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795969797; x=1827505797;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5NgSRlydILPHZ1WYDqi33UP1vkQOncXb7z8fAxG3Tx8=;
  b=OwKhNwW8+fIT54TAwtPvoOkCXkbm2CMEGHSmr+eBiRQ8I3SvNNsOLaX6
   gx5rWqCuKItQRkRPh2sfQWMo+gd4DexcvQ4+p2wn5C5EC+/U8K31dgdZf
   Xmfajbs/vr8dw1or/kb/P/DVOW6t2kVb+wBp9g7QHek6PrUhmeGQ3+jur
   N9rZHiQhWkqvdp94vgCFGfuOuxvnCmKoGk4lJgT/pFqSOyK3PVtt3wsrj
   5KYrTjqL9aXx04V68JlTLG2XS6tJVpXfWDPMJ5lidxVWdnMycl5+hpNP6
   ppYQVkDQEkEiB3p4VDqD3fq1ebIL+aT3XDOP2xx8Xw1nvP4TBvtvUDwAf
   A==;
X-CSE-ConnectionGUID: izCI/RjIQCCdRjxEitNV+w==
X-CSE-MsgGUID: /vDcnbjVS9S4qQz19+MKJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4649338"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4649338"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:29:56 -0800
X-CSE-ConnectionGUID: Xgg/nXCpRPmPr0L0GI26cA==
X-CSE-MsgGUID: 6hysj6FMSf27+/MxwtiW8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="14765103"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:29:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 08:29:54 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 08:29:54 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.40) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 08:29:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SHtjFRm14qJu3p8ItRKIOeBQ4FxIcBMYMiLRzuqKna6v7PBbev54BdqDxvHwbaN6EG0lDeKe6dbXwf9jEugs0X+vpf58cLPB/IMGjEhPFPdWMXRPQ5avIs+71KB0Y3qd1dNuuW34Pf7fDQHw3eJ/Yn7zDx6nFHwXRvUZ6A+K6PFmXmdLyg7UIZNHB3Hq8vizHLws0af0mRj1VdMQZQ7L2hqo2ZUqG2oAmS2d0qKfMXEaIaXJq73kMJOu5UdyLowCMKIU53/ANU1jNcYdmpDgrhDwVnrkwrW+2AAyvmiry4epr5Mjn9vwDgBv1NuXrg43EtT/B6boJ5ztffFCI0lhyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAT0m4sPIRURPE9tPXyDTBMINbssH/ni7zjz+GFfEiw=;
 b=eG+wjwsKqQaeSQjYkhxTWmWjZFh/hIT43oQG+trtWJC7GRUIpDps5tOioh6liY46tc/KxtM6r62d16XC8h+Wd6UHjEAsydjGRHNe5kPUQQZgJ95UPXW3g89lHX3siuCUwyYcIDVmaJtW7A0x4GnplM9zbr0n1pKn2qnlIr5iU1IGnG4/Q7KatAl558tNJcAVuZN0OxK/hdJmXbqdr/kjk7gtVub1lKtEFf/8hmXHeJzBmZwsVL1uYZ/xaCI7TTtQWQ4YJ1kZcNRFCxG2zHDbJGOt0w6OhgGnM12AY9W9fmx3wNlG6TqFzpjrmmIjXqzu8ukFPXebK6Q2LJ9N738YyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA4PR11MB336487.namprd11.prod.outlook.com (2603:10b6:207:10c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 16:29:46 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:29:46 +0000
Message-ID: <21079bde-2195-4762-8b30-f2fcfd4e1f6d@intel.com>
Date: Sun, 29 Nov 2026 18:29:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13
 laptop/tablet
To: Seth Coulter <seth.coulter5@gmail.com>, Bjorn Helgaas
	<bhelgaas@google.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Ben Chuang <ben.chuang@genesyslogic.com.tw>
CC: Ulf Hansson <ulf.hansson@linaro.org>, <linux-pci@vger.kernel.org>,
	<linux-mmc@vger.kernel.org>
References: <CA+4QHAyUNUiye3G1AZgCjM31_uiXKFQYCOXTKwwY=FH=+MW_xA@mail.gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <CA+4QHAyUNUiye3G1AZgCjM31_uiXKFQYCOXTKwwY=FH=+MW_xA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0010.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::12) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f5c571fd-6fd5-4327-7a9c-08df4e35facc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: EodgQ6McIH0geKXVTm6aAKUGdFcdyA7Y/F3uwZ2CYvbGJ1ntgpWVWinnQ7+zd5ENIFZWM73CsDQlymFhpxWnMT9vvTagg2eftucKUSS8Tx1ZB2fwR1H7ve7nLKa2LrQ2kbP+UvBmMKUYOxLZ8zdBAcIN6PXiLKnbk7ZrN+GsB5GbJBO6fCiz6LGV+3wFSPdbd6ucusmO95tABO1mW4cxMd3EwWDauEnBhU2yiV2NbOenu+RCNIPhNWA5nF0R5cnGr/1NEzbnFKINgTaZnamZk4CUFpuC2ATaUPW9xVa8oavhfj9Z8hk3Hu2N6FQxsqTqeKqF88wMcG5zCJH2ZIRPRnzY0OrwzPPfcZfUGzAiFn3XYJsK9IQsoaRsOhgXMC8TgxfOkGS8yDO8VmQXCViwNahOzZFMjFQpM4w/5YtqVh1Hht/hgJ+8qhJLhx3hHEG6Ya5mZBDrXRZlNl572S+D3bSsUvEIcH+Kytyl069DIU8DeuanoEGH0DywNgNQqSQ8hSQr6sW4q4U2MB0QlZmh9Jt3oxFU4HnaL+tWFkCKPM9j4oDaqdZcgOnzzeZGWOds7kiOAEcx133JOxbDtj7PjrrBrNQ1QV3fA9soTDn46jj8OiTFwVom1q+6CxMX0o5Y
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d29aOWFJcmx6WmhRb2I5M0Fpb285cTUrcThLajNvVWlWN3ZyYXMwMVF5ZEI1?=
 =?utf-8?B?YXpwSU5jaGxpcjJYVnFlUUp3NXNRVEdGTVgrN1RKRFVQWEcwc3BkNDJUdjJw?=
 =?utf-8?B?aGpsWUd2Zk1Bd21CZUZ4R2piUXpTYmtUUm52OEVyaCtzS25WSk1uYnozQm9h?=
 =?utf-8?B?V0tjbkhyWnF5RnBaUWZBMDFMd1hibitLMWl5SFR4b2FIUXRQSWpDVTJHdks2?=
 =?utf-8?B?TVRQMkFFNDJaVWdmVWhkOExkdVREcmlEZHFVM3pWdWRHU3Y0eUY5R3FIWmdo?=
 =?utf-8?B?MWl3NWpoMHFxOVg0am9iVUM4SGQ2Q3ZzMC9jSFJ1bzNhcG42cWhMWnJEMkVB?=
 =?utf-8?B?UWtNUlIzaHlSSTRpaDNKS0wreEZyZnA2ZHQwdC9CdTZGNmwzS1ZRb3BSRGJS?=
 =?utf-8?B?SU1jcTkxcDBDS0VOL2Nid2pHdXllTm1JaWc2UG9hM0NGaHYzZnBVdnFKZURI?=
 =?utf-8?B?QlphYTFQcFE2VkNwdXc1eFEweXVOK1g2WXRNbHJzREpKUzRMWE9MN1FDTkFQ?=
 =?utf-8?B?WDBiUjkrR0JBeTZjNzhMUVVIN3ZwSlFhRkRyWmY1RTVuRmZuTm5Od2s1MlVV?=
 =?utf-8?B?SWI1VzhPR0tpYjhyS1FNdnNOZE9XS1ZQNHNCc0R3UHNGcEhJWEI1Vy96Vlpk?=
 =?utf-8?B?WnNBelBiUmFRa0VEaUh3Y2Y1MmZaQ2UxbTRlQXpOQ0pvNUJ1K2tqZ1VldnIw?=
 =?utf-8?B?S3djZkpkTEN3ZzJDVUtTeFgwLzE4YzBEV2crdE1YKzN2c1EwQTJWVEg0Y0s1?=
 =?utf-8?B?N2NnY3dHQ1B0WVpLbTRXUUYvZWJZdnE0Qm5QTktKOXR2RC9hNU1uNzAwbmRi?=
 =?utf-8?B?NUt3UEVRWUZzMytzVXd1b0dDRDBhblhpYVlCRHFsbll6dVBuSWY5Yk9LZlBs?=
 =?utf-8?B?aktyd3ZDQ3pPdG45WVdFUUJBYWsybW1YakltK05Ya1Y5WEFVOFNrNkFqMWk5?=
 =?utf-8?B?Y0ZZVmczeHFWUWZSdFU1R1NQQjdrOWI2RFQvbjJMaGlJVnVkZ1ptL0ZqMjNQ?=
 =?utf-8?B?TW9HQlZDVStCbUppK1A4U0syenNPVTFuWFlsSFNLYndCakxyalF1Sml6ZDlj?=
 =?utf-8?B?MWJYeXFQcUJqRDBGSHQyTVQ2YTZLNTYxbmNNWXZ0OUI5aENEOERoNkUxMkg5?=
 =?utf-8?B?ZjN1SCs5ajZyKzVGSnk1TXdmcGNpS0JRL2FjUHRpVUR0WGo1UGJYQ1NSSlhF?=
 =?utf-8?B?Mk1iYVVOcUcrY1ZnS2VYSVpNVURiakhmWjRtNHZVTWRmUkJjck5KbkNYdGpV?=
 =?utf-8?B?OU5NNm5GK2FHTzUxMk9iRWVhcmV4ait6RnBjeS9qZkZ2c0FzNlU4THVReGpu?=
 =?utf-8?B?VGZzb2F6ZEUzbmNHYjJLTG5zYmNOZjBmYUhUNGFjemR3K3NPWnN3Q1ZaL0xy?=
 =?utf-8?B?UlJHTFV1THN0OHJsUVppUHk4d2VEWFBsV0JZOFMyUGJ2UkkxZm5BNVREU2Jt?=
 =?utf-8?B?QnZvOTA1aWgzbUppdHdweUNiVTc5N3FSTWJkb0l1ZDNYYnVuY2gvY1pjZC9l?=
 =?utf-8?B?YnJQNDRkSlgvcVlDZitWOHVTeFIwRDdmUDlFcC8yVzVMbDlLNE5PaFFmZndw?=
 =?utf-8?B?eEZrMWlWK2dWN3dPa3hoZjBmZXRNNjJhL3I0TFVibTdkZlZnenhpMFpsR0Rp?=
 =?utf-8?B?WDl0SDZDTXcrV1VOd0JSU1RuMkpZbkx3L1RiMFUzTENpbHFZNUNtaXk4WjBE?=
 =?utf-8?B?UzFYMHhXbzUxTmtuMTFXQ1BDVFRSVFN4dTYvcmRPTW40Y25Kc0s1d3Q3QWQ3?=
 =?utf-8?B?VjBZaGJwRStPOGVxcUhPWUwxaHE4OFZFTytmRFBWaXZGdFI0WnpTaSs3dHFh?=
 =?utf-8?B?bkRrUjVvRkpuZ1ZrYXF6cDdYaWo3S2xDbENqYUtzYzlWb2QzRkhiSm9DY041?=
 =?utf-8?B?dmFCNHQ0OUVaRk5RVFB0dHpwMThWZ3BxT0d4QktOQmFuWVdvLzd2TzNtWEZm?=
 =?utf-8?B?M0RGWnpObC9lS1R2OFBKNmFXOHBvalZqNk9Cc0JoMkR1WmNOQ29VZTA0QnZV?=
 =?utf-8?B?Ym1KL3c0NGVOV2pQOGh6clBjdDlqb01QKzV4R1FvTG5rdHI1aElzSG1tY1FI?=
 =?utf-8?B?dDl0Y2IyZkZOZHJqUnZCaGoybTFoLzZkL3RQd2NuVFFhcEsyTUt2d2RsV0tV?=
 =?utf-8?B?UHFqL0hJVlB6aTBpaXAwanJiaUU3enArcHZaRzVaQmcyVUh5REJxaGh6NEJk?=
 =?utf-8?B?VXJLay9JWUhteC9PNG9JZ09aZ2VtdnFnVFdMNEZOQjdnZG9IWkd4L3hJOFdC?=
 =?utf-8?B?QzkvalJ3WTloRjFJQURKa3FwVU5QNUI3UXp3TG9EOURHc2JTektSZ1RVazhl?=
 =?utf-8?B?Q2pFK2FTYjBkZmFnUGVac1VkSjFha1JDdlRIL3ViVzNBSStORjNSZE0vUGIv?=
 =?utf-8?Q?mhIKQzN794WGZhHs=3D?=
X-Exchange-RoutingPolicyChecked: CIeg+Cw1J5QL3k4l//m4+6h4XWJ4LuSl4s83MSFnUQ1sJBdyh8mXxUUp33amP7FpE8o0hLPXTizF28wrAVj1r6DHVsg2vsKocFFToJY1o8C+dxGka7vBgHJYVKdLDJIbdOV6H1H18SFzCJ3Qjp02qqrK/nqXllQTbGmBCGAFTt+VeS8FdZfhmvdXKxb3K/WOFKGS4G14xnsVOBzGIxEZwQf9BLnQZKIs8zHdGx1HsRrn+vgSy6TMVw8V3TefT8ECFX4qbOJH2HcS5q47UNyqCPsDXjO8oLvYD5Pw6DHUSYhKhSFolQzfRsFcNo8QG8ztMh1TbU0/r24/WIgFETVWBw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f5c571fd-6fd5-4327-7a9c-08df4e35facc
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 16:29:46.0103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Qz6gpXv+MlOeOfJ4Fw6yIaIMRArNhZQtendn5ONnYJ+hHED9tKbixEsoPJU29WoBHRrZEyTsC1hMGwQUASxfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB336487
X-OriginatorOrg: intel.com

+ Ben

On 16/11/2026 23:10, Seth Coulter wrote:
> SUMMARY
> sd card reader fail to function after wake,fix blocking D3cold
> 
> Possibly same as (2024, unresolved)
> https://lore.kernel.org/r/CAKfmkPK+T0887-uQORxOzbcz-ZxBY+wKLYPRoiQiUfNhffQBEg@mail.gmail.com
> 
> HARDWARE
> Laptop=ROG Flow Z13 GZ301ZE_GZ301ZE
> BIOS=GZ301ZE.321-04/17/2025
> Chip=GL9755. ID 17a0:9755.
> 
> DISTRO
> Arch Linux
> 
> KERNEL
> Versions used=7.2.14-arch1-1, 7.3.4-arch1-1, 7.3.4-arch1-2
> 
> 
> PROBLEM
> When= waking from sleep.
> Sleep mode=s2idle
> Reader after fix=No errors after d3cold rule change + card read after
> wake 42MB/s
> Log=link retraining fails, registers read 0xffffffff
> Frequency=3/3 in controlled test 4/5 earlier
> 
> REPRODUCE
> Default settings.
> 1.Boot
> 2.systemctl suspend
> 3.Wake(enter or spacebar)
> 4."sudo journalctl -b -k -g 'retraining failed|regulator output did
> not become stable'"
> Expected=no errors. Reader still works
> Actual=link retraining fails registers read 0xffffffff. ~30 seconds of retries.
> 
> TESTS
> L1.2 off? Fixed? No. 3/3 failed.
> D3cold off? Fixed? Yes. 6/6 clean.
> Long sleep tested? Yes. 16 minutes.
> 
> WORKAROUND
> udev rule=ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x17a0",
> ATTR{device}=="0x9755", ATTR{d3cold_allowed}="0"
> 
> ALSO SEEN
> Fails at boot=sometimes
> Every boot:
>         pci 0000:31:00.0: calc_l12_pwron: Invalid T_PwrOn scale: 3
>         pci 0000:00:1c.0: mask Replay Timer Timeout Correctable Errors due to
>                         0000:31:00.0 hardware defect
> 
> ATTACHED
> gl9755-lspci.txt
> rootport-lspci.txt
> resume-fail.txt
> 
> 
> AI used to help verify problem and find repair.
> 
> Happy to test patches
> 
> Seth Coulter

