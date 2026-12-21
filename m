Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797862192;
	b=s3sRdfbq4cKW2L+YC2IK4/Eb9xPytZKt2luJCYbL+rkhzT4wfHmSxLDpmzuduUADtQDs
	 5UHBL3srq2IqUCp8w+6cRE4tzN+an+X8so66edvloO1nSOi7z1ItTiljUel9jc3jewR8Z
	 +p319vgI83iWqlCZh1xRxLp1bHmqziDTTaa/8/juInlaABxkL81Ai3EDoZsJWVLg90rm6
	 e07iHn/IXvC+/G7Kr7TX4kY8aS2awPILzHvAXiygxDuHvGo3WYIATcnKVlQq+HqP1lqy5
	 LpldcCLcEF+2r6zUwgxfJ6+IhIrKNoE+/kw3TKsIFzvqZdITxqbedUiC0xRh8eE0qFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:Organization:CC:In-Reply-To:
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
	bh=Z5ZSeC2lam0Th6luo13bUACmBDcFxrM13ryBMHKW+1g=;
	b=gPOYkqP9otXat9dIxuYWRGgW1wrYHOGUB10AyerqmqVtcJMMkaNf9TLntKW4LVo70rYl
	 fIYzBJb+LTECRQHLNpDrGcCEqDvLRtm3RUrEh/++kZklLe8Ect2Mu9T/cN9oC37U9mZ+4
	 Y1jZeksJTRS1poh1I1YYPRG7E/Jn7qYIc2Tdarvo8Nr0ZNeKp46ux5l00WlX4J4YPsPa3
	 YoshzR+G4o0xALv5NU5jG+OXBVQa59K3WjopVmy3CkP8qR24SFb39btc5+givf+hSiyt4
	 zzG5WZBz5TXc/OUkjOKA4EGk+j/xVR8mSzE3FOooDUov3HOT4QG44j86jawdnRvIpoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="BF/81YTR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FAD606A31A
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 14:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BF/81YTR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862192; x=1829398192;
  h=message-id:date:subject:to:references:from:cc:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Z5ZSeC2lam0Th6luo13bUACmBDcFxrM13ryBMHKW+1g=;
  b=BF/81YTROUeFSYfHy2F18VjiRx6ArQYNr7gvPSKb8/NBvjIIZ7zELtsK
   1gPgzkcVQevd3IcWxGfleNlvC/yi2nG41yASr8Vr5L9FZhDkhEcJZsNsC
   ff2Iqgc0/m99VDeLuznlA6/LkQ8A7GFMeT590B+BzHHBuxjenhqmeB5C8
   8BXrzLcxSgDkOFnd5IWCxcI6/818WqlXFdJxhlm0yZAbZetgsT05709g5
   +y5S0l3wHc5g2SeC6zWmhVFOWeQRhDbeY4ZZog3uH3YlsBlVr6PpAl7uB
   cmnxP0gybtLD/6YaWQ1Nv3CmE12+YFWpDituQEr+g0lFTe6/aPdQDFMiv
   g==;
X-CSE-ConnectionGUID: zR10/TKhSsisQmxnWX/zig==
X-CSE-MsgGUID: lGc7Gi+JRkumwtTwiCb3UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6884242"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6884242"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:09:48 -0800
X-CSE-ConnectionGUID: QZNquApwScOqTd7O/qDTig==
X-CSE-MsgGUID: Cc5RDLN8QV+UrvOdftD3+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19010399"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:09:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:09:45 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:09:45 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:09:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MfQG78TPz0j/KNr8yjEHITpYi/p/qVVlXB4tQpc7GkJf5mtpO8xpvqNLJTZv9NKGHwqE9Vse2fNSrUdKkEf5p8T012DbMHat18gAH40Bj8wHGFkRZqv0N2dddCnKV9pi19n00d8eTU0whafHgOYEEtfPHZZ7UNSbjLSv8C5mmFJvjbCG52kEODLWyXRK8Nwl/tZPGGmrU/JplT9Aox6qojf95KX1Si83TF3AYsOGLxaHoio0k6zyWHXMixno4ALDX4n0svtQ/mfx/IEj2MlztHy88ckS7kw3byioX2Udo6o7ALre1ka6WGM/W1CFWzU9yj+fZhjLCN3pAJKuqs7/RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z5ZSeC2lam0Th6luo13bUACmBDcFxrM13ryBMHKW+1g=;
 b=IrZkQMcTgSCV7p1gbXAS/tcjt10u/T13WpwArpPGaK8Eiu5K5y1NLTBZfKnivSvBm+s775gD7EB5wqM676s6V308u9Bfq3Yt7PK3yop4NeMuJqLa9/Fg7xEHmprgUSZIo9ZoFXDlTseAp2Ru69/JuKza0hL0YNXVJMZhTjjUw9Ma2BxxYYmIMb8Jhn1JUYh32c6Kwd3tGQOgEI9EMcCbMTvOZqmio8+1LiZ9cwwog5K5o2SR44Ad9zA28Yo3E0vSHgxSmEEKl7QMtlN1nRZDAba4+rYc+qcWxs2VFMcL3a58hhPAtrp3EKY1I6pRBP+UjjRaY4Goz7cZ46cbj4vWcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA3PR11MB7485.namprd11.prod.outlook.com (2603:10b6:806:31c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:09:40 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:09:40 +0000
Message-ID: <fce1f77a-0cbc-42fa-a601-dee44ced1a83@intel.com>
Date: Mon, 21 Dec 2026 16:09:35 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: mmc: SanDisk SN01T SDXC fails Power Off Notification, system
 suspend aborts
To: Eric Muchow <ericmuchow@gmail.com>, <ulfh@kernel.org>,
	<linux-mmc@vger.kernel.org>
References: <CADVf9grTJLJCGANMa=ThdmrWo74NKyeewgDVt+=RFAEjn3s-Ww@mail.gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
CC: Ben Chuang <ben.chuang@genesyslogic.com.tw>
In-Reply-To: <CADVf9grTJLJCGANMa=ThdmrWo74NKyeewgDVt+=RFAEjn3s-Ww@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB7PR05CA0090.eurprd05.prod.outlook.com
 (2603:10a6:10:36::44) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA3PR11MB7485:EE_
X-MS-Office365-Filtering-Correlation-Id: 1438b182-3484-40af-276b-08df5f6c0d90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|5023799004|11063799006|6133799003|3023799007|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261009223327099003|261009221227099003|261009221727099003|261102123227099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8xYoYj5VnlKUxsUOj2Osm5ZATN/GkXE0aqiGk6NjJHOgjl4iyyE4AopT2xmIVNscX8ZcfVWDvGMKcsvpj7i6XWCMzpoXFb5KUqYraCVfvVe6eUDqvf0PNTUYT45y9MxoQHdM/OYLAl98k0RWASLQG0UNF3lafmSJE8oRsH7e/Fb+5+bwzyqEuczQ5zv4/eqkmwDmghEElSMgj4MwjNnDtXRMhYGTmw4FzHK70aCULNFbo3Qu5iugjRVCWSrxKD5gpBO3DOzBPJo2kUeFofXjO1t7qXJwQvfScv0/bWmnM9DtdLHzBnhz0VH6qsSBuSXWJQ8VoKLacEclKS0SiWm+54V4jNERydfOfy+rz/95zHQW+xgmMzdi4ZOy2hv0tod2PYXn4EVxUADLUpNUCx5QCzp9CXEg4M/B7wXLOy12xmCGtjZtUhhg9mliQ6+6doABPa8tadr62sXV/T53tqIKWLf0EURRqhcsGOU9bSH5sJIeX47TfgDe2XDkoZUjaqHn48uYiRf+Nump5f0FRaX7HCaaLQSUoc+WNOOf472F98GrtaQpCOHjvdIZBRa3jgbTcw+PqBy8+CN499Kbqe5oAbYTlR1EHl9p1dapb7kiYUerB9y+uCYKGVL8jtJK+YwDUKZI/bmFLsFqqe7nwYCL3bi/OWa7fTlAJRxZlsC72LI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(5023799004)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261102123227099003)(261009220027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGRnRXBHNG5Mb25kajV4UmFya1JFR2l4SmNsd3Z3czZmNkl0OGVDTi94S09X?=
 =?utf-8?B?STltZGdzaXZVSEE2THNoa3Y2eDZiTVArVHNiemNzb3RxL3ZRYTllUkh5NUpt?=
 =?utf-8?B?blpGUTA4Z041eGs2Q3BHUVlBMUF3Vk1kUkRrc2dodHFuMkR5cFNlbk5YQ1po?=
 =?utf-8?B?TGZYWVNRZ2h6b2dHdEZpZWRQWjV1TDJTclU0Yllza2x5UzRoWUt1U2NMQWRh?=
 =?utf-8?B?OFcrL0VoSURwLyt1Tk9ubDQzb3lVeDV5OVZTT0pGRjA1VzBURy80K1dpZUVp?=
 =?utf-8?B?dkFwa2RySnMrYmw4YW90UEhydWxMWk1NZXdsMTc0NExOZ1lCKzcrNzM2RVVQ?=
 =?utf-8?B?clVmblZDTzZJRnR1Z3ZCZlhIYmtXUSs4MkluK2FCVTY0K3hLdkNBSUM0eGtL?=
 =?utf-8?B?bEs2Q1RlUjZaVUd3Mi91dE5vZGljMWFRbmtGSkdlc1pKbTZZU3E0VjRHMXJr?=
 =?utf-8?B?cUxjcVMvZFUrSksva0w0RWNVNWdQWlMwdVFyOFh5clpkLzZMRjZWZHd1SDBv?=
 =?utf-8?B?NjErWWRCekNrVDFMQi96b0c1Qlc1SHc5ZkZLM1dFZEk4ZTYyWStkcEU5bktT?=
 =?utf-8?B?enIybnVlUzMyTDlXZTJVV2h3R25LenZlam5telpCakdGRlBYdmVCVmZ1a3JR?=
 =?utf-8?B?U3ovTWhKUW5rR3JPei9wR0xmSmJsY1EzTU93Y21zQTdIcHV4MlJQSEJCeHV2?=
 =?utf-8?B?ajU0U3A1UlZGcjFOUDI1RWNhWXpja3EyYllGMDdEelJTWU4xc1E0M2RFUzZE?=
 =?utf-8?B?dThvZEE0WUFZNnFuVjNZVGZKRlJya2ZocTRyR01vNzl5a2FWMStscGlMQ0lx?=
 =?utf-8?B?WUh1dVNFMXRCb0JNNUg1OXVIaktMcUhwaGVJVVdmcGY0S0o3U2VERUZnQjFq?=
 =?utf-8?B?QnMvUlkwMFZKNVBEM0hGbTJYV1ZWQmo0V0hQM1VHZ0JiaUJYTXhkcTJlOTFz?=
 =?utf-8?B?UEp4SVBubTFkdW9rODlwdHM4bVRhbWhaZkhoVlJZcDZpTnJWS3RTSGtQOE5k?=
 =?utf-8?B?dzdPUHNYaGttZUZyZlRSeTg2RFBIWEc1Y3hsekNqV0lNNHVJMldqbUZIbHNX?=
 =?utf-8?B?b3FFSG10aFNKSEV1M1pJOXk0M1RzT3h5NkUyRTZBajdzOXZPeUt2RVlWWGdo?=
 =?utf-8?B?dmFDYVd4QkxxWm14WWR3TTJnT0U5c2IwY2VDOFJIQmdYN0F0TXdCelVxcHl0?=
 =?utf-8?B?UjhMWEh2YmRhcWdtcER1YW5DRUNURkU4QVphdDNzTVJmMXN4RXJPZUVHZnR6?=
 =?utf-8?B?YkxvQVZ1YitvUy92V1VQQ3hoOFZ0eFFDK2lQWUk2QlIzWEVwWVhpT2t3V1B2?=
 =?utf-8?B?TlBmK1kxUG1yNURISWZyZVF2QU4vT3FwRzZHc05GLzNubkpSL3pmdngva1Ix?=
 =?utf-8?B?aGVnRDNTTUk3UlhUOUVLZTlJdlhQOEYrNi9mTnc1bUhpeHo4a3IzSE1ER2F0?=
 =?utf-8?B?dTdScTdHK2dzVjhOVEJ2YmFoVnRDcHZoTlpjOTFDOTZ6TTZaY09HVWZ6U2Fj?=
 =?utf-8?B?Q2VVZU1sUDBmcnpPRy9HbDNra3BlcSsyR29oRnJ0c1dWWXR6ZDlxeDFiUEFF?=
 =?utf-8?B?UVA0TDNDL2VxbXUrZ0JaUXhzUXBuMEh6TmNCaFlETWY4RG40ZjFmRkdMTXdW?=
 =?utf-8?B?ajIydVVoSUdsaE1WWVNtd2JaaDU2b2pOKzBFemxtRWJXWmdvQTYwa3JUeng4?=
 =?utf-8?B?YmRGZ3I2WEo4TmwxZks5clVGdVRVYURObGVjVDJZNWI5dUdVYmZ1b2VxQnd1?=
 =?utf-8?B?WWlNa2dJcklRZGtDWEVJRWR3dEs1MUVMMmpxTi9GejdzN0d2YUdXd3g4MWJi?=
 =?utf-8?B?Y3l4RjQ5TEI2cFlMajdhbnFVV1ZCazNFaHFWQzlzMEdvSWQvYTdpMDJmbEpr?=
 =?utf-8?B?aldJNUlqeWdrY1p2WlMvUGtpbG9DaXh5SFpnUFhlSi9XQ01UUFpBNXRkbHNR?=
 =?utf-8?B?TllkL0ZNeldTOS9jbzBtdnhOaGUzSTgybml1ZWF4dmlpbXMwZ2xJWEV3MS80?=
 =?utf-8?B?bDdxUkRPaFpQZG1Ha2xmQUFXa2F4M2lKU24yd2xueVUrZFdGS0huS1NoNFNI?=
 =?utf-8?B?Qk5EZDkxTi9KRGh2bTN1QUQyRTlHeFNNcTcvTThveVpnVTFMTEppd2Y1eEFs?=
 =?utf-8?B?a2ZaOC9PQ3d0K2x0NHN4cG1wUzVDR2JGUFVkZW5qMkVHRk8yci9iSDExcWE2?=
 =?utf-8?B?QWlreStXNTIrTjRtczVzOWE0YlFlSGJ1U0xHWEM4czM3QWt1VTRNWDd5VWNm?=
 =?utf-8?B?Z090dFZ1VlZDcEZ3VHlqb1pFSUIrakUzZkFoc1RhMGtjcTVxOUVtVXpPM3Zn?=
 =?utf-8?B?OHNMSUtVUkxsNWFCSzV5N2FRRHVFLzFJV0Fnank0TFhPRm83YS81azVKbzZ3?=
 =?utf-8?Q?LgzUzWy06LJAMkRE=3D?=
X-Exchange-RoutingPolicyChecked: LAfaAh/QZe025Za/3eZ+NrZCXxbdbXm0otuGj/3+ICbblHiToLHHvn2NF0J5TDIkVNOZIgpLmdDMa50POBwpq+UG0LAj0PphqWcGpEKaPjqq4Sd/W8nOZg9YAPyPjEIs7RO/ORAQMKMNopVWlWoKeuiK8Tmqx2wlqYOa41k/2PxrviTMZrYmnbqTtI66TtwOPdbS7qdhZZB5vvchnW5r5mF91tHe7StksHBQH/T1EWGGio5skAW11Tg/a3vMH0mBdc9XaQGEbsXIE5SfKxvzDyu2lR4nhqImtvi1P7Lr/1l9/vliNDaJZ4H7mk3Vz4gkWzc3ExMgSbruGRNi1e+MKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1438b182-3484-40af-276b-08df5f6c0d90
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:09:40.0739
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7nhEHhd9fDXodQ98ts2jRm7xxSW5NFZ6nVszHXpe871NAB9zu2rizyXq2nx/tjA07tZpYd4tH8N3EACsGT27TQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7485
X-OriginatorOrg: intel.com

On 16/12/2026 02:10, Eric Muchow wrote:
> Hello,
> 
> I have a SanDisk 1 TB SDXC card that repeatedly prevents my laptop from
> suspending. With the card inserted, s2idle suspend aborts when writing
> the Power Off Notification bit fails:
> 
>     mmc0: error -84 writing Power Off Notify bit
>     mmcblk mmc0:aaaa: PM: dpm_run_callback(): mmc_bus_suspend
> [mmc_core] returns -84
>     mmcblk mmc0:aaaa: PM: failed to suspend async: error -84
>     PM: Some devices failed to suspend, or early wake event detected
> 
> On a fresh boot, 30 consecutive suspend attempts failed with this error;
> with the card removed, suspend succeeded on the first try. Over the two
> days before that, the journal shows 7 successful suspends against about
> 210 failed attempts, the failures coming in long streaks.
> 
> To reproduce: boot with the card inserted and close the lid (s2idle).
> The errors above appear and the laptop stays awake, retrying.
> 
> My setup:
> - Kernel: 7.3.6 (CachyOS); it also happened on 7.3.5. I have not tested
>   an unmodified mainline kernel.
> - Reader: Genesys Logic GL9755 [17a0:9755] rev 01 (subsystem
>   1043:202f), sdhci-pci, built into an ASUS ProArt PX13
> - Card: CID 035344534e3031548690e79601016c00 (manfid 0x03, oemid
>   0x5344, "SN01T", hwrev 0x8, fwrev 0x6, 12/2022), SCR
>   0245848700000000, UHS-I SDR104, SD cache enabled
> 
> A runtime cache flush succeeded at SDR104, so CMD49 writes don't always
> fail on this card/reader combination (shortened trace):
> 
>     mmc_request_done: mmc0: ... cmd_opcode=49 cmd_err=0 ...
> bytes_xfered=512 data_err=0
>     mmc_request_done: mmc0: ... cmd_opcode=48 cmd_err=0 ...
> bytes_xfered=512 data_err=0
> 
> Once, at boot, enabling the cache failed the same way before a retry
> worked:
> 
>     mmc0: error -84 writing Cache Enable bit
>     mmc0: error -84 whilst initialising SD card
>     mmc0: new UHS-I speed SDR104 SDXC card at address aaaa
> 
> I can't tell whether it's the card's firmware or something about this
> reader. Since the GIGASTONE "ASTC" entry already uses the same two
> quirks, I'd suggest that treatment here: turn off Power Off Notification
> and also the SD cache, since the suspend path doesn't explicitly flush
> the cache when the notification is skipped. Something like this in
> mmc_sd_fixups[] in drivers/mmc/core/quirks.h:
> 
> /*
> * The tested SanDisk SN01T card (12/2022, revision 8.6) fails
> * the Power Off Notification write with -EILSEQ on a GL9755,
> * aborting system suspend. Disable the cache too, since the
> * suspend path does not explicitly flush it when notification
> * is skipped.
> */
> _FIXUP_EXT("SN01T", CID_MANFID_SANDISK_SD, 0x5344, 2022, 12,
>   cid_rev(8, 6, 2022, 12), cid_rev(8, 6, 2022, 12),
>   SDIO_ANY_ID, SDIO_ANY_ID, add_quirk_sd,
>   MMC_QUIRK_BROKEN_SD_CACHE | MMC_QUIRK_BROKEN_SD_POWEROFF_NOTIFY,
>   EXT_CSD_REV_ANY),
> 
> I've been running with those two settings applied locally, from a small
> unsigned out-of-tree module (so the kernel is tainted) that clears both
> feature bits and power-cycles the card before mmc_block binds it. In the
> first tests suspend succeeded 5 of 5 times with the card inserted (4 on
> 7.3.6, 1 on 6.18.65 LTS), one of them overnight. Files written right
> before each test suspend read back intact after a remount, re-inserting
> the card applied the workaround again, and two benchmark runs per
> configuration showed no clear slowdown with the cache off. It is still
> in use on 7.3.8, and I have not noticed the error again.
> 
> This is a distro kernel, so I'm happy to try a patch or a mainline
> build, provide full boot/suspend logs or the module source, or turn
> this into a proper patch if that's easier.
It seems more like a controller / board issue, rather than a card
issue, in which case a fixup for the card is not really appropriate.
But also it could be a defective card, rather than a problem with
all cards of that kind.

Are there any other mmc errors?

Also have a look at:

	cat /sys/kernel/debug/mmc0/err_stats

It will show whether there are anyway a lot of errors.

Booting with kernel command line option sdhci.debug_quirks2=0x84
should disable SDR104, which could indicate if the issue is
related to the transfer mode.


You could try to trace the first failure, something like:

Beforehand:

  - Do not load the workaround module.
  - Start from a fresh boot (or re-insert the card) with the card inserted.
  - Check the cache is enabled.  This should print "write back":

      cat /sys/block/mmcblk0/queue/write_cache

  - Run everything below as root

1. Set up tracing.  The trigger stops tracing at the first failed CMD49,
   so the commands leading up to it stay in the buffer:

      cd /sys/kernel/tracing
      echo 0 > tracing_on
      echo > trace
      echo 16384 > buffer_size_kb
      echo 1 > events/mmc/enable
      echo 'traceoff if cmd_opcode == 49 && (cmd_err != 0 || data_err != 0)' > events/mmc/mmc_request_done/trigger
      echo 0 > /sys/kernel/debug/mmc0/err_stats
      echo 1 > tracing_on

2. Suspend (close the lid, or "systemctl suspend").

3. Once suspend has failed and the laptop is awake, collect the results:

      cat /sys/kernel/tracing/tracing_on
      cat /sys/kernel/tracing/trace > ~/mmc-trace.txt
      cat /sys/kernel/debug/mmc0/err_stats > ~/mmc-err-stats.txt
      journalctl -k -b > ~/dmesg.txt

   tracing_on should print 0, which means the trigger fired.

4. Clean up:

      cd /sys/kernel/tracing
      echo '!traceoff' > events/mmc/mmc_request_done/trigger
      echo 0 > events/mmc/enable
      echo 1 > tracing_on

diff --git a/drivers/mmc/core/sd.c b/drivers/mmc/core/sd.c
index 6f32d77c2539..91143d2f56a1 100644
--- a/drivers/mmc/core/sd.c
+++ b/drivers/mmc/core/sd.c
@@ -1678,6 +1678,29 @@ static int sd_busy_poweroff_notify_cb(void *cb_data, bool *busy)
 	return 0;
 }


You could also see whether the power-off notify actually worked
despite the error:

diff --git a/drivers/mmc/core/sd.c b/drivers/mmc/core/sd.c
index 6f32d77c2539..a363323e658a 100644
--- a/drivers/mmc/core/sd.c
+++ b/drivers/mmc/core/sd.c
@@ -1678,6 +1678,28 @@ static int sd_busy_poweroff_notify_cb(void *cb_data, bool *busy)
 	return 0;
 }
 
+static void sd_pon_debug(struct mmc_card *card, u8 *reg_buf, const char *when)
+{
+	struct mmc_host *host = card->host;
+	int err;
+
+	/* Only CMD48 is allowed once POFN=1, so do not let a re-tune send CMD19 */
+	mmc_retune_hold_now(host);
+	/* reg_buf[0] = PM Status (POFR bit 0), reg_buf[1] = PM Setting (POFN bit 0) */
+	err = sd_read_ext_reg(card, card->ext_power.fno, card->ext_power.page,
+			      card->ext_power.offset + 1, 2, reg_buf);
+	mmc_retune_release(host);
+
+	if (err)
+		pr_warn("%s: PON debug %s: error %d reading Power Management registers\n",
+			mmc_hostname(host), when, err);
+	else
+		pr_warn("%s: PON debug %s: Power Off Notification %s, Power Off Ready %s\n",
+			mmc_hostname(host), when,
+			reg_buf[1] & BIT(0) ? "set" : "clear",
+			reg_buf[0] & BIT(0) ? "set" : "clear");
+}
+
 static int sd_poweroff_notify(struct mmc_card *card)
 {
 	struct sd_busy_data cb_data;
@@ -1697,6 +1719,12 @@ static int sd_poweroff_notify(struct mmc_card *card)
 	if (err) {
 		pr_warn("%s: error %d writing Power Off Notify bit\n",
 			mmc_hostname(card->host), err);
+		if (mmc_poll_for_busy(card, SD_WRITE_EXTR_SINGLE_TIMEOUT_MS, false,
+				      MMC_BUSY_EXTR_SINGLE))
+			pr_warn("%s: PON debug: card still busy\n", mmc_hostname(card->host));
+		sd_pon_debug(card, reg_buf, "after error");
+		mmc_delay(1000);
+		sd_pon_debug(card, reg_buf, "1s later");
 		goto out;
 	}
 


 

