Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797862671;
	b=bAKimeyus6o2LMT7YElGirBpYzdkVPywepjLg975jbCfVD3KGNWfLUtEyUSR2rNnlflo
	 sJKQrbWPbc2Lx99jlCFMAs8xptlZ0Ei/QVnHFkh+FpIK22FrA9FXngn4DkI/GbRTk4muy
	 VNNqoLu0CuajIgWT8q1mfPpDM30DPZcuPj0B4VVbysNCzXqCyhNrNJUaRYzJb5rnBVl3p
	 j+MgkthdqWu9c6OGgjPJVYkRj/4eRHnc1Qh1/oHaK0HHEngeNKe1DwRm6hbIWMke+6qUx
	 TT2fQ90XdhsWcqmk3TDJupc6b9wot9L7YEb0xVFgQUmEgRN+b7oapF9rmmfAb7Sb9Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862671;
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
	bh=sVxKrNOduNPFN8auUYg9QUIFd5n5tX+jSZAxxGGbuME=;
	b=N3a/wQoRpVMFkAbUL1Zv9zHwucoQYnieKlYJcGnsxrusmNwq9B9BaUazG0IIUxfd/vMZ
	 oxVW2404GDm/j31WI9pR7wVEDFz6WaatEg3KPQ4mTIMy7KRElPwyLuUhvcbT9CjUNve2M
	 7M8oJQie8GEGRrmiSSb53UpWVzTuHXeW+WRvpRakpUDZskFvMJMXZcKNC3+skSSyC3OK1
	 jnYfXQ3uDwPoUHQK/m/Xf2oGznk1iGNSa5hTIbcnD28dgqC0OaeQu3+CDtuEcIzFUZ4K5
	 giU2PWWzLFhP9Ql4ULiJ1143cBiZE6ZjLWWU+/5TjFctTl9Un1ta4jaUaAytv4f9JvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oBFPMzsi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA56606A33B
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 14:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA56606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oBFPMzsi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862671; x=1829398671;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sVxKrNOduNPFN8auUYg9QUIFd5n5tX+jSZAxxGGbuME=;
  b=oBFPMzsiYKpmUpGkvNlEl7GQ0lhRE8d96HmRE7SI36cqPFY55xEw5Khu
   oCBj8YTQniV/DEk/zZTRPjEZjUSMyC2gusEPAqsg4W8PqJmA0H878NTUp
   a299wax8V+pvzKYko/td12k5A6PXltjBoX72WOQjXdngsAMFnr9V2zXye
   prjL7tQyHfe4Kbn6PQrihldITTEh0tDt9Y0hooTG1j14wmz5WaJf5SYZ2
   2VIsJfpRSVWBSMQLohMEB6gvivWjb4IuZsu9CTHXwBZjVrW0vZPEgehJY
   IFMvqyblyFI7zIZZTpIZNHiVASWIGLD3BIuCiIFxS2bu6yWfopFEyv+9i
   A==;
X-CSE-ConnectionGUID: ntonnn7FQPOnzPSlrbZrhA==
X-CSE-MsgGUID: 7Tgc+e9fQdyde9z6zz0yww==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6866614"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6866614"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:17:51 -0800
X-CSE-ConnectionGUID: c32GGRTvQsaS/zAk3y1geg==
X-CSE-MsgGUID: eu4aH22ZQYO8xROeZ8j07Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19476246"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:17:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:17:48 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:17:48 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.41) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:17:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vK/TFF8vV2+tB2zLFpULI9lj7U0HXf1O/4Ypsgp5mv8yuIuLZ066slbQvqlT7LLE6JbHXIZMeOz87oNZo9Cdgl9uXl5NDp/IlD8vCWnpAzStD7xCTs4G6u6jhIVA9uzKIOhQc/QglPy9r5ZnC3+0EVu+rQvcQ+razuR7WLeQ2+JbGLN1eOgEOCGPDQquKw7o9jCewe+OGHdpGoKDC7kTMAGI3bDXQ67+Fihv6PFScZ3jU0XYSEkOPOpbM5b0K3CirkgxJqaRwmrFKz7fykf8D7hutlyw7Pd7IlJCyU2n1FV7YF5kTQSsM+5IgZzZazVgdC+Wuya+uYw4HsI9jqYE0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sVxKrNOduNPFN8auUYg9QUIFd5n5tX+jSZAxxGGbuME=;
 b=Il0i5uUFUDlGKgDoA9M7+UPywwWDbrQbPN9yKIEwY4qm/ZOA+JgILizoAhKbpFVs5+qVWrwdyGkWk++dTWu1aTuivDpMpMXrvtCPnbTlSKJfeCYGOxckZNsqw0yMuPIBBqvTmaSWfiXAhQfafRwXNipMo60Zb/kmoPKrdbcyupFjxrAj3M+ifT6VKiWnJm2pupwHRR2FC3onBmdIOkR2HX7UtopmQw8/xl7uI5r+KxODtPRKMtpla9rtFHs8H9aXN3tlRIek/zbdbKOTyoT2HffWE8EAWs7P3JNd0hQQ3QP3yhaqwmFSOkMsJ89gbflXBFd/f2Nke3cLIZhSBCdYsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MW6PR11MB8365.namprd11.prod.outlook.com (2603:10b6:303:240::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:17:42 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:17:42 +0000
Message-ID: <26c789d9-a0c1-43d6-9724-f0e3958d948f@intel.com>
Date: Mon, 21 Dec 2026 16:17:38 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: sdhci: Use named initializers for acpi_device_id
To: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, Ulf Hansson
	<ulfh@kernel.org>, Hu Ziji <huziji@marvell.com>
CC: <linux-mmc@vger.kernel.org>
References: <20261221-acpi-mmc-v2-1-79076526cf2c@thegoodpenguin.co.uk>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261221-acpi-mmc-v2-1-79076526cf2c@thegoodpenguin.co.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB7PR05CA0094.eurprd05.prod.outlook.com
 (2603:10a6:10:36::20) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MW6PR11MB8365:EE_
X-MS-Office365-Filtering-Correlation-Id: 4076d6be-03ea-400b-cc0c-08df5f6d2cdb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: yr43gCQF94h5ASixAkNNIbtrYxqWyGE1iFDH0Ah5kiXZUCTFWLr6HqbMrVcOyZiFikskTOZGk6T8DfEwLp+17pODrfCZS4T814bwUZKPqi8s4At9l3daZMzaiFLI3PeGt5KCw0uQ1mtInDxaJc1ZHa4+h9BWs52lTRJD/Qk+YfOaqRTcCkRFeSuYaVmCTeyhC2mm38MQhdo5ZDuTRLRVV4S4kbkbTg/RFVSJ9ISbzBzbcoSib5SYi1jUYQkxgAwzby7J6MJd2xTeTmsdAZa2m5CW5NfUdj47JMUOsl0H3hEN/OX7KIF2z60n/fA9sWI2DlJ3sP8+0kzc9mjK1xBo4qnL5O50dDOGKmn/05vOJlZ14ltts8rkIQlvPBtYhzulYMlaNn/5Av9Q0s8UJI2OnYDDVSDr6mR2OGcy7g5ojGnuC0rpvLgkkFW43MsN2riVj9JNu+gM3YktBr+wnfD00SwteVCc63bl6kLwdklivmWJz/XAvttHsHbWYemzAr+HR9YzJt/ZO0N0VCR0q5axwoY8XftbaRdTqzwzxRqjYl4NeNZyRyZSUNVQ6aY/W9l/880xH47Q+dORCrfpluP1+hDxMWuEHC1ERl4Vel664ipSN3AFYtPp3+JCDpUWXigl
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WGdhekVON09NckhDUnFsVWNkNHpLaXBqM0s5alZScFcrZWtVVk9vWCs4NDRk?=
 =?utf-8?B?V2UwVk1LQ1RGUTdOVVRKVUZkUW1HeTYrdEpMTnlXVmpHWWdhaDc2ZTlaTVhh?=
 =?utf-8?B?ZHp0b0t2a3BoS0NpY0hVUDlZSkw4azBueXFHNzlHQ05UODdBV0dNcDFFMDI3?=
 =?utf-8?B?S2lrMFY1REFJejZzNVBGTWM0UEZQQmEzcmIwVnpVc3U2aVVGaEdWdnBUbTA3?=
 =?utf-8?B?SFFsQVRhNm9HRTdxYVJ2TktvbG5BL3NKNEllTXpIelViSGc1VlJBQzJVOGNK?=
 =?utf-8?B?OTBaRThnYlJ6R3NkTzVXdTlyZUhGM1ZBanQxOE5pRC92a25zc2xpTjIvVFF4?=
 =?utf-8?B?Qm13UVdlZlZzM2xNSU5EM2tZdi9SS2pLWkZ4ajhBUFd6N0J5eHNpUStCYVp4?=
 =?utf-8?B?VjBSQ3VHVS9rc3ZqT3QwS2VmMGNKVjYvWXZ5ZTFBRlRFYVlYQWVVVkx0dGVL?=
 =?utf-8?B?d0Z6OWZLd3Nqc3dISXJpRXl4aUNqcVdzMlJiOWl0SGpodDJITzlWN0ZCcloz?=
 =?utf-8?B?S0F2MmV0eGhsS2cxeVVNa05NWk43VjZDOHZ2TEZrRmdHWjk0RWFUSGpmWFY3?=
 =?utf-8?B?QzFNMnQzSlFYVHc4R0hmVTV5L3pHRy9yb2JIbnkyRnJNKzc0TFJSSGlHRGV2?=
 =?utf-8?B?RHBpYzFwd1d4b1RsTnF6QjBIeHpZSjRablJZbWh3VHB5NG4xcDlESUFRYUMy?=
 =?utf-8?B?dldaTGJoOTRYRXB3K1l0ekh6VHRCaE41Ym9RWXdSZWQ5OE4ySGNXemwwcEpN?=
 =?utf-8?B?VjZZYlUyeTJDMGljTWd5TTh6QWxCbHBTN1NLbk51c3FyRG5XOTBZVXhYcXhu?=
 =?utf-8?B?aWp3eUFqWXM3emVLZzNJc2J3N1lUMnczbUxlY1M5Z0VuTVhldmdJU3FrRldT?=
 =?utf-8?B?d0lWcWhZbnpNVjNjenBQVzhWYmlnY085R3hKbGxPenNHNU5EajRQUHN5SllD?=
 =?utf-8?B?N3QvN0ZpZzM0aHl2QTgrQmZjQS94ank3YnF2YTVOdVdpbEhhZ0J3azZIRzBU?=
 =?utf-8?B?a2hhU2JOeGRFbzc2a1RUdWg5ZTB5aU40VjRWYmo1Vy9SdGJxSmFzcGZxcjlL?=
 =?utf-8?B?MWozWHlQb2tqRVVHSWpIOW1jS2RLamhyUlYwUHhUV0dhMUpYeXBpdDdDak5h?=
 =?utf-8?B?U1RRMVdRT3FQeENva3ZZODE5Y25tRlFrM0xUb0xVTytRcnlSQzh1dUdjdURv?=
 =?utf-8?B?QllWQkdXeHNSaXZGSnF4NEQ4bHZlWlFPWUpCYnRNdC83dTBpdUNZZ1VESDVq?=
 =?utf-8?B?M04wVHVxSzREMzNObzdaRFZqOExFbGQxL1VCbnlkbm1Dby8xZDVRUDBuZ1NU?=
 =?utf-8?B?TlpBZktoSkJSbEpSQ2FpTENMZHgwOWFQcmF4SEZMSVBDT2FIYjY0TDJYR09F?=
 =?utf-8?B?MEx6cElaODl2bGFPK29VMHhLaFd5L2pFVm5ZSGw1eTl4U1lIOFR0c2Z3aFhv?=
 =?utf-8?B?dDJVdmRSRFIzQUNTenJuZVVkR3RvRkJWVFNTeFpoWTZXcnc0WnZCWW1MTHBY?=
 =?utf-8?B?eTk3dEdxbW9iUmNNZ3A0TnloazVaZHlLSG93Wk1xR2YvZFZKYkEvK1hrOVNW?=
 =?utf-8?B?WThhU25OTEwxVUR3SXFSQVMxUHBmR1FtUHZEdDBxeE9TVHMyY2hKZGN0YlF4?=
 =?utf-8?B?TVZKaC8wMTRTVkdKUE1vamZIVkNPbGpsVWV3cUpJdnBzUlptcUsyVHFUNkY5?=
 =?utf-8?B?cUxUT0VjVjl6ejhBdnJqaWJnbWIzbVdRbUpQYmhEOHRqcFFyUHlqaFBRWmYy?=
 =?utf-8?B?UkQyaDhpVWxRTytkQnZIc09IWkY3TWVHL2ZnODlPS3FvRjgxVDhxOVRPTTZF?=
 =?utf-8?B?YTczRTlrM2ZCS24rbnRqdGlrNmN6cEQ5Vko4M09nYkdIQjlMb2RwRCtSa0VI?=
 =?utf-8?B?UE54Y29VbUUzWk1kbzZZNkJpanY2NnQ1SWpYNGgwd3dlWExXemRibkJHZFBz?=
 =?utf-8?B?UFhzMmQ1M0I4alo2bE1XbDVMaklyaFJlM2Rsdld6QnI5c251Z0pkdGkwYzNu?=
 =?utf-8?B?UXFMQ01uaGYvamxMUUl6a096K0FSVDdDRCsyVzZSUlFyWSt4MFdPUWpPL01z?=
 =?utf-8?B?OURvRXZudXo0dHNnMndaSm1JKy9mWHZMcHVEc0xBOFJFY1MxRkdpWlZVcHpW?=
 =?utf-8?B?QkIzdmE3anZqUnFRQy9haXQ4ZW5QZm1vTFFNM2R2NzZjK2VQZCtIY2hpUnhy?=
 =?utf-8?B?NDZIc2NrbnV5YWZqT05yVGpjeG43Qm15aHgyd1J3anVndEZrSWM0M1FCSDZl?=
 =?utf-8?B?SEdKS09HWitkQThlRGFVQWRJZVhyQ3hPQjVJWnZWNVRWditVVHplYmNkUWMr?=
 =?utf-8?B?UkhDUVlReGtVd0VGalVrV2lJaC8wVGNOMXFNYmdocHlkbSs0NXNJM2h4TXdZ?=
 =?utf-8?Q?NqaBUlfzkMByLVG8=3D?=
X-Exchange-RoutingPolicyChecked: RYL89rjBadB/YFxo4StiRo7mR3CeP1SDCFuFOKLg6acqkF1+S2gcIgMB6A2wxJdXJ5ZRD0kqhC1oKxFbCMpdP0iFrLQU8PULEI3paau6QmUBUP/7oTT3orEp+5Q8uUuMjT8omC4FPO5fwrsYQigpYiNDoWSMcCAU9D4aXc7ef4ccHCaSwPlgsBr5ENhk9ZiVQMlqKlwVuts8K2CLKKRxlrFOvpbw941xxgL52pG6XRxQaMbMMT2eqZXYofFOcBhTP/y3UEqKp1sgfpGYcR+Rh2eEMZBxMInwRFxW+wuqKAxxldsL5PRPz1YslAvHEZ9UUcDiKzPUJvHPH7URSd/nsQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4076d6be-03ea-400b-cc0c-08df5f6d2cdb
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:17:42.0084
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L3lYP3A8PR4iSq59eI0zl9BS53PEO4WoHzN5ohL68oBSY+VldkSNMOh6jRYGubzWHxiMpn/XXxYxEl03jK2AWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8365
X-OriginatorOrg: intel.com

On 21/12/2026 11:39, Pawel Zalewski wrote:
> The plan is to convert *_device_id::driver_data to have an anonymous
> union, like it is currently introduced for PCI and I2C device ID tables
> and already converted in ieee1394 and zorro tables. The goal is to
> increase type-safety (most of the existing casts are gone),
> to improve readability and to make use intent a bit more clear:
> 
> ```
> union {
>         kernel_ulong_t driver_data;
>         const void *driver_data_ptr;
> }
> ```
> 
> But for that to work all lists containing the structs need to use named
> initializers first to avoid triggering -Wmissing-braces. So this patch
> makes use of the designated initializer for the acpi_device_id fields which
> also makes the code more readable and consistent with how lists are
> initialized in the rest of the kernel code base. It also drops a trailing
> comma from one of the list terminators.
> 
> Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> Changes in v2:
> - Removed cover letter and added the context explicitly in the git message 
> itself
> - Removed unifying the list terminator across the tables and kept only the 
> one that removes a trailing comma as requested
> - Link to v1: https://patch.msgid.link/20261106-acpi-mmc-v1-1-00934babd69e@thegoodpenguin.co.uk
> 
> To: Adrian Hunter <adrian.hunter@intel.com>
> To: Ulf Hansson <ulfh@kernel.org>
> To: Hu Ziji <huziji@marvell.com>
> Cc: linux-mmc@vger.kernel.org
> ---
>  drivers/mmc/host/sdhci-acpi.c    | 30 +++++++++++++++---------------
>  drivers/mmc/host/sdhci-xenon.c   |  6 +++---
>  drivers/mmc/host/sdhci_f_sdh30.c |  2 +-
>  3 files changed, 19 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-acpi.c b/drivers/mmc/host/sdhci-acpi.c
> index 84c7054607fc..e97c33614fd1 100644
> --- a/drivers/mmc/host/sdhci-acpi.c
> +++ b/drivers/mmc/host/sdhci-acpi.c
> @@ -704,21 +704,21 @@ static const struct sdhci_acpi_uid_slot sdhci_acpi_uids[] = {
>  };
>  
>  static const struct acpi_device_id sdhci_acpi_ids[] = {
> -	{ "80865ACA" },
> -	{ "80865ACC" },
> -	{ "80865AD0" },
> -	{ "80860F14" },
> -	{ "80860F16" },
> -	{ "INT33BB"  },
> -	{ "INT33C6"  },
> -	{ "INT3436"  },
> -	{ "INT344D"  },
> -	{ "PNP0D40"  },
> -	{ "QCOM8051" },
> -	{ "QCOM8052" },
> -	{ "AMDI0040" },
> -	{ "AMDI0041" },
> -	{ },
> +	{ .id = "80865ACA" },
> +	{ .id = "80865ACC" },
> +	{ .id = "80865AD0" },
> +	{ .id = "80860F14" },
> +	{ .id = "80860F16" },
> +	{ .id = "INT33BB" },
> +	{ .id = "INT33C6" },
> +	{ .id = "INT3436" },
> +	{ .id = "INT344D" },
> +	{ .id = "PNP0D40" },
> +	{ .id = "QCOM8051" },
> +	{ .id = "QCOM8052" },
> +	{ .id = "AMDI0040" },
> +	{ .id = "AMDI0041" },
> +	{ }
>  };
>  MODULE_DEVICE_TABLE(acpi, sdhci_acpi_ids);
>  
> diff --git a/drivers/mmc/host/sdhci-xenon.c b/drivers/mmc/host/sdhci-xenon.c
> index 046e8100dd08..c7405d9450e1 100644
> --- a/drivers/mmc/host/sdhci-xenon.c
> +++ b/drivers/mmc/host/sdhci-xenon.c
> @@ -700,9 +700,9 @@ MODULE_DEVICE_TABLE(of, sdhci_xenon_dt_ids);
>  
>  #ifdef CONFIG_ACPI
>  static const struct acpi_device_id sdhci_xenon_acpi_ids[] = {
> -	{ .id = "MRVL0002", XENON_AP806},
> -	{ .id = "MRVL0003", XENON_AP807},
> -	{ .id = "MRVL0004", XENON_CP110},
> +	{ .id = "MRVL0002", .driver_data = XENON_AP806 },
> +	{ .id = "MRVL0003", .driver_data = XENON_AP807 },
> +	{ .id = "MRVL0004", .driver_data = XENON_CP110 },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(acpi, sdhci_xenon_acpi_ids);
> diff --git a/drivers/mmc/host/sdhci_f_sdh30.c b/drivers/mmc/host/sdhci_f_sdh30.c
> index e9b934e159ad..58d6879b1838 100644
> --- a/drivers/mmc/host/sdhci_f_sdh30.c
> +++ b/drivers/mmc/host/sdhci_f_sdh30.c
> @@ -227,7 +227,7 @@ MODULE_DEVICE_TABLE(of, f_sdh30_dt_ids);
>  
>  #ifdef CONFIG_ACPI
>  static const struct acpi_device_id f_sdh30_acpi_ids[] = {
> -	{ "SCX0002" },
> +	{ .id = "SCX0002" },
>  	{ /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(acpi, f_sdh30_acpi_ids);
> 
> ---
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
> change-id: 20261102-acpi-mmc-7bbb96467dd8
> 
> Best regards,
> --  
> Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> 

