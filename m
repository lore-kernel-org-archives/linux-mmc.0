Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199536;
	b=IjbAzr1Pwt+LeWjQmZUZFBVGyHWh7CqXAhRAKcsblWnQJ3PuSj29mqPEpUWrBXaS4PU9
	 3KTfeYY4jHaoGpL7x5TCxoLsNoUfVycR6S3n/nBRWBZg61w5BiTFl4iCWCE0pcJXT4UIH
	 Bahti51UCHeD0Ne1KG8PYc+CETfLjvEv29jpdBOCUruOhbLokEPmdMKbf1thH47jsrG8c
	 Iguwp09fF91RPxj46M2+QbNdIzT9XXBLzY5nd1PyBg/GSuOHnxjictgWf0c9g1pOoNCwM
	 dKWR74rExTNrV4V7Cv9vBS25JD+lzd21FDMzKC8Ynzn9Oeu6SXeA813VQPMV24M53qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199536;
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
	bh=jgQTUXKCvh6KYmPKDIvrLc5fRUuy/mnOu9Sox28BRr4=;
	b=XvB6KUVh/aYiHrE14p+0o4md0/31yu4dretHPeUCL3if3h8q/9gnzd1a+dS2lK6XZeeM
	 VRbW3jeOvLX7P06t4taXUL6a+FGVadIExFrkjXn4kBhQxgkXBwuDCswUJwWcMw64/Vqdg
	 ltyfVqQzePIfIqM/gE8rzXcioUdoDxGLOOauFVA3TeD8TMl1QEjbr/LS5ddJoMMwGVAbv
	 x+kW3ZUB8Vh6Qk+YyF5zUcchzGBGnUoq8+ugYF3ZqLcMpTVmnNuTsSuPaO9fC0Avtip3o
	 9iM/8g+34Bd8Fg+mf8YklcmDd67psEdlbbGPzgUVetyVOpRkp5WoeXucBLsMmXrIWpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5fmCQlG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D768606A322;
	Wed,  2 Dec 2026 08:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D768606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j5fmCQlG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796199536; x=1827735536;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jgQTUXKCvh6KYmPKDIvrLc5fRUuy/mnOu9Sox28BRr4=;
  b=j5fmCQlGsDQToRsVZa6E9f9gseHRTUtuFxoPMkSJtM3Ca8d7Ly4iF9it
   kp6Jou8tVW2eUC99rVngJGFmXRoQT+k/zr7EVC7Sbze/lAC1m5JQrZQtg
   T0C+WQXFq5R0pwg4CiffU1he+WiE+ExET+1qXjZZx1C/hEptzS2F1Davi
   dlQSp2AWxoNagYjaWqocmQLhxSkF+GR4eeM5q4IepoWP4QypLZbRqhosv
   xBnvT3qL6y3tQ8mS6/0a6jJb4z/t0UnuW32wgQxbqornfprrdLpSw61lR
   FnoKP2vn0k1jQ3U11ofH7JK2H8LPOwXYlWCZZh/uAuPbsdU1etgxtW5o+
   g==;
X-CSE-ConnectionGUID: C+zMr6/qRACMx7MOg2Rduw==
X-CSE-MsgGUID: 1yv3O6ThSYCezKqny23MLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5023782"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5023782"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:18:55 -0800
X-CSE-ConnectionGUID: XBXq+5AWS9ySwcnA1R2FSA==
X-CSE-MsgGUID: ff7dGnY5RZWK4oCkehGfQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13261266"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 00:18:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:18:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 00:18:54 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.25)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 00:18:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ybvvIBccutzNI4XchdydaTVvLUxF+BRVb0U72YtfFESDM0jrcFb5GBK7f5UFlHAxbycW324N3vbuyWMhE0jmg0Zxfp6Ab21sd38POFBSMe+LR2KY4Kc1nPbXUuAUzf1jgi4x9At2QGrHynVEVzElDZn0PLprKk6K+fjO2t+lZUhvPiXXENN7WbEFhoT+A2AOB1dEZ/aN5jy8vK2O7hO0nV/K60hHYMp2trtK9B3IGqmed5jNZWXFvBMO0wFKuTCBCcBoAmuFCqknt/Hymrd7o9lzl0YTE5ZpUS1GvWTMqnnu7DnTU3spad75WOcXR5CZHg9rd8ypr1DrMzRNiROnFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jgQTUXKCvh6KYmPKDIvrLc5fRUuy/mnOu9Sox28BRr4=;
 b=on8Dlhqm2zN4GPCKQ/v13/5zv24hj9K3lhSW4m4Or2iEzgS1qUGUns7S3euO9qoTasS8yPsonlbBRoMqxI1Z+FN/FHwNCSHR10oE7iN2SAbtUiet0ba/ssK18fYfQZWM5XLlhTtx/d125pvGmbzSuMSEBgqDA+o4xqFUo1kzECzatsELu62U05/v5VnKnIL+CHmZCJWtQ41Zqpfttb6I/H9hEZAOLKdTFd9Bm5VvfABbmlSzJ4lRNhPgOpWsH2ZkeHvwpG2UqvpGmFov99a9ZSxVqYx2Boq9fe2nX8uR6ippfJXjS56gDLN7Wtd9rvcstLL5bAevDtRiFONIrjzqhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7215.namprd11.prod.outlook.com (2603:10b6:8:13a::13)
 by BL3PR11MB6316.namprd11.prod.outlook.com (2603:10b6:208:3b3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 08:18:50 +0000
Received: from DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7]) by DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:18:50 +0000
Message-ID: <0609b4c9-b5d6-405e-899b-3717c2c7ad0c@intel.com>
Date: Wed, 2 Dec 2026 10:18:38 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/13] mmc: sdhci-msm: Resume runtime PM before accessing
 registers on remove
To: Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Ritesh Harjani
	<riteshh@codeaurora.org>, Georgi Djakov <djakov@kernel.org>, Pramod Gurav
	<pramod.gurav@linaro.org>, <linux-mmc@vger.kernel.org>,
	<linux-arm-msm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <stable@vger.kernel.org>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-4-lee@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261123191703.179283-4-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0225.eurprd04.prod.outlook.com
 (2603:10a6:10:2b1::20) To DS0PR11MB7215.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7215:EE_|BL3PR11MB6316:EE_
X-MS-Office365-Filtering-Correlation-Id: b2c9b235-fe72-47a3-63de-08df504ce507
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|261022075727099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: /W+R30NXoI++1CmII1NAMK/sAXwwkKsv2Qtx0cKu5buNd7DK4vtGdHwNyz2yRmIDztO9Ao+BjjhZOHTuLT6rKSTMb2lM0ny68Ni5JOUgkWesuucgg811Da0WJvraGlUARmLn/+WIJGcvlYmiH5qbVj9+sLjYQHlx+vjAuDoZlAzcT1m/q2qIqeDeqvxXT8gWtr69td5rOupEKxZPRSCRAYWWPeooMIM0Iu6GLeyEZtHO8xxZzailHbrCunrLCQOQ+9L4qifxXJg4J+cOtqm6zl/6gTiHVWkFeTkBI/xIJ/cVOy5A1enQ+BL3jCJoT31YW8QsBYVQHLuBtAMlXde+uyeQO7oDRoqkIckRD2dfqANLwmaPmH8V6yy9ueMDsMW00AJ7bYYT8bbcUaYmjf6fjYMjVaoXwT8YrA/yg4DeMqRmgYtV+4M7UO87ZRCxi+ayJIf6XvIVWyULRB7IpjNROqYT3CpqxXQ4Orxcb6V9jn2Z0vyHVeLBsZKHGHUgmrOmV/7AD7i7evkLZZukJp4upRRPcgMFULc8dlROY4oUoEwHlsk3m1NDGBzP2KJICXn54svOluN6sBuN49jWfcozwOalgt//q3WNTbSsRkLXlEs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7215.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(261022075727099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzFRUnFyNXlFL3NldkdQcnhnY2RzMXdzUENPaTk5VitjbVNFNTJsWlNjZDZU?=
 =?utf-8?B?WFE3RStpZElFWXZOa1A5bUhrc2wyRHJwdlpPa3dmMEJjNll5NXZteUxwMFhz?=
 =?utf-8?B?T0RKZHhoTzh5QzRyTXR3OGZ5eFR0cEtmVzN5NVVOTklXUStVK3VyTjBvZVJM?=
 =?utf-8?B?SkZvbzVRd0JZY1RuVmFuOTI2aVZxNWV1Q3N6eExnSmRaL1YwaW5ON2hMN1ZV?=
 =?utf-8?B?dWM4N3lVdDBBam5KK3JBTUZiZmJzcVhlZmp4TFZJUER4c2RPTkhZSkhFV2Rq?=
 =?utf-8?B?SGhBVGJxK1RDU3ZBeEdjMDY5blZpTXBBRTAvcEgxTEVlOFZJYjhvL0FBSlVX?=
 =?utf-8?B?Tms1NU8wNjEvQmwvYkRNV1NCdXJMSmVOZ2REMm03TklOKytVWWJkSDQwUnlD?=
 =?utf-8?B?UmJNd2F6V1ZacE9MTGc3OHpKckJXNVVHazllV05tNGhRRTM5eVIwcHAvZEJu?=
 =?utf-8?B?ZnBDZFoyaENueWpqQWhVc1Y2N1RQNVJwazh2R3U3azJROU1yZHBmMnhwOVBK?=
 =?utf-8?B?Y20yVzFiS1VIM0g5VzdBVEV2NUVkNnBzQUdaQVBxYXZSM0M0N3FwRndUdHor?=
 =?utf-8?B?T055R20xZ21tcXlHekpkV0lNM2JsUWJkNkpEcUN2RDdSVzZjTitucStzdW9L?=
 =?utf-8?B?T2FCM1BIbVlkL3JhS1BuZldaZXBaRGlhdlkybGdEbjh0RWd6U24vSzJtTGhH?=
 =?utf-8?B?MDZiRGs0WlRpbFpZNkpzdmFzcERCb3U2WUp4cU9yNldITjlFdmhvcVc2YTZH?=
 =?utf-8?B?ditGNVBlYzFMbE8vODBNREFrZmRsR2N3OXBKRG5xWnlhclRuWndtaVVVeFpF?=
 =?utf-8?B?TTdkRmhYeURMWlg3UzFZN1BEamFkYU1XSGNmdWhIQUxncVdFYlcvN1JUQXk5?=
 =?utf-8?B?aVMxUWx1MXBHUUx0SlNmYXltV2ZvTVRzQk4vN21jZ082bm5temVTeVRMYnBz?=
 =?utf-8?B?dXA4cjMzMHF0SGFxS0p2OGs0RlhyaUdYVWJRTDZVZE5DT0ZIdE1zT3NkM2hN?=
 =?utf-8?B?dHpETlNiaE01TUY1NHAvMCt6VCtMVXp5L2JhS2pNT2pRT3QwWmh4Q2VNQW1M?=
 =?utf-8?B?a3FvNWRvU2MwRXZkWkExZ2ZaSTIyc0NZaWlianFSRmN4c3NaVEowU3V0ZXFn?=
 =?utf-8?B?UGRHS01kbGptb0JCMlgzYTVickdCRFhESHpqUEFtL3Y0REl4Y2s4U3Mydmp1?=
 =?utf-8?B?S2svTGEyMkJaenNPcGNIQmlyakVaNHd1RmRNRnZPQ0N6VkpQTHpHSkIyV3VN?=
 =?utf-8?B?RjB2ZWZvWU11aFo5OWhIOHMwREU3bHJxSWlsdjJ5a2xoZkV0STlvbnpKbmZu?=
 =?utf-8?B?c3BNRXkzSllMV0J0Sis5M0pZaHpUbnBTNTNMRElneWtjTjFVV1MxaERtSURT?=
 =?utf-8?B?cEF6K2NiQTFvUHJLMFRXZTFnTUN1QXo4dmU5dXRza1Nwc0hxbUZJMEl1cFFr?=
 =?utf-8?B?K3B2OEJNdmd3MHZ2R1pHUm9NZDkyMDltSXpPeWJhc2wvM2hSeHNOUHlpVUt4?=
 =?utf-8?B?SmlmWUtXU2tsY0tmNm1xUE5oSmZDd2ZQZmZNbWs2bFZXOW1LTjVEek1QMDl4?=
 =?utf-8?B?TjZuZDgvdkg3VCtsZ2dDbFhlbitrblNkc2xNK0RNazhHQWtkMnJrSVNmRUJs?=
 =?utf-8?B?c3ByMVFaMGhmcGdVYmRtQmVEZVFCbmsrai9qR1RsbWtkVnkwb2lvREhqMmNM?=
 =?utf-8?B?b3Rzc3BNRGx0MHpid2VDdG1iM1pvSVhFVTl0SFY0dVROMm91d1Y4ZjQ2M2p5?=
 =?utf-8?B?ZlpZcXR0cHBDSXZFcUo4MUFteXUzSHFJOGZObVJaQ3FTdlVuTWoxRk9iS3BB?=
 =?utf-8?B?Vk5uY1Vjby9kT1lMNUErR2R3TXRBc1UxMGNRVm83UE5iTjhGQ2xMYzZvSW4x?=
 =?utf-8?B?YTd1c29Ec3lsc0hCSnZHTTF4VXU1YnlXTU9ybUdZeXRQc1BTZG4waXpOWUlZ?=
 =?utf-8?B?Q2UwUVE0ZVQ4WUlrYkFiK2t2OHhnVVY2dXkyeDhGQytobU91aWZkSTNXSlZv?=
 =?utf-8?B?M1VXT1NnRy9oSkpQbnBmNnZIQzVsM0lQQVAxTlFpRmVBWUpOVUMyclpYSmZL?=
 =?utf-8?B?ZEp3WEppWGx1SmNIN3R0T3VYUENlb2tNbldFbmZ4QVB4U01EKzdrSzh0L3Fx?=
 =?utf-8?B?TXJITUJFWjBZanVqaWRuamxIME9pUUJsWGw1RStTVUN1VUVLWHVSTW5vUWow?=
 =?utf-8?B?VkJWek5WR3FNT1IzVXk1b05ac3pxcllzNWFxTXlUcFlmR0pTS0NlYjd2OHpG?=
 =?utf-8?B?QUptazEyRmVBTXhqSU5LOEM4MGVUQVloN0xieVhhak1nbkpwTDEzMlR0UERx?=
 =?utf-8?B?V21uS2lFWDRPa0U5ckVVbGRRSFVxUlB1SVplRFQxb0NDdlNSdGlJaEVDVjZ4?=
 =?utf-8?Q?Gx/cQWgNN5YZNEhc=3D?=
X-Exchange-RoutingPolicyChecked: i52rZSjhQlHbHUOQ0UQxfYuRiOZfY5IEYR56Rk1gehqkEIyiWdOxo8wz4xEg+mMc01AVANy7YP8B0V64YaROkOMQRIe7rpqnNf00unA5miO//l/RYTmQiGuGIFc3cCExZGZBxFb9hx7vcSKmtLN9aM4gjeMfet8qQTROCB3yf+kbe5QhXhv5Dgd5uurcJV3vhe3NDkLLj+JeLdGw3Yo9wdV0TJ+dZalcJwNdx4fpwMvIMYxNx/dwQ9NFZN8/giSZ9TFG2UcFhkcJHyaf23sxpNNvwGJ4jq6qQqXrtt82Rq0igY3I56JbwYlLKXqZWYbs8hD1iUzVh0/mLt/piNMu1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b2c9b235-fe72-47a3-63de-08df504ce507
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7215.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:18:50.3806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G43+UGhYbkD9fY9lhtTtQK+YW1T3rC9x3PJ/vU3L12HKYMgmzLngwJfODU9C9Q4ydzkJTflUFlN9k1AI/ftc/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6316
X-OriginatorOrg: intel.com

On 23/11/2026 21:15, Lee Jones wrote:
> During driver unbind, __device_release_driver() drops its temporary
> runtime PM reference via pm_runtime_put_sync() immediately before
> invoking sdhci_msm_remove().  If the 50 ms autosuspend delay has already
> elapsed, sdhci_msm_runtime_suspend() gates msm_host->bulk_clks before
> sdhci_msm_remove() is entered.
> 
> sdhci_msm_remove() currently reads SDHCI_INT_STATUS and calls
> sdhci_remove_host() before waking the device via pm_runtime_get_sync(),
> performing MMIO accesses while the controller interface and core clocks
> are disabled and triggering a synchronous external abort on Qualcomm
> platforms.
> 
> Wake the device with pm_runtime_get_sync() and disable runtime PM prior
> to reading SDHCI_INT_STATUS and calling sdhci_remove_host(), matching
> other SDHCI platform drivers.
> 
> Fixes: 67e6db113c90 ("mmc: sdhci-msm: Add pm_runtime and system PM support")
> Closes: https://sashiko.dev/#/bug/linux-5ebb28b3-9cdd-4423-bfe8-361008b2aa89
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-msm.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index aecd425bf095..f62e942bf9f0 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2925,15 +2925,15 @@ static void sdhci_msm_remove(struct platform_device *pdev)
>  	struct sdhci_host *host = platform_get_drvdata(pdev);
>  	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>  	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
> -	int dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) ==
> -		    0xffffffff);
> -
> -	sdhci_remove_host(host, dead);
> +	int dead;
>  
>  	pm_runtime_get_sync(&pdev->dev);
>  	pm_runtime_disable(&pdev->dev);
>  	pm_runtime_put_noidle(&pdev->dev);
>  
> +	dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) == 0xffffffff);
> +	sdhci_remove_host(host, dead);
> +
>  	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
>  				   msm_host->bulk_clks);
>  	if (!IS_ERR(msm_host->bus_clk))

