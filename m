Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241226;
	b=SaVMgdoPPKAJc8FAB1cCb5QNXw+Y1tU6vSpYRtVMNGmkodOuOpmXlHMKwwZD6VYXQz3y
	 xSH4c4Za2KELObPgOZ0pnodPFh2BGtUM/hYVpFNq/6u6y/JTEG/uag74dWEiNT5tKknZO
	 6M6giSwiBS+2FoDuxr6OrUhL7Iu+Z1pfWDbAsHrXSCiDRoWuURCvJwnvFp0Q1RIPRVT40
	 XE6XLrfH6JwnA6cL1JHJIB/h7/AJoY8Cpz7SIaxezrTCh36P2h9hlWcpfEr3zLFQMiarH
	 +8dk4xEwAd83vy6ZQDyrVzr76bxFYut0eBqnuTXZo7zwJqr7gYtXnbewJWDOQ9X2+3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241226;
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
	bh=GJ2hUPFZSf+Y31YNbaQd3Vl4Nb4rnadJxm0VljKlqys=;
	b=2gCbM4qmYSd5Z5OEN73CPMZ6lLIAv06wpeajm3UAF/GBuXLzEZWeip4u9/Cm9XMSCmG5
	 eTb2U7gYADLZCdpcTeX8kkaJY8pUTTkUUB4JqXWqziQwhWWeg7W2sltBiqlZD7WuCOP4K
	 cW2v/z6oRUn6A45o+teCvfvkft/HjC5UOEVmhuQeErUiZeHekueHfgQZ6LMNbJK/3bJEa
	 X7UCJDDQxAbvqQp6jiMGORUmxdy7XJkrTxN6tJWK+Darp940CskqOyzMRs8pfV3wNdqbO
	 5xSipk5tb13wfdTGbx1OOcsWPtjRLUfKbsEfsPVwRkAvkr0HU+78nYWcpr8uCON+Ucg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nAr4v900;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92946606A322;
	Wed,  2 Dec 2026 19:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92946606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nAr4v900
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241226; x=1827777226;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=GJ2hUPFZSf+Y31YNbaQd3Vl4Nb4rnadJxm0VljKlqys=;
  b=nAr4v900FSvEKFGeIFbV7a9SoVa7psx3FatL5m5bTc3eAnvuP2PN9YVN
   ZY0xrtZrfAUfNOi0G4S/y0XEar2WkeWnduE6GN5kHH0ZflFbdKirlU4A7
   EZD0Ml8P4/s3FGlCwqznfOqZlUULSog4zLBPjUH/RansC8R/cH3ptdL8r
   ieYchT0oL/JfIMjkgHwxZ5qLxj+/K93ZNaQBEMkpJ+6mg3+KI83ruo64y
   1NxXf8FovYFiW6qzE724ZSFebaZpf6QyDlVJc2LBLKjMrufP1+SM7wWks
   2TkHPZkxZ/gTttNiJAd7upm4yAuVAHwfpl1LFKai7GVYBliWLI8n6XL6x
   A==;
X-CSE-ConnectionGUID: ZA6jiDtsQcqBUOrVvZPl0Q==
X-CSE-MsgGUID: UV5W+9InSW6WcECjLKkH4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5064708"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5064708"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:48:57 -0800
X-CSE-ConnectionGUID: PgyFz9fPQaWkdhgHE4KFNw==
X-CSE-MsgGUID: tbyfEalYQHCw1V3y9/AwJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13544499"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:48:57 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:48:56 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:48:56 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.3) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:48:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsTgfMZ66su2qd3zWm8FzjIfeAtNIEYWLh4FfPwMchJHXEm0tvBbLEeexS8R6bSVtvOEddEIalchKnHMMg7QiVBcVbt11p2HNA9HmYBv6a7y5KPYM7iYOlMODrCUxZqfMR9TcQuxB2oeWObZwcWgxP/JdSqfkkizN6JxSUjkBtg5l4YKoY2DaIUkJbVXGmTFx5pjfz5k3i/h9l/Y07IKpvuMzF5yrHPI04/BrLkb62X1lpsS8IhmrmEsB44bHSYssTpIPDQHOmjpKWQRh1v/hkvyHwTteUbY1ySnRSoNRme2RGOxeydUoVCagz9jZfHL4Xj2fz4CTSG9UXyu2DBwwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJ2hUPFZSf+Y31YNbaQd3Vl4Nb4rnadJxm0VljKlqys=;
 b=juOR85+nYvuT0w4m1hCtomAhXqAukdfFAQ0NfxpIHtRGgpKlcwTnysMABoUBQFyaFcvxSg9MyeREaxGO4nrohlM6t/+i0pJ7BlsBJ4dekt3dIMSbJOhGxdhRXkXFhkxuT4/prWF+dKldDcXleshscnz5cOSa+sKENah3AzoLXyoiL2ZwY+GLwe6538QSXYm8Q6HOksEU0NKZvJaspQQyPQ46YPZQIPigek080PRfASG8RTpdFDtOu8vU8b7N5JXB7XY8ytCLaZnWew3xioMbMnR8Vz8Oqe6Pt4kOkhLcfX9HvIb7hrZks9i1/Mj6KA0PHVdWsTo9U94m+PN0tz7H8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by BL4PR11MB8821.namprd11.prod.outlook.com (2603:10b6:208:5a6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 19:48:54 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 19:48:54 +0000
Message-ID: <827264c3-e0fd-45d2-a5e3-2224533511ae@intel.com>
Date: Wed, 2 Dec 2026 21:48:47 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] mmc: sdhci-of-k1: Add TX tuning parameter
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, <linux-mmc@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>
References: <20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org>
 <20261125-07-k3-sdhci-dts-v2-2-a069659ba025@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261125-07-k3-sdhci-dts-v2-2-a069659ba025@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P251CA0003.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d2::9) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|BL4PR11MB8821:EE_
X-MS-Office365-Filtering-Correlation-Id: 7eb4550b-e5ab-4dbc-8b6c-08df50ad4bc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: CU6J/pvkQaDqJvhHghuQc3o9kFKyJSB4dmlKrz0G8MQoHeF/3pijpIElKGk0Xk0p5+UW5Ocb/0aomLz37d87SX+j5BZa0WN6w3m6drBKTk+GFSSIiblrEaqGAX8Ttqdgs5cMnO8sXcJiiFcmsn8o4ncQp+vV8gkOO6pJOJs9ZfPZYnXTR22a8gFICESoaoEy8BbsGdsOFdrIeZAGAfce5OC/IVhrdQccWkAV1Slub5c1T2BThML2LO72yL2yhmEg1FQpu+8SLe08CTqgMMddA55yBPEx2psCihg3klGjkWbetyc6oi7pKhFAyqBrnNMzM/SUZJcYywHYVIR5DeYlysUmmvyydlImrTcgJnMOigXm/lJQChRY9Byeo73Kv/3cJMnYzyuQskl4/cAYx5YB+tCkH6LJ91wYfO0nHh8DdXNDRzBFi98xgyCTYHMf1Es+sT3rGS771lOyojsLSkmJ49oysy9aVCMaA7kqODSKrhJHzcuG07shqSObjt0p3NFq+Qr3Wv53nf/YxM5RikgUZr+/rf5OPYDwHZ/jxoqclQWH+W4kk0qj5Yojq6+T8bsO9Uh25bCQAi5tseC3c6whGmqF0W1fBhys3HvcLpxzuhELThAAkrmTMqMMwDe1xVooNYvxBB1RW4A8rdk/spM1Hsq0BAUcHsfWA82Vl/034XA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZitHV1F1Vy83RlYwbmJ5bVhrTjdGRllZUlI1Tkd0R0djcWY0RjdVM3N5cGRK?=
 =?utf-8?B?YWcwL1kxY1dlbE1kR2FqUHVMemhkR3h2K2JCNUt5cW5CZ2pCOGtBd2M4SkRO?=
 =?utf-8?B?MEdxT0lHbmt2YlRXdE84eHpteVFCOTd1TFJ5dE52eGpqS2JQc1FIVThwSHpp?=
 =?utf-8?B?aGlDZ01ObjFlSHo5OGo1U25XTE56eS9mVkxXRStZU1gxMmRBMTh6WnFDcXBv?=
 =?utf-8?B?ckdiSWhOaUgwR25maDlYQnE1L0ttbkh3MEFtT2htWHNzNUE1NUl1S0Z1ZUJk?=
 =?utf-8?B?TFYzSFNuQXpnVGczbkV5Z2h2U2FRQlJjL3hBK3B3TDVuYVo2YXBxcmJqa0dO?=
 =?utf-8?B?dGY1QkxJdWNEUGdONVFmRTlkNER1SkZLQUdzc0E5dXE0dDZUbDA2Uzh6cjJp?=
 =?utf-8?B?YnhWRC9YVThyUG1BZGxPK0RYL0lGcU5FbjNmcVZRTElteDkva3VWYVFBRmxZ?=
 =?utf-8?B?RG1zMnR1VERjd3MrMWxha21URzY4TE1McUdCZHR2ZXA3MEJKVFpSU0hGMFdD?=
 =?utf-8?B?UjF4UVM1TGJWVlU5d3RpY3FJblJldXpydHJNVG52QnI0M0RNUmYvdktYTTNy?=
 =?utf-8?B?UHkrNnYvM09IU0tBUDVDYm1wTUR4YUZaN0tlSngwKzZwRUpYaUdDKzZTNjZ2?=
 =?utf-8?B?RG1BK1NnbExtM1paUjRDaGVWYS9vdEFUbDI0bVpRSmpKaC9VNnplVk1vSzNK?=
 =?utf-8?B?ZDd1SHJFUCs3N3F0ek1XNHg5Ti8vRzlvNlNnaytnT2x6V29DY3NxeXUzcmJ1?=
 =?utf-8?B?MHJqZWlHVzV2bElPS29nOGxUbnd6ZWxMOWxBdDlJTXNSelUwMXVKaUJrbWFD?=
 =?utf-8?B?MkNROGFRYWJTVWVTakIzQldRbW1OMXdLdWhpTHAvVTUwOWwxTm91cm5mbnhD?=
 =?utf-8?B?YXpkQU5kaHpOUFdqNk96bFFZUE5qc3JmN0ZqQzZ0VEdVZ1k3VktRUFBmSTE4?=
 =?utf-8?B?bGNOTStLMjZLNFVYMUI2MzU3bGwybjZLb3RYVWhNTFlveWJkOStTMEdnQkd6?=
 =?utf-8?B?VVlCY1lFRjFVUHYrZU9SUkFJSkpwN2o4dE5UaS92Q202ZU5xd1VJR3FCN2Y5?=
 =?utf-8?B?dlp6UmtsSDVxTEJaVWx0ZFdPSU1UZlJsM3VtV3loTkJhc2p3WmpHVzdTb1BW?=
 =?utf-8?B?TzBVdW9adFdTTG5PRzJ0VE5lWkl5L1JwcjBnV1hTYUtJNXZOL0p5cHJlOGoz?=
 =?utf-8?B?dUs3TVI3aWlyRVJmTk9IZUl2My85V2h0cWRtNFNUdDhGWDUyZGxIM1lPU1ps?=
 =?utf-8?B?dEVhSWloazBUVFR4Zm9zVmNyeWFyV1RaRzZOMThEMFcvMlZab2JYR1FkWVFJ?=
 =?utf-8?B?SXg4L0dxSWFIWUJTM3VTaGowR0ZwY0NoUTZLUHBWYWM5UHNZZEh4VFU1RXI3?=
 =?utf-8?B?bzg0YlpGV3dwVUd6Y1Q2U3pBVWs2Wjc0aTk3d1lNZ2hMcjd0WTF3TzFibFRv?=
 =?utf-8?B?MVdxQmNzWWREYXRtWDVOVW1Qck9Fb0FMdVNXdlIzN1dBYVA4L3FNMENVSThU?=
 =?utf-8?B?OEt1Uk55b2d1Qm1VakVFclpSTytRRFkrUnd3Q3BBcVFCYjI3U2ZZV2tyZFBI?=
 =?utf-8?B?K3JueTg3c244eUtTdE5BbVN3OHJHVVB3bEtFbTdlSVR0V0dHcWN4dkxwb2RL?=
 =?utf-8?B?MDJzODNLTDJiaERzSHNpRERXdEtTeUZCcDl5N21CdDAzY1JXZ2lKWS9EanpN?=
 =?utf-8?B?SXljN0ZwNGlnUU9CMWVNeVhldVlVdG9jR3VWV2gyQkRyMkQraVZIaXY0WUpl?=
 =?utf-8?B?WE1xUjZhNGJ0KzFDODhZMDlzRnlwaVpRU1QrKzMxaWc2TzRadmlPVEJxYXB3?=
 =?utf-8?B?b0w2SFFXbE9kVngvZ0NzRmRtTnVuQ1hRelVGdi96akl6MHZ1VlN3RC9Ha0hE?=
 =?utf-8?B?TXcyMHU0ZE5FRE5HNDhYU1dNck94MmxVZis0SmhteTlQVTVnUHpMajVhQVdB?=
 =?utf-8?B?MnUwMWE3cG9Fc3czcUE2REpjc0dNVzQzVGF3amNueGhPTC9Uei9uUkx5cjUr?=
 =?utf-8?B?UUsxUDM5aXp2cTEvb3BZbHduZGIwLzR3cXVBTE14MElhZlRKR1dVaFpyVENN?=
 =?utf-8?B?WWFYbVNFRGlzTXdmck9zV1hXbnVQRDhCenU3QjBCeEtGRWhUbnBUR2J6eEdr?=
 =?utf-8?B?blRWMnJJbEhva2szVkQvWUh0blAvd2NUak9uaVZQV3JIbFlkMnkzN0tWMWpr?=
 =?utf-8?B?a29KN0tmMUFmcmE3SkJGT2JtNkV4NVFHMVJ3eDlVUGZzS3BKTjhINjdHamEz?=
 =?utf-8?B?ZDNCcXRRZTdRSWMwQURrYmFQb3NuTHRvWkxPZXhFbFlBUFRSZ0N5RC9DQnZm?=
 =?utf-8?B?blBWNlptMVNLY1plZVc1SVhMeXBLQ0NybUNHZTBzQ3F4TVZMOXZhZm9iYlJy?=
 =?utf-8?Q?scUwMrsLJRL1LR0E=3D?=
X-Exchange-RoutingPolicyChecked: Uv5NcD/5QWDV6QqrXki3CSyFs2K4S5l5ujTXbekm/1G91Fq4HBhzxA0DS6rg4E3xAoF1y6h7TMm6W82GsHBDk9q32Zwa7cfwF2LudzRjClkaWLgrOnAqL91aWg/VwyiPn/bkV1fB4IITysJ6F4ZBQqrps/70NNmWaMdAbEouOdjCSdUF2pBWykY2ZI2FtnzC3J7JaEFCo5vLFynZOgJqsxlN7x5kNv40bL1JrbiOtT8k4FOJPFEH3ES14qqnqqf4typXwAirM46RbNY7w/RPzv0qj/ccSxHMZoOIIZUR2ZjbCcQwrjVF3Jhe8ohQYpo9RAmAyGFJrx/snJ1+HMGrkA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eb4550b-e5ab-4dbc-8b6c-08df50ad4bc5
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:48:54.1898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FihO/kUQNHiyB/7KjjdIlY4J/A/ha6ixAYPp89Staf+8/pTX9eq/4FLl2QhqkAen6FVnIwcx25L0ouhlDgNa7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR11MB8821
X-OriginatorOrg: intel.com

On 26/11/2026 01:04, Yixun Lan wrote:
> From: Long Wan <long.wan@linux.spacemit.com>
> 
> Instead of setting the TX delay code via hardcoded parameter, configuring
> it via device tree property, which make it able to adapt according to
> board specific tuning requirement.
> 
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-k1.c | 21 +++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 37b0911e7cf2..ee613e1417fa 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -97,6 +97,7 @@ struct spacemit_sdhci_host {
>  	struct pinctrl *pinctrl;
>  	struct pinctrl_state *pinctrl_default;
>  	struct pinctrl_state *pinctrl_uhs;
> +	u8 tx_delaycode;
>  };
>  
>  /* All helper functions will update clr/set while preserve rest bits */
> @@ -278,12 +279,15 @@ static int spacemit_sdhci_execute_tuning(struct sdhci_host *host, u32 opcode)
>  		return 0;
>  
>  	if (mmc->caps2 & MMC_CAP2_NO_MMC) {
> +		struct spacemit_sdhci_host *sdhst;
> +
> +		sdhst = sdhci_pltfm_priv(sdhci_priv(host));
>  		spacemit_sdhci_set_tx_dline_reg(host, SPACEMIT_TX_TUNING_DLINE_REG);
> -		spacemit_sdhci_set_tx_delay(host, SPACEMIT_TX_TUNING_DELAYCODE);
> +		spacemit_sdhci_set_tx_delay(host, sdhst->tx_delaycode);
>  		spacemit_sdhci_tx_tuning_prepare(host);
>  
>  		dev_dbg(mmc_dev(host->mmc), "TX tuning: dline_reg=%d, delaycode=%d\n",
> -			SPACEMIT_TX_TUNING_DLINE_REG, SPACEMIT_TX_TUNING_DELAYCODE);
> +			SPACEMIT_TX_TUNING_DLINE_REG, sdhst->tx_delaycode);
>  	}
>  
>  	spacemit_sdhci_prepare_tuning(host);
> @@ -491,6 +495,17 @@ static inline void spacemit_sdhci_get_pins(struct device *dev,
>  		sdhst->pinctrl_default, sdhst->pinctrl_uhs);
>  }
>  
> +static void spacemit_sdhci_get_tuning_params(struct device *dev,
> +					     struct sdhci_pltfm_host *pltfm_host)
> +{
> +	struct spacemit_sdhci_host *sdhst = sdhci_pltfm_priv(pltfm_host);
> +
> +	sdhst->tx_delaycode = SPACEMIT_TX_TUNING_DELAYCODE;
> +
> +	/* Override if valid from DT property */
> +	device_property_read_u8(dev, "spacemit,tx-delay", &sdhst->tx_delaycode);
> +}
> +
>  static const struct sdhci_ops spacemit_sdhci_ops = {
>  	.get_max_clock		= spacemit_sdhci_clk_get_max_clock,
>  	.reset			= spacemit_sdhci_reset,
> @@ -566,6 +581,8 @@ static int spacemit_sdhci_probe(struct platform_device *pdev)
>  
>  	spacemit_sdhci_get_pins(dev, pltfm_host);
>  
> +	spacemit_sdhci_get_tuning_params(dev, pltfm_host);
> +
>  	host->mmc_host_ops.start_signal_voltage_switch = spacemit_sdhci_start_signal_voltage_switch;
>  
>  	ret = spacemit_sdhci_get_clocks(dev, pltfm_host);
> 

