Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197834;
	b=yd+x6TRvXNvoawfrshtu4as+rDc+ujFPr8rW5Acyi/iZ8tUfWzOnWBqyZLX6Sy71GamU
	 RrrAyHs9dirj/ZifB+sO0w51k3pJVGmk278mrLdAnwzZAWg3zZC1pGQekgCIIPYwqu9JZ
	 LY4IVZaEhEbNInyyyD8GFwXAxfGj4iMyoWSOwG9/NSMYXXg1v0d8asHm7v4VP9gaIuSk0
	 A2ydCZckqq3JzU93GXJw066FGQrWbu8p25KYcwIEmSsyMJVVM4KS6Z36cOMd2HQzQWGxH
	 Dl9voXCTqsRuYtZeu+W/ctFVV6XuoaR6hbogWV/ntzSE3Zsh1pG81H9e/uh5KIpJXFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=WIS9sHTZGgKHiJ9F4lvsYEI7FXo5C16hoSXzs2dpXNU=;
	b=FgNpnxBANQRQ5M8LlUmyDoDDEbbe2PZ6w+v0rOeyDFP2TQkW1wopEBGsfLZ9Ss3GP9H4
	 86BK1GLvqi+F4RHEpwPtKQElBplyENMmxPpB2dxnDkdJU3F+rxMbRLFgRkurjB7MgD3ee
	 Od/vGlddQJg2a/gf6bMKih3qCPeggAwzZwQyLRZwJojVP3FbHg/P96B2TKQyt2MS3b+qr
	 jNa7oTl5pPmGyZtwL3/Mo2+b5UJmBf1v+zSupxt3NwPdImhH1lc+vLoADzHOfewDPyOJU
	 P6N3XWTbrD15Ner3j6qkz3iv9pADFSKaO83uvOlSJgdICvThvrl2QubT1UWmbu+Lj/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNcfqpGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F53606A31A;
	Wed,  2 Dec 2026 07:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bNcfqpGd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796197832; x=1827733832;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=WIS9sHTZGgKHiJ9F4lvsYEI7FXo5C16hoSXzs2dpXNU=;
  b=bNcfqpGdQ0cr6sRR//VR/+urhcU0DnbiAa0G5Jv3xhGaW/B+xJHV0ytn
   rkhFB8lNGG0G1bgGydLiXQ6I3gtr5R+CXwybykRDyahJDY+4Y5QpQuTmV
   kcjMhDMm78zMCjDuMpApJchGy4n6uDrRM4Op0NlxgrXvee3J5IGo199KK
   +kqNU6HSwG2LkCrpKfokLE8woWc9jXc9z/cxZth738KAvO9JUQ2IciQ/Q
   Awv2/wzcSUHc67vjHrFQW5ZxrrFV+j+0jeMHFF4vyMUcmG3ZATbpnO1gc
   YyGFIILWFnhzBHHAgFo9pcsa5LLgDx/Qcgs6WKVo4+8zudunbxrIGNa7w
   g==;
X-CSE-ConnectionGUID: nZbMK6pRT/KnPYcWBEfldg==
X-CSE-MsgGUID: 08DQs9ZDRYuHipv2SiycHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5011004"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5011004"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:50:32 -0800
X-CSE-ConnectionGUID: vaOXPp0aRMap+QD8KndiDA==
X-CSE-MsgGUID: S1QxSJ76RIyjWHH8enLyQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13418569"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:50:32 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 23:50:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 23:50:30 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.20) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 23:50:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YlsY/sfiiWx+FbgVxe8yHCfW63lWAkGl+CqdnJxIE769skGje61tvF0Lwqtr4zj0Pof7BslXt69tK7Pd7acrBelCinIacj5wk84TVvwQG74t0E2v+48wBGJrBb/biVgKmzGJi9QJhY5xUJHb1L13JlyhOXm5m/WBxeZXHiDx0MVOyxwHp4hc35/QZQrnqBZcIh7Ee9f+8LJt8y0Bjuu9TaJAMaSsZK1bND5tYJJCGKjgGwRjcsrR+/uDL8ub5thMAy9NU7iogiwVY9mITE0R+vaXjw75cLvwDS3SLqYou6g+3c1xJi6ZHKy994PmuCiGQLXNgCfQrmoVltm9/AWEjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WIS9sHTZGgKHiJ9F4lvsYEI7FXo5C16hoSXzs2dpXNU=;
 b=noISM/W2Ht+bHktt9+fzmpCEOFDk7UtvKuUERQ/FNirR06Ai9zM8PtZoOnDkT9VdEw7+9uN07BqBNfdXI7H0BAR14vn8nvLv5j5hTh2WpHQLDe4J0+lZrmIWq4e7O87/KwjRJ2AAxpzgZg6kVnEMTUHj/w/tuqfFWolHUsZXKq2B4khIn3VPqAeteKinrPWCGeH7k+Mafb+1QM5YqmKwL8q+cQe0LSLhFvmR3cOQZK9af/bhGRg+DLGlGQrmTzj4WU2UifmGOO9fqtWgDKemKByKyUyeHLv6qKDKCA6SIvfEQCWklfqM7/TS/GPbxfXWKnwCaIkaEmKw2KrtCNEcnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7215.namprd11.prod.outlook.com (2603:10b6:8:13a::13)
 by CH3PR11MB021866.namprd11.prod.outlook.com (2603:10b6:610:365::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:50:24 +0000
Received: from DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7]) by DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:50:24 +0000
Message-ID: <b8fc0b50-1e74-4eed-9899-90d6a49d1d03@intel.com>
Date: Wed, 2 Dec 2026 09:50:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] mmc: sdhci-cadence: abort failed tuning command on
 SD6HC
To: <tze.yee.ng@altera.com>, Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
	<linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, Ulf Hansson
	<ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-1-95a94a0aaaf3@altera.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261119-sd_cadence_ddr50_v3-v4-1-95a94a0aaaf3@altera.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB7PR05CA0088.eurprd05.prod.outlook.com
 (2603:10a6:10:36::21) To DS0PR11MB7215.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7215:EE_|CH3PR11MB021866:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f34d92a-20a7-4dc9-6f46-08df5048ebfd
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|10067099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 827iKKAAqw+DFkE6R6W4fnzGmSpnwW+MjWd/lmnIAhw8PZiLdEfiWN1BEbd5W/JBeKAet6nOQAtem2tDE8wy0sT+nNfrGNql1oiTlzI91vE3W+IqpJnrIc6kNiLiqLvFCoTIVTD3po2EiyyoIdKW7mLHPLBBDaM58rOY6uJJDR4x6Amr7otcOr+xax1V3/mM5ouCwJRUHXqB3pUpWTS42Kx+BF+xHVJN1Fzrm4zJWGB0OLKsvByHO6TpnoeLwNwWF2P2usawhoye1dv4JSIlqQOxzdCDX6cmrxjO/iCACuPfFR8RI1Bu5VPiEtlcf7DfqoNw/OYIH3ZRhKrp8W1WeblwEgxK+kZkgF3NFE1S0g0HZq2Syq3Bma4tCi0ZhM3L8htQRvz9SP1zhXj4QIRjVDiZDEJGbUgeBhROv74MXLJjAw820d7N2vGvXgN4mAM3CW7Et/NWKfpJAcVwh5MoFE9VpbQTEBKfn3qx84R6dGIhxwRHq8+mbAZCw52bSDuG6umTynETwdXxDNOd/ofHQUBpaegKnODgLteGqeVbjOzxpewA0QXY+fPxr6sTDUhbgoVp5W8ZOffBKP2rmTFV7HXWE89mJgNkJSzGd5JaUCBhnBsCkoRUfZxicWvlaBsY9mXcyfrcb9Y/oQmPPKBqcwRvFv1RJT6qDpFbR717Em0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7215.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R215SjBPMEtCT2J3VEpUN1ZXbXBYT2JuOW9nSHVkM1BVc2VMdWgvUDNFYmVG?=
 =?utf-8?B?dmxXQWdkNFBsaStJUVZuWVBwaGxKaTMzdG9HenVMSDJibkNTaklOaWU5eEM0?=
 =?utf-8?B?V0xxSWl3ZXVEVXE4S21TZE1wUXR6VVVUM1JyNllEY2l1dENXZUxjMzgzZS81?=
 =?utf-8?B?ZWYxQTNxcDd0TTNVdU52R2NJTEN4WFQ2RmZCSE1zYm8rUXFoMTJkdk05V2tB?=
 =?utf-8?B?UjF1VktsZS8yenVXWGxkWU1wcUh5T1NxOHZ5Y1YvRnpRSFllVDVQNW5ueU9l?=
 =?utf-8?B?bmI3dy9DQU9xT1pOcDlhRjJmUWN5Vy9ibGJudkYwYWFaZ2pxWnZKWXBPYnJE?=
 =?utf-8?B?T3pHd1NlRExPRngyUkFydzl4eHV4b1dsV3lzMlVvbllIOFlXVVZldmxIcWxQ?=
 =?utf-8?B?VlR0bCtVcUhjVUFxWXpRMzBtamxrdG5SNWluYUVBN3RqZjlSVk9JQ251N2tQ?=
 =?utf-8?B?YUNoMWpSL3E4alNLQmtVb2ovV29DS1lrTnJKMGtPT2RXTnRxM2Z5SUtoMENT?=
 =?utf-8?B?RzF2ZnYwZG45Nks2Z0gxNmcvZkluQ256WDVPVHpvTERGbDZ1akdGZ3Jlcllh?=
 =?utf-8?B?STJpbFA4Sjd3aXU0MHJZaUZvNGJhcGUyOVBhTHlad05FdnRpT24xZ3kzbkxi?=
 =?utf-8?B?RWRDSUtBWlJUYVFzTUplRE5DQnpMcEdlV1RvcEZnejRrSkV6Q3UzYUFHdEtR?=
 =?utf-8?B?QmJ0b1ZsUUo5dlJsM3BvTGJhUDRNSDZTbmV2UElGc3p6QnZxc1ZRb0drVHJ4?=
 =?utf-8?B?R2xWODdUbWIwOXFVaDhxOHV0YS9Fc2dEZGQzcGFiUE1xM1U2dnQ1b1YxYzRL?=
 =?utf-8?B?dHlhakdmV0dBREtFMktlYnVsK0Q0Y091TWJreFRJdnZxS2w0OEY4dFYvQnJ6?=
 =?utf-8?B?NUdEOEJndlNqVUU1MTRZbXFqUDBxeG1URENtMGE5NStvdXc0NmVRZjJicStH?=
 =?utf-8?B?KysyZy94QjlvdHlMMWJSUFloQ3A0RlRnTWlCYTRyNFcyZHlhRk1Id2x3YTRI?=
 =?utf-8?B?T1lVUzJPYlV0dkdLSFo4SnlOdEZuMzUyUGlkUXJka3FNc2dDZFhlWllOWUZQ?=
 =?utf-8?B?dkdlcU9HMjc2SlN2MXVLb1BPdmpBbEVta09KL05qbEw1OXRyWVRLWjlxVThE?=
 =?utf-8?B?SHNZTmYrMGV1bUY5VzF0MFNYbUExblMzb1B1QmVpNUJLdWl6VFMzcHBFb0Fy?=
 =?utf-8?B?STdlNUYzcE96eFdMb0hWQ1BJV0hiNXpQQU5SblZpVmhlL1FKci9SREIzSFpw?=
 =?utf-8?B?SlJxU3ltVXpTNVIxRXpuNDhVa1N6LzVIZ0EwS2luU21XRTVDNmxIRGxDZVB5?=
 =?utf-8?B?ajMzRHNqbk9ldmZzNlhMQkNqeElLZjFMZWhOZ0RZcnNDYnoza09rMUlpR1JI?=
 =?utf-8?B?UHNPUHpzUDBDZkNnNkRua1JRMEFpeHVSVTNyQVpKS0hydi8zTktSVHB1WHdk?=
 =?utf-8?B?RStMeEMrQ1dEUzBuNjVtNzdYNENpTlorVkoxS0J4WS9CUHZEeDU5Zk5GSVdQ?=
 =?utf-8?B?amQzRTZLaGVlRGdkZmZtTEc4bXI2b2JOMXN4b0NqT3VSNndVT3J2U3A4MDlC?=
 =?utf-8?B?c2xZdDNsMHhxVS9xRGlodWdsVFUycUt4SllKWW9Tc2IvVGRtUTk0dENUWVFa?=
 =?utf-8?B?SnducXpvMnpsSWRHTGxPK0lQbmZaNkFiT3lyK2JkaTdpTDNuR1VCMzA4MG5S?=
 =?utf-8?B?OEEwNW9DQVpOWG1IVG81NTFyNnBWMzhUWHlEdWFvdjBGU1dxbGlXcVNCS0Vq?=
 =?utf-8?B?YTlTZ3c0c1hiaFkraUdDd1pUV3VGOU9rRnQwYlpQc2pXV1o2VVJKbXZOcmw1?=
 =?utf-8?B?bk1aM3pIeEFWZzN4MmZiZDh2em8wVmJCUDRzNTAxblpIWXZ4V0JieDVIVDRj?=
 =?utf-8?B?VWFvZE5vcEJJKzR4a2U3eFlXaGVoRXdPak44MzY3SVBjOC8rTzlJODI4S3Vo?=
 =?utf-8?B?OW40UzQ4UFRITmpqTzAzVFJXZjU2VmRYK0cwUkVRVkExSTlPL2xKNGYxUDR5?=
 =?utf-8?B?QUI2Q2R5b1laRGpiRWY3Ti9JNkVlaHQ0RjMrYjhxbjc2S1NBRmxqakFCZDhO?=
 =?utf-8?B?MW9FMXpkM1N1RnNST0NkNjY4Nm9IN0Y5cmp5cG1reUFMMXFmTWY2VkFzcHk3?=
 =?utf-8?B?NlpTdkp3L202L21WclJtWjhYODlEK3VYbW1CRFhaZVMxTDRXRDNJNTd5alNX?=
 =?utf-8?B?cFRJU3JoaWpjRml1Z1ZwUDlPeUZFd3dXeDk2dVZmc3NHNisvQU4vWkk1NXQy?=
 =?utf-8?B?N09TSXBKd3pBVDVMOHZueG9OakQ5Y0pKb0hHaXRVRWVRMmYvTHZDNllRVFZD?=
 =?utf-8?B?YzEzdUgyYmVXSjFOM2VZZXp6MkVIR2M2UWhOSTlZeCt3QW9uV0M5bm9WMG96?=
 =?utf-8?Q?LLu0wGuqUp6PxVvo=3D?=
X-Exchange-RoutingPolicyChecked: GB2ZlKlB07W2OSZTH8Oq/72YnykkLo1je45Y9YFJOrGk27hiu75PUsbeiydNBgkHAtecBScdPv/M0d6f6gYIQo85xAcAIhabLaPBa/N971l0P3MNVjCj7oD9OJsjj77pHW5crRvYSVfzQcrCyTpjK3d38yFqYfHzNr8oCbxnZ/i4LaJqS8q/FaIuAqYChum2MULQZgn+Qhxp4ZTRpZVUjmAtVRS6Wae0kDwrADz6cOEtCCJV+itgAMsmO5HnHqdP5ys2oQoYbpyUreqrX5VzhYOOpeIba+qwA8FLkrUZfsdDfiNNS0rVzZ06aJWAuxrzKSKWVgYly4jrOCOVTCtFpw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f34d92a-20a7-4dc9-6f46-08df5048ebfd
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7215.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:50:24.0012
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W7SIlf3MBmg9KCD5hAOcupFQuDcW9aojlRC9v7dOaMwZXhLkpSRg/P8FyzJuIbFOhwVaqCE5lMhJyHg4RYsBmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB021866
X-OriginatorOrg: intel.com

On 19/11/2026 11:45, tze.yee.ng@altera.com wrote:
> From: Tze Yee Ng <tze.yee.ng@altera.com>
> 
> SD6HC uses a software tuning loop that calls mmc_send_tuning() for every
> tap but never aborts a command that fails. When a CMD21 fails with a
> command error the eMMC can remain in the Data state and reject the next
> command, so the CMD6 that mmc_select_hs400() issues right after tuning
> times out.
> 
> Request the command error from mmc_send_tuning() and, on a command
> error, abort the tuning command with mmc_send_abort_tuning(). This
> matches the generic sdhci tuning path. SD is unaffected because
> mmc_send_abort_tuning() only acts on the CMD21 tuning command and is a
> no-op for the SD CMD19 one.
> 
> sdhci_cdns_execute_tuning() is shared with SD4HC, so limit the abort to
> SD6HC (SDHCI_SPEC_420 and later); only SD6HC has been tested and SD4HC
> can opt in once validated.
> 
> Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

The comment could use a tweak - see below.  Nevertheless:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> Changes in v4:
> - Limited the abort to SD6HC (host->version >= SDHCI_SPEC_420)
>   because sdhci_cdns_execute_tuning() is shared with SD4HC, which has
>   not been tested; reworded the commit message accordingly. 
> - Added Tanmay's Reviewed-by.
> 
> Changes in v3:
> - New patch replacing the v2 1/4 PHY settle: abort the failed tuning
>   command (mmc_send_abort_tuning(), a no-op for SD) instead of masking
>   the post-tuning command timeout with a settle delay. (Tanmay Kathpalia)
> ---
>  drivers/mmc/host/sdhci-cadence-core.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-cadence-core.c b/drivers/mmc/host/sdhci-cadence-core.c
> index 745455743b01..5e5a74ca25ce 100644
> --- a/drivers/mmc/host/sdhci-cadence-core.c
> +++ b/drivers/mmc/host/sdhci-cadence-core.c
> @@ -330,9 +330,19 @@ static int sdhci_cdns_execute_tuning(struct sdhci_host *host, u32 opcode)
>  	}
>  
>  	for (i = 0; i < SDHCI_CDNS_MAX_TUNING_LOOP; i++) {
> +		int cmd_error = 0;
> +
>  		if (sdhci_cdns_set_tune_val(host, i) ||
> -		    mmc_send_tuning(host->mmc, opcode, NULL)) { /* bad */
> +		    mmc_send_tuning(host->mmc, opcode, &cmd_error)) { /* bad */
>  			cur_streak = 0;
> +			/*
> +			 * Abort a failed tuning command so an eMMC does not
> +			 * stay in the Data state and reject the next command.
> +			 * Restrict to SD6HC; the shared path also serves the
> +			 * untested SD4HC. A no-op for SD in any case.

"Restrict to SD6HC; the shared path also serves the untested SD4HC"
is AI generated and doesn't make sense.

"A no-op for SD in any case"
is not relevant

Could just be:

	"Restrict to SD6HC for now because it is untested with SD4HC"

but why not test SD4HC?

> +			 */
> +			if (cmd_error && host->version >= SDHCI_SPEC_420)
> +				mmc_send_abort_tuning(host->mmc, opcode);
>  		} else { /* good */
>  			cur_streak++;
>  			if (cur_streak > max_streak) {
> 

