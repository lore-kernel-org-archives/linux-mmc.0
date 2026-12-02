Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796201408;
	b=G2fAir9gtQbU/V1CpW+BFe7k2q/68z5w2js3uPF1x2L79FZokb/QDkohzxcWiFC2OgCx
	 Me3ri6psuLc1DMUV5edCqYuda39D7D3NC3KFrJ1q8vwVBdyVtNZ1t6wiIZSqVETDpsP00
	 hSZnViz+/rho15pUxPjOuLdxi6wOPy9lK+G6iB7yxFKHY+E6R0Q0qhSCCV8vtaKdkx1Iy
	 ayAS3spS1lYYslyMFcfdyEN+xplJG0NCBQdla6h3Y7+IIiLqehsTNf3j16V40CBWGROJY
	 VVdN0YelseD6tGDU98IyYicluttrdeBR8+9WFWXOZ/6iGOjp3ZjAN4QM/I0EUebgC2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201408;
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
	bh=jEYaUuyAOEyxS902tjIBdH/HmZPpwjP5Rip/GiG0w4w=;
	b=33FIxZeh/eI2bu/27Tyxjy8m/7QSOhj+aNGypHDZHaVPgXtbwFvpTw4zsjoM0HA7eZY3
	 BP4w9Qwo8JzMFaL0/zAzCqOn8KxvcETdrWZ27mbTjR6mSKzhhQ8pgPFBS8kwaoBkMH6c3
	 IRIfbSuoQNZNc8bAcRk6mvUX4TTQOdvzv/f2RYlKZUnCgeB2mN6uE+/JTFZ9nOsi5Bjxb
	 OS/Sh9lHHUgW61M/vJVkQSOahLk1nF+UJQhUum9DzUEh0pp6oHJ9hDRDxaLWMmQkh1wGR
	 Sp6oHpxrHmfZWFGzkrHEeFjnD7qa5kZzQv8a41Gmn1MSTAV4rOPTr/hUsCbesOWko+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TnTuRW7U;
	arc=fail smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96094606A334;
	Wed,  2 Dec 2026 08:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96094606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TnTuRW7U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796201400; x=1827737400;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jEYaUuyAOEyxS902tjIBdH/HmZPpwjP5Rip/GiG0w4w=;
  b=TnTuRW7ULJnjWiiiH4naJq486RScyMOOuht2mDUPLYmY+x89qcufGX6Y
   7erQ77gJ7OHuUOEe++OyuAaRhODD/OeY8NWYoLvNr2CEvgEnNzcVDXpHj
   1k8F7vRk+fQhabXO2PWV58KpCmcBzxFALYIIXRLD6juVoI0FGimm667NT
   CRv7t3uSJeek+LdoCvifImJAy/FU64OdcjzFSSVItD16RsBMtTn5ZjKq4
   oDewfm3kisksG42vrKT7TOXGM9NJFICx4gbGG/c449HXJKX9pM4q0/HLy
   lJnlOzdiUF83MFlRG49fUAdxQRc9rQXl9qV9VnHd1ASbme92VkdGmXqEW
   Q==;
X-CSE-ConnectionGUID: 91F79Jz4REGwitTDalAc0Q==
X-CSE-MsgGUID: CBG3WrhwTmuhFQNJ9dv2Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4970297"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4970297"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:49:59 -0800
X-CSE-ConnectionGUID: N8isHRMLQheteVj1OD2vdQ==
X-CSE-MsgGUID: 0aKXxuGKSI+OfVPHJgj51A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13464669"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:49:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:49:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 00:49:58 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:49:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yNT8TtO37M5L+FsiJkgVYWg5YlJ7PFONLZdCB0N1yALTjQnQ/yFRajThDaSaP0vd9LXqcsPSpnbfRAsUOY85qUeM6FcImKjVLgda7QYTYuFNmCCWemptp7BRBsDs4/Rm7hDqYc/JJCltcgKvV30cQiuQRPRb8PfX0S8CgLJHJDcDe1wLv6SU0sGFKw3zNhcaCXXIIOnWc2Y6wN+I7K2Zt2KdR0eyzaJ2HBm3LsASXTEjCY0hmfxZh4FxlLjw4wFgD/lrzIRpBCSWzYhXHD0NsSClTK6pl19e/ic42rqDkNlwxtdk02luzdn62Q7oQ7FrMlKxqHAKEhiKlYd+UX+wyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jEYaUuyAOEyxS902tjIBdH/HmZPpwjP5Rip/GiG0w4w=;
 b=BO+cio+acYt5VFwV82wkJ6D4B3935lqgamxw6pqNBRu3EPN5KiaIhpuqkXgwOQ3xXXOyzBRcsQwMTqCHXijC6K/YBPw3c7n7UZ8rrFXhK1JgvaSLPPtlhXIJn5ELjzt2cjA/oXugO7EtHBoCXJ0mCoeF6YNRTeDiKOUIrGrYkIoUEFtn2MD80ZzulJKWvTWlcvLx2LdkpwlWbunqormEiJDa+JXm51kl2Hiz6X2aCzfxWZMy1JGMnocrRec7IqlCnfs98gpxf+PJROtv+IcJqk890xVMpPe5a2qzHirNcm7PYPwn6JxLvO0oYSubqDxwWtDZqKsWA+CjrlZRUXU/sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7215.namprd11.prod.outlook.com (2603:10b6:8:13a::13)
 by SA1PR11MB8375.namprd11.prod.outlook.com (2603:10b6:806:38b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:49:51 +0000
Received: from DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7]) by DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:49:50 +0000
Message-ID: <a360d18e-ecf6-4612-a662-61c3366732fb@intel.com>
Date: Wed, 2 Dec 2026 10:49:38 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/13] mmc: sdhci-brcmstb: Handle absent optional
 sdio_freq clock in probe
To: Lee Jones <lee@kernel.org>, Kamal Dasu <kamal.dasu@broadcom.com>, "Al
 Cooper" <alcooperx@gmail.com>, Broadcom internal kernel review list
	<bcm-kernel-feedback-list@broadcom.com>, Ulf Hansson <ulfh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	<linux-mmc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
CC: <stable@vger.kernel.org>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-14-lee@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261123191703.179283-14-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU6P191CA0060.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53e::10) To CH3PR11MB7202.namprd11.prod.outlook.com
 (2603:10b6:610:142::18)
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7215:EE_|SA1PR11MB8375:EE_
X-MS-Office365-Filtering-Correlation-Id: cdf82a62-a3e8-4c55-b0c9-08df50513923
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|261009223027099003|261021123027099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: NlDfzeKAA7PHh+nHCSfDkxJp32Ay4Uy911PPvwJ36XdrmwCjkqVY0x6BPyhKqwAyu8RsUH3dA7q8fHuM/Iiif17yJRMFhH8o7IvcMGoAsaAavaejfK+ymGrFbta8IPAfznAYXz03wt39pInL6DHbt7TLChof/yOz2Phl/isVkP8K4/mQ6d4OPGFvDmHQU4n756EfFhhuFDB8UVUbMUj7e4OmTOT8N2wu97Uy4DsMRMYQzktQDgQsafMDNoQBWJtnCFROiOK5vC9nwhv59oqQ/W1c1tVsY/kZrUphYF8xvDkwLisAnzhRytUaee0rwBztYEx0A7Vdbl3FOsevQ9dL8ddEzDD1gcNrO4rIQVb9DGtC7Vbbfoj5BXgHe95LM+ekeCh1NSJkEI781NQgreUXOYcvLM119A4hc934ybjDTY39dbovH9wBQB/r9JYFM3fgxOXqTXSMXofxSaDEaP1989qUvaCXOcAqb55/n8hS9HHhWSs1ayjOQnY19xHJ6tkuWbu5qkji3zzENRTc7qVX+Pp5p4C8DWRI4gUk3OBABlIqvxNpIrYCASuI0+YcizHnnhvuSe/8EsvbXYVQL3TD9qwvcFx+2cEuqaoRIroJTK8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7215.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0ZvMmY2MXNMQzcyc1pLU3QzVkdnbllxWnNubFRiZ2ozeVVBRXE4QlBrVjMz?=
 =?utf-8?B?eUw0ZGhoUmN6Z2tKUlVCNDloVk9wZENKdStVdjMxbzNhSklXK2FqVmpmOVBh?=
 =?utf-8?B?VWQxeWNDN1hwTWszdDR2d2M2SW15MWJhUEllK2VIbC9TUUhWWjZRVmY3dWM5?=
 =?utf-8?B?WWpCNG82T0tYeHZ3dFRyRU00eDJZQW5aaGtyN2hXMkJrTDFGelJJWlZtb2Z3?=
 =?utf-8?B?M21HN3QvTGNJaVNIemc0bW53R0hIZ1VFQ0FwWWdtMXMyMXJMTXFSd3M3WW5N?=
 =?utf-8?B?Q1pSUnNmcG0xbHBHWHB3ZW0rODRVb05LZ3BxNkowVU04elRaMERlTy84YWdX?=
 =?utf-8?B?eTNNNzJXdE9ha0FNWGdDOFZVTk1kNlUvY2Q5WGsya0F5MzNPWWFQa3NiWEx5?=
 =?utf-8?B?Z1NEK2xEc1lQVlJkbW8ycjY0bWFzc29Vcnptek9YaE00emlCaTFFT0N4N1Fy?=
 =?utf-8?B?RnlsRjUzSThnS2FpWXhXRHAzNVpDUFRlc281TnZTYTRzZUdXVzRMSllZTHRt?=
 =?utf-8?B?YlQ5ZkhYL2gyZ3d3QkphNHNYVGEvbjlzUDZ4ZlEzNTBqcE5TaFlQaHlQTTFL?=
 =?utf-8?B?Mzhlb2pvdUZRNXVEdkF5dHltNGEyT1EyU2tYWkhkNmREaFYrSFZIYmY5N3NN?=
 =?utf-8?B?aHhTUzFwQVB2b1VZWnpIdFdOSzZjaFNnaXFzY0FWZjdLSHJtYmVvSHlVanIx?=
 =?utf-8?B?L1JDU29aMkc4Z0pyNW5YaHhLMm8wVDJSNFRyeElPTGgxNDgyUVhaalJCT0Yy?=
 =?utf-8?B?MVRpbUthUGxiS1NPcGFkQi9LWVhBYU5FM3phWS9PTEpsR20vVUNLREJyM3Nw?=
 =?utf-8?B?UmszTEE5R1JvNGFBdHYxNDRTelVJM0pTRWJuclFUOEhwRzViZGhVYnJQdzVH?=
 =?utf-8?B?YTJZU2FMdVM3Nit6YnhUQzBib2Z2ZVM5MVB2K2JudWVKWElhc2VDOGNUNmVI?=
 =?utf-8?B?WGJlTmhlRVg1NlgwRmc1T2VzSStrVnR1bC91UTNueDA3QS9mVi9YVGFTQ2NQ?=
 =?utf-8?B?a2FPSzJHZE0wS1RBMDFLVXJDa2g5TGY0SE5qaVRrZ1NyUmJHSk9hYWV1MEk3?=
 =?utf-8?B?ZTVsbjRDRlllb3NYR0tNZ2tQaTQvN1UzOFlrT2hzckpkRTVPL0YvTjk2UGJu?=
 =?utf-8?B?R3lJRitFU1lEcWF6aFlNUEdGeHpNZnlOUmNqUEJvdHJIMTY1MkpDRkFxNnZB?=
 =?utf-8?B?Slp2L0NNOFE2YlRYRW13ZVhHeUM2Q1ZvZ084VXlRMjlVbDFJeUxwVEliakxs?=
 =?utf-8?B?K0xCRmhyZWUxR1F0b3VsUnZtaW9JMzVOSUl6eTVkeVdnckQ3OG5HZTVPMlpB?=
 =?utf-8?B?Nm04KzFUazhyNERnM0NSc0ovZ3cxY2NldnNWR21OOHlObXoxRVFQUDVCbEQr?=
 =?utf-8?B?ckprb2FZT3ZOY2hkT3VOOVZPNURNNnh0cnZGM1liMW1JQkNBQlROMEZxaUJq?=
 =?utf-8?B?SFFZRWtPOUdXa2tBTUphNjJMcE1kVm9oS0MxOXFLL3NrbHExNFg2emFRTS9H?=
 =?utf-8?B?Tm5YcmUzQUVmellUczh4bTMvZEJoNDJxWUdGLy9QV1MzanZYMWFtaXhHMEFy?=
 =?utf-8?B?SXliZmJEZGNOZll1K3RZZGI0RXZiUm5qUDlmdVdHd1grQnJRVzRSTmpZSzZ0?=
 =?utf-8?B?T1hhVXVrN3FxM3R1d3N5OXM1d3owc3NITXJlVVJUdDhNR3J6UDgvMG9qLzdz?=
 =?utf-8?B?bnBaMnRlVG1vRGNseU94d29UeWFPK3g3VE4vT0J6WHNjancxaTNWV056THRF?=
 =?utf-8?B?Rk1LOUsvVWZkckRQL0VVNWoxd010dFR2UjVsNVZ3L3pNdnIyQllvYnNyTkd3?=
 =?utf-8?B?eUVKd004SEVzREZobUJ5N09ueUtuSFdqU0llNFBhOUxNRUJ4b0hnSlFBNUtD?=
 =?utf-8?B?YjluN3lIWWxXbVlWcUpiNVJJRU9oOW5TUzJWWitjZDhKQ2VFOExSdk1ub0h5?=
 =?utf-8?B?SGg5d1hXd2VIVUZCMURZVnNmRk12cEZ0c3ljZEJZck1WNW91dTVyTGxNWTho?=
 =?utf-8?B?WGkwcXlnUXhYVVJqQVRIWnVKZXFrSU1kT1hjcUhsSnZJOWtPcnV3K2FBKzBZ?=
 =?utf-8?B?ZmtzNnBuNVpaQmdHSE5tOXJlSGN1endEZkF1Y2krcUJYbkdxWGNpTlFlOGVM?=
 =?utf-8?B?by90bzE0bEp6QjFBdjhPYUU0K3hRMGlnL2JHbmNaSUZIWUw1cVc2NUFIQ29m?=
 =?utf-8?B?VXZRMEt4MjFyZjRteTN6S1NBOVdpbGhoQ2IvN0RKam9RMk9iYzZWMVZxSStN?=
 =?utf-8?B?L3A3OHZoMENsNkgrM09oUjFhTlRQOGFmclV3aTJIYTA3NWJRN0Q4TGFJLy9S?=
 =?utf-8?B?TnlhSFU0YUQ2Z0J1c0VhdEdWQTZKWUZFNjg1RVQ1MHFSQmF2SmlpM2YvVG0z?=
 =?utf-8?Q?1TwD4ozu6f+qYTzE=3D?=
X-Exchange-RoutingPolicyChecked: Hj42VxAlROBhQeHVcMAy3SfbBTJQQcrv7EhisfnApWv28FhWGLHy7wXY/i+hY/173URRsl0Cn39mLvgGDqTjV45g+tHyOSVInaKMPphqRrbAqj7ECj2pC5bKNmYtBzdKtrqFIir03DdHlJitgE1Y3WXUhr36TI9zixcbgEt37juaG74nv6njxjXBBgKuOJFSjEZ5S1m4/Ypnyg7bQZ8DBHgmUvZfLF/G/vD9gYNsZWvPscIcCh0lzgCAQQ62aR52ejNqujw2SirYQda7e70bihue8XU5fSm/xXT0PjWzy3Q5keIGE3mocEORYqj6DcKRB3upYtQPt//TyabEiWbpJg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cdf82a62-a3e8-4c55-b0c9-08df50513923
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7202.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:49:49.9485
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S16iWNMJgAZkQzedYohglTyos7XL3zchUi7cyCqeCY8UeKZTFbyXzNkSY/txUVpwElrIPCs2m5TO5eBhROzwZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8375
X-OriginatorOrg: intel.com

On 23/11/2026 21:15, Lee Jones wrote:
> Standard MMC Device Tree nodes may specify "clock-frequency" on SoCs
> that do not provide the optional 72116B0 "sdio_freq" clock, in which
> case devm_clk_get_optional() legitimately returns NULL.  However,
> sdhci_brcmstb_probe() only checks IS_ERR(base_clk): when base_clk is
> NULL, clk_get_rate(base_clk) evaluates to 0 and overwrites
> SDHCI_CLOCK_V3_BASE_MASK in host->caps with 0 MHz while leaving
> priv->base_freq_hz non-zero for system resume.
> 
> Check IS_ERR_OR_NULL(base_clk) and clear priv->base_freq_hz on the
> fallback path before jumping to add_host.
> 
> Fixes: 97904a59855c ("mmc: sdhci-brcmstb: Add ability to increase max clock rate for 72116b0")
> Closes: https://sashiko.dev/#/bug/linux-88799a75-1ece-4f9d-bdab-eeb713627ab2
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-brcmstb.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
> index db857f2273e2..976cddb2ca9e 100644
> --- a/drivers/mmc/host/sdhci-brcmstb.c
> +++ b/drivers/mmc/host/sdhci-brcmstb.c
> @@ -585,8 +585,10 @@ static int sdhci_brcmstb_probe(struct platform_device *pdev)
>  		goto add_host;
>  
>  	base_clk = devm_clk_get_optional(&pdev->dev, "sdio_freq");
> -	if (IS_ERR(base_clk)) {
> -		dev_warn(&pdev->dev, "Clock for \"sdio_freq\" not found\n");
> +	if (IS_ERR_OR_NULL(base_clk)) {
> +		if (IS_ERR(base_clk))
> +			dev_warn(&pdev->dev, "Clock for \"sdio_freq\" not found\n");
> +		priv->base_freq_hz = 0;
>  		goto add_host;
>  	}
>  

