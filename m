Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836039;
	b=ObAehUiM2Ya5v/fbgq7J7RJC0OekNjPE66KiEdtyDYhLT5ss9WSzt9pLSARLJb2ZvMN6
	 B5dtpY7a64qV+Nd6fO1WVdwZi2WGR/snp0LkBN73o1Os1L4AU5WvxwFH/U8CqBIAw7DMt
	 JIvZ1jMru2VzhDOJxxOdyTWEU/QYVwnGFd7ikIvKbrnxZyaYXnL9VGs+zampYNhlSuf6M
	 gMLGnTgcKyQ/QTHQoRuK7kMtCWnGnS8Hhbj04qHNVt8memU54pXF48TPK5Mf5xB3ytze9
	 SzJGpVw4xwNZ66hKUaN5k7fq/Pd190Rj08jyHWGbghaQBPFdjiofVBnURZbI88xltdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836039;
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
	bh=b6o8tVxGrtmHzHXhv+GYLPsEyJLekwDAQB+v+wIY2FM=;
	b=S0+Jk3zOlI7bP9zwa72czNkS13hOr3CrC2u3dcEwtpbIDPRnVgt9gM1EFoOSKlAjljcb
	 s5BVd2plNiHJZ6AECCddcR46zGJ5BlPgoZp6J0yG9XNiR6VNDFJYu4EBJfBWqWK9RON9j
	 hZClfu/qHQvxErXAeZMNcZMgwn8pLjsmmnm5NwZ9vYg7ri2K6he4xauxJvpehAQwkGlh5
	 5mVJZ9Xuec60hEWJYxu07djPBULp5apZdDHadPlJjxk0vnvXQT01OyZc7ez7WwSGbbo/M
	 umeBMqYEB3TdLEBHTKOGVxpL382Q0cC83t5ermhgYNnOxtwtfiVuEYLIymFWAR6vxFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Abu5TcVU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE503606A31A
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE503606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Abu5TcVU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797836039; x=1829372039;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=b6o8tVxGrtmHzHXhv+GYLPsEyJLekwDAQB+v+wIY2FM=;
  b=Abu5TcVUjxWNydYRuXL9DR8BqZrSVhZTOV0Wqbh+yW59nFaIFv71Qgwe
   BdWsMzi2safCXjxsC9nvJgg3rn6MUukECe9vYpqPFe972ovTXnzrWvvHR
   /Sjm7tgjwakO5SPtfif9zC/YJ9YchkRni2lVGc4UwwHHCe9d2+wGxsIqj
   EYAy+STGwBsMOpNBiG40EosYOvlCX1jtC8hBqyMrvxfP44Bj7HOOcwjKp
   Gh9oZHN3NTzEGi/bCOxJmpwnd5W011ZNjUEXkf60HmuE4vvO1c8TqO2/X
   7yzAgcnKdpYn3le5Mw4GDtMKDbyW82JmXTdYGnj8DMPykk3NpW8DQlQdq
   Q==;
X-CSE-ConnectionGUID: wfAQlkzcRW2HCurtQFkzIA==
X-CSE-MsgGUID: r+gLOKN0R7mrhszdDozJyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6935244"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6935244"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:53:58 -0800
X-CSE-ConnectionGUID: DgdKUoGQSGa+8xXTPWcW4g==
X-CSE-MsgGUID: 3aF6rwcjQsqCmq+a8UD9Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18421913"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:53:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:53:57 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 22:53:57 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.27)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:53:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dumakFVvq59/HOvkV7Zh2eMn76pAHO+9jv2AB+wH1hPH9VlDECIoIDClYlLG4PVaGAZlvyzVwGK49nCBsNHtherALxuDwD4KbhpVuh5uEhwAhoPt48yrOHpeJlZbRJMp5SrNW1Y5h9YAaiLjYRBI8oco4yuzXXF00x5aJ+zJ4n7rEQW7R1Sv6B+3Sh32+6+mF5uvTyEHaP0LQdEAn0gM4wNK4JMo5UQXpcWIa42cwoePhqts2SiAohZsmT25qmezm0xjm0hY3mx3yWWs8vSBBjCx7glHsWl6GjHzLBLhVj4WBLusPamp8AIcK07lzLGkVa4zYIuIQ3NJ9Hdbn5/DGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b6o8tVxGrtmHzHXhv+GYLPsEyJLekwDAQB+v+wIY2FM=;
 b=ggfhR3wfNJ5FfV9NGdgQlHsDLHEe9yV/FcGRH0Oe/QmCUPaqpkbYFkHANoG/Smsg7TQDT6NHHAN8bUtxHFB5ItHTiAH2YIRQGFuUVcAPP0WtebpFrVeI52qAWpHazGMKhkf6XXrhWNhc0Cu1atHTQrHRSrl4w1Zu+b3dgkLYx2dwaGisRV7IdHXh90DRfHFBnVi1Yg7OMvV/i6u4LjglUYOwXY2epeHqS8MWYtwuZme+r4gN5P9OGoANELTCNm++qT6tnLEm/R+rcSf2ssghMYwEvScftW07oiGkOcFu2S3z/LMu8qtqhcjEJ29Yw7BUFR4yEsz8zVATQn5kv4hkjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MW4PR11MB6572.namprd11.prod.outlook.com (2603:10b6:303:1ee::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:53:47 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:53:46 +0000
Message-ID: <f09edffe-c7bc-4521-a373-69294fae0485@intel.com>
Date: Mon, 21 Dec 2026 08:53:40 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-of-dwcmshc: Move Rockchip CIT setup to CQHCI
 core
To: Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>
CC: linux-mmc <linux-mmc@vger.kernel.org>,
	<linux-rockchip@lists.infradead.org>
References: <20261217133157.2861182-1-shawn.lin@rock-chips.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261217133157.2861182-1-shawn.lin@rock-chips.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0280.eurprd04.prod.outlook.com
 (2603:10a6:10:28c::15) To DS0PR11MB7215.namprd11.prod.outlook.com
 (2603:10b6:8:13a::13)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MW4PR11MB6572:EE_
X-MS-Office365-Filtering-Correlation-Id: 272fc60d-446a-4d85-0188-08df5f2f281d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|11063799006|5023799004|56012099006|10067099003|18002099003|22082099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: F8flZRW7U7+f3c1Bs09f8a6NY9geHkANZPdgVBXCMWH6ruw0B5Wr6TkOhIUNL1lDfO+XKlYTeTZByrsVhAVPUuTAW3mF4VxY9fZt9byMLIP3kPaZvn0xlIIkYH7yZMRpX1omlLyTTOidBnKb+HAP55q49FWtu0x81izWvESPEUYLN57bm6CH62zFjLG4oGW1pI22GoYK/HNGJe2Dpbv7HSgftbfBf0+EQjmru2D+6Wq1867AL2dRMpqZhQM2Iv9wU2OUox/tWqkcPoWT2Lynxoyt5F/Zhcu73D0sAL5LitwOxdvxli5k1LeBVAkjzVvXVQIO9hEkeJTfw+tJ8N7lPYuSZdnksq3lifV+Wfq+5bRhZTzgRV4JLi0S5/Zta48eOWJn5HH0l8A5m3F+W4btIxMHrLMdCiRqY08CNrDBPLPxE4NwtwNBgw+9nKYScJts+O9AipcsZ45mict2LEtPzpXUaguJV9aZxcXVP2cAmOuzh+yuv6ZCK7rG49FGky/ZMPla+MkWWQEZz5KzK5opZc/fGcHo1Wl3ALQMhg1FyjFa5L/Ahz7GZU81px96GZOjUgsVOjrIga34IOZu+4x0sKqv+MuwO4XzNK71HVHojXdDNN1K4eCsrkINIpydoUTHUXedFsdNw4GKXzbwURf7bEhKemrJJvOWGI/WzgV1yhk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(11063799006)(5023799004)(56012099006)(10067099003)(18002099003)(22082099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WU1JSmM5Ti8zeVpDR2VaZ1ZaU3Z3Qi9YY2kzK241SjBIZ08veFZCZEROSmxl?=
 =?utf-8?B?eU9SeFpmZWNEaW5mTnVjZFF1cGE1N2lKbTNSeXYxbktDNGNRYzhsN1lDWUt2?=
 =?utf-8?B?aUNoYlZCU1RWQTJvYUlvSVlhSlp6aXBzTzExY2MyZ3BhQjVGcHQwdGMxbFVa?=
 =?utf-8?B?aEpjZms4NFFBUFlkby9MSzl4NWRqYnZrNUM3WTJWMHQ2Z2UrZC9JMXpqSW5I?=
 =?utf-8?B?SnRRTUV2K2w5MW03d2djODM4Ym8xb29PeUgxblg2dno0bTF2dWV0d3dlbjdJ?=
 =?utf-8?B?QUxidDQ5cmNDZk1MWVV2ZGtQV3Y0M1JYSG5BMUVSL1BaOEdVVTB3QktxajI5?=
 =?utf-8?B?Ym9YNjZseS9KMGlSbEFqNkFvYVdnTnRXNTFndjR1bksvazRwc0NENHZ1ZFR3?=
 =?utf-8?B?b0RuRzlmNHVUQ3RtUVhseXZKVW1qeTc5ZmZObElScDZLYUlBNytGSm5ic2lM?=
 =?utf-8?B?NXNEd1lhOW45VWpLNFZXcFFmeWg0bms1SXZCOGNZQnJjbiswRWVpZGJJaTRh?=
 =?utf-8?B?WG1NYnRyRW50aXNyazZheDhzd3VUMm5kRWcrNUdQWGdDd1E3YXk3MHIzMWJS?=
 =?utf-8?B?TDlKRmxmR0xGUWUydFVGTm10dnYyYzBOdEdTb1JjM1pPZExkWjduWlJ2dXRQ?=
 =?utf-8?B?OUV1UEJQalQ0SDgvTzI3RDluRmxzczJjN2luQktqdzJKc1pKT0krWGcvL0s4?=
 =?utf-8?B?M0NPRmYvaEZXMEMwaUcwUHZrKzgrOStWYWdnbURwa3g5WTVpaWhPZEhGYnYx?=
 =?utf-8?B?dVhyNzkvOUM1Wk0ySjJHWjhPWHV2aDd0TG5TejVISzBmZ0JvYkxBeUpMN2J5?=
 =?utf-8?B?c2NOMjgrY3dSejZiVnNkejFLVldnRWQrK01SZUJuNVUvNEQ3RmRSb0IyTmtE?=
 =?utf-8?B?bmZFUnZPODNESUxXdUZiOUlVdFNZbGhCcVJqeHRleGhrQXNNYWpmQ01HTDRh?=
 =?utf-8?B?NEFlWmt2c0hHdW94dUFLaWM5Wnp6VmhjSWFQYXFPSkN5NnFzdmxmREpoR2Q5?=
 =?utf-8?B?Q1dQRUFaZlk4SzRMalFic1pTNzNmNVcxTm90WlhzRmh4VnlSbGx2OXVsVWZl?=
 =?utf-8?B?NHFnRm5QV1NTTlRuY1hEUUFsUFJTUlE0WlZ0NHc0R3ZGTDhjU3Jna2I3cUlu?=
 =?utf-8?B?WW0xelRtZ1RMRUdhclFXd1lCUHRBZVV4TXM0Z28vaStVYlpFODg0RFhBUlJK?=
 =?utf-8?B?bFg4bFpPZnNhSkpkWHVIWEx3VzRxR0QwckdrbkUzeEZxTmRKN2UwbHBkbVY0?=
 =?utf-8?B?YXdBRG4vbHMweVQ3R1VHZ25paEZHc1FOeVlGR0xqenhDTzZoZ1pvZHdmRGFz?=
 =?utf-8?B?VG1WYXBpR296NDZjVmh5TDJnU0pqSHMwTDRhWnRmQks1WDY2TlNwbTBqbW5o?=
 =?utf-8?B?SEliMW5TWnZPM256bm9VbFlTdFBMaUdXNUV0S2tJWFhoNVVGRmxWV0RHT1Y1?=
 =?utf-8?B?YXc4aVB3Y0xKVmtVOGlSVHQ4cnVWQkszc1JvMVFBRmYxVTNGNzNwaWpMeEFU?=
 =?utf-8?B?VXJIUFFwcEZwMjBvazByYXJTbys5ZnMrWkZtbiszVTR1NVVUUzdoV3N0QUp2?=
 =?utf-8?B?UXdRUGhvQ01yMGFtVE5jY3oyYUFsSUNXKzZLL0UvLytSbmlkYXM1WE1tYUJI?=
 =?utf-8?B?aVpPcnhESFVUdHRNZVVDZGE2bitsNXJPVU9FTnZBNFEzbDZ4WVNYdjJEVW9a?=
 =?utf-8?B?TDNuaE1Gc3ZUb21qUEpaOW9GNE91ZG0zR3JncmtpdjdiNUlOUGVtMkVOQUdj?=
 =?utf-8?B?em96MEl4ejZMU0twZUlaN2gyNWpwNUJRMmhoZndpcnJYd0t3RUw4RDBtMDFQ?=
 =?utf-8?B?dmM1M3hZSXVJQkZhWFVHUzJwdndUNWdzSkUxak9FZUIwYi8rZjIzeU5iaEZp?=
 =?utf-8?B?R0oxTXR1clE3VlRrNVdOWUx1SVJxMzlXU3RUU0d6VDJmaEhDcXRQRFhQeENJ?=
 =?utf-8?B?YkRSdDBQaXdPK241U2thNlJ3Tm5lVTNaeFNQS2xtZzkxc3Vwa29vcitLTUFN?=
 =?utf-8?B?V0lLeVEvUGdmS0RySkwwUTRoWGZpZWJ3T3pFaTJyWlRQV3F5dlhKTzVCRUE1?=
 =?utf-8?B?RGZ5SHpodUkvNUpxWk1FN1FwS3QyUmI2dk55Sm82R1lidlo3dXdEVFRuenJs?=
 =?utf-8?B?Q0VwOSt3Sm9UNzdWNE84akJzWnlWblZQaDljbUJSYlM4cnZ1QWFxWVhNWDE4?=
 =?utf-8?B?ZUZ0bG51djMxcDJHVC9XVnVkeHlMWWZxcTFQQUdNNGREQW90ZTI0Yi9ZbEYz?=
 =?utf-8?B?ZTVqbDhvOUFiZ1FWaWx5SEJjQW1Hd3lWWU1xbHpRQzRYL0orNDdoUkk2R0FO?=
 =?utf-8?B?TVhDOS96RUI2N2VaN05aMlN6RVpWVSs2WElCMlIzdjluRGdDNlZYWjNtaUVH?=
 =?utf-8?Q?9UY1pClYuOhtqNHs=3D?=
X-Exchange-RoutingPolicyChecked: ooHk6lnjxcbiNcnme+YeP52IViEFj72F0o0ZBC/M7hiwrbgBfZRXD4fGSWQ0K2pladUelUwzukvWk81dV93+mXvaSgM+l5m/eI4K4mO0huf/bgZa8UCpEdypbGBQx4SXhpCFy5P3T1Sk7QT6D5Lp918QhQORZlqdpU+ZJSx8fQs5c6v7G2ous46zezYpDi8D43uB1Tp/m2t8b8xiwLLFJ86p3AF+3Zc6AWGrXeSbsrjPSeKr+0vFwXqe08ve+G5HpgTVxMlpnDmi7qq735C1qYrdANUu5fXQeQRsqhKgStmQu6Ywt6dDdscRGujk+FoqYJcuDhPZ2hOdkydAYRM+uw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 272fc60d-446a-4d85-0188-08df5f2f281d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7215.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:53:46.0677
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ippgEeFYIMtciqDDgHzq+xTlPLHbDyedeTWlzI5ZT09SIb9R7jeYQKoS7ly2iGoHaguc+gAfKm4hU/MHjDJJ7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6572
X-OriginatorOrg: intel.com

On 17/12/2026 15:31, Shawn Lin wrote:
> The Rockchip CQE implementation programs CQHCI_SSC1.CIT in
> ->pre_enable(), but that callback is only invoked from cqhci_request()
> when !mmc->cqe_on.  It is not called when CQE is enabled during card
> initialization, on the first request after resume (after
> cqhci_deactivate()), or after SDHCI_RESET_ALL.  The reduced CIT is
> therefore only applied after the first cqe_off()/cqe_on() transition.
> 
> Use the generic cqhci_host::cit field instead, which the CQHCI core
> programs every time CQE is enabled in __cqhci_enable().  Set it in the
> common Rockchip postinit callback once cqhci_init() has allocated
> cq_host, and drop the SSC1 write from ->pre_enable().
> 
> Setting cit from ->postinit() happens after cqhci_init(), which is fine
> because Rockchip does not set cqhci_cit_ns: cqhci_init_cit() returns
> early when cit_ns is zero and leaves cit untouched, and the CQHCI core
> only consumes cit later in __cqhci_enable().
> 
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
> 
> No Fixes tag is added because, although the original commit failed to
> update CIT on some paths, it did not cause any actual problem or
> regression in practice.  This change also depends on the new
> cqhci_host::cit support in the CQHCI core.
> 
>  drivers/mmc/host/sdhci-of-dwcmshc.c | 16 +++++++++++-----
>  1 file changed, 11 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
> index 5ec02b250de5..e7af02538102 100644
> --- a/drivers/mmc/host/sdhci-of-dwcmshc.c
> +++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
> @@ -288,6 +288,9 @@
>  /* CIT_NS for the JHB100 SoC */
>  #define JHB100_CQHCI_CIT_NS		320
>  
> +/* CIT in timer cycles for Rockchip SoCs: 256 cycles at 24 MHz = ~10.66 us */
> +#define RK35XX_CQHCI_CIT		0x0100
> +
>  struct rk35xx_priv {
>  	struct reset_control *reset;
>  	u8 txclk_tapnum;
> @@ -705,11 +708,6 @@ static void rk35xx_sdhci_cqe_pre_enable(struct mmc_host *mmc)
>  	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
>  	u32 reg;
>  
> -	/* Set Send Status Command Idle Timer to 10.66us (256 * 1 / 24) */
> -	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
> -	reg = (reg & ~CQHCI_SSC1_CIT_MASK) | 0x0100;
> -	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_SSC1);
> -
>  	reg = sdhci_readl(host, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
>  	reg |= CQHCI_ENABLE;
>  	sdhci_writel(host, reg, dwc_priv->vendor_specific_area2 + CQHCI_CFG);
> @@ -971,6 +969,14 @@ static int dwcmshc_rk35xx_init(struct device *dev, struct sdhci_host *host,
>  
>  static void dwcmshc_rk35xx_postinit(struct sdhci_host *host, struct dwcmshc_priv *dwc_priv)
>  {
> +	struct cqhci_host *cq_host;
> +
> +	if (host->mmc->caps2 & MMC_CAP2_CQE) {
> +		cq_host = host->mmc->cqe_private;
> +		/* Tune CQE Send Status Command Idle Timer for better performance */
> +		cq_host->cit = RK35XX_CQHCI_CIT;
> +	}
> +

It doesn't really make sense for everyone to do this in
their postinit callbacks.

It could be done more generically by adding cqhci_cit next
to cqhci_cit_ns - or just convert to using nanoseconds.

>  	/*
>  	 * Don't support highspeed bus mode with low clk speed as we
>  	 * cannot use DLL for this condition.

