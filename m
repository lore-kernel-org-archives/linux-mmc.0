Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325836;
	b=J6ISqSIaLDLSt+rS4zfXivlHv6uUFN7Sadjvnzb6K9do6p2UzZRmByXQBUoSi4SC0dHh
	 d6psVf1zj50NOnBOw6acfdgIvLu1p3R0IEhviRSdWLIEQmEJQlfmcUcsgeIKwCdXuqKJU
	 jxSUzPSqGhdKP9IWPssJ1D6nNpE0OllHwDoSd8Dyo+8K2sj+jVtRkLdBvAIqS2s3FRrEM
	 X7n4dsN/1byFifhjbgLn+n2Gi8FkL0j8VNwID/8Zag9jXGyOI7GloK041GjgQZfGgsnFM
	 ylGMe1a6fNhyxAo1aAICPWy9LmtrYTvYf5RX4Ll3w3oQBDSKxVmxxtTOcAVa2VVp7aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325836;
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
	bh=MaO0dyFV7IiR3LM7bbcCphU/pTGydPH9+LAXxwLJhsE=;
	b=W+ImQ393/FxKoeucdEZB8Ismv9BDm6l5q0X/FQ8eQxn3hRquz+266vu+nnj3DT6nX2vj
	 WRscoP6mWypNgmVPsXgsiO3cUrvfI/iwC+y+hRBIvBj4OhOYzeip+23usqi1vK3xmuJ+v
	 8ca2C4jBTzs00i3V0tZMVb1r2jGQ061Lxeg2fdk3UyW3mMpYLOHYgPdfCukoC8IAz1Nle
	 ClXRsAM91CgWYW/DUew9lU7pBB/J0+9RRhID6cA3pnecwiwcME1YZDOS1AVCnWZw1EW2X
	 OoAMo74zy5YMyBdwwu/gr7zPr+e/0RAmTyxFNHeqsSmgM7B/jt6aGKfZziAW6f74mQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dyKeg9vG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4E4606A33F;
	Thu,  3 Dec 2026 19:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC4E4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dyKeg9vG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796325831; x=1827861831;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=AejfyJahvgMwdtCNS5gyaNgfvosOu7l51Imabl9ZHDc=;
  b=dyKeg9vGnDIcKPM8edv+Y2Z8yIub0QfZTcGsxT0fbUf35yXejZRHJugQ
   BL+oRNw4zavnIeLIWquTd6ybGEEn9gr46mOXFFRWiIBVN47sDzeALhNni
   Gerf3FybvlnJBBSfsQ5WQmAL6noEGwBIq3j5oTvdIjlod8k7uHyQ9XFDB
   yp3ofpy8Hp0SmbJjTpyWhLgWk3BGefj6Ec75JmI8pO4JpkIMIeaHAdnKM
   T3MBKCccnHuoSSn46qZGlju3A+ozecD9IQ6sGmk53aV5dcnDZPJEE1ZIU
   BNqjZnpbDha8ThvisDqPshs4SyKNpqIpyLxi8hXajJH46kuaRq0eMpqJS
   g==;
X-CSE-ConnectionGUID: 4znN77iZS/OmcaEqt2J8mg==
X-CSE-MsgGUID: KFln8t6aS12zpxJXgw45OA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="32040"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="32040"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:23:51 -0800
X-CSE-ConnectionGUID: eN+MD+wLSJSGNaZqkQLePw==
X-CSE-MsgGUID: ASQe9BD3TGG+J4pQ7F95LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14203731"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:23:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:23:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 11:23:49 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.38) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:23:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MErPU9kEtxCoKp3tIbQafy3JCymmPRhbasO7jOPoDAnXo7TwMFC/WhbJYXxGjysJeh7peKzpYEBCzOAWW9qiP+3ZdjXLlQsGhdqpdM9Ulk6wOB/zHdwy/FtmKaKlU0VF4yi+rjWzrcUI99AdJ/+65ZxH1iIKCOvQ38hHr+uYvKQ28sxrmWXs0ufMed6nIa4//sxhx/An9rlFZnj7RvTMzHyH1DZVjWT3SEuCiwoooHP+saToUXpELuJnGX0dKsxxwLuQ8N49r7BzdlL1Ylj0/LcgYtB19YaLPdm0kvyTlytC3SNBDtEM6KrvIMPrtr1v1jt9rkQ6J3YESuq57wO7JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MaO0dyFV7IiR3LM7bbcCphU/pTGydPH9+LAXxwLJhsE=;
 b=JsJHHtQIeNMJoNR+OVOPYep5B0h2yksFVdMW2NmdxdcGmGL1RmaN+FR3S8dm+qVoczmpkprL7ue1N15kHMGURZJSO0Sjg1lcbEtBkDxNDb85AIyP71Iene1yDyJ9nE5YiIp/YMupzO+RZGgloEZgsdZo3a6YNMLT8zhTJN3EfgtCIPCtyfj+BuBpLfsLoDfCpDQIyLGIUIUH773jXWqeX+OsLAOPXMKQMXXGG85GVkKaLNqDA0wSyYpzf2lvCEjQBk4FtUp7xwsyz2XuJci2sIf9vfNu0fFw0EatuiCe6N/fA4xxtDIy1FMBda1KzQdwkezCNTWsr1t2ZvqWxaCVmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA3PR11MB131926.namprd11.prod.outlook.com (2603:10b6:806:595::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 19:23:47 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 19:23:46 +0000
Message-ID: <e043781e-0773-484c-acc3-69358e995f4b@intel.com>
Date: Thu, 3 Dec 2026 21:23:40 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 8/8] mmc: sdhci-of-k1: Implement SD clock gating
 for voltage switch
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell
	<troy.mitchell@linux.spacemit.com>, Hung-Chun Tseng
	<alan.tseng.cs@gmail.com>, Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon
	<linux.amoon@gmail.com>, Trevor Gamblin <tgamblin@baylibre.com>, "Vincent
 Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<spacemit@lists.linux.dev>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-8-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-8-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP191CA0026.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::7) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA3PR11MB131926:EE_
X-MS-Office365-Filtering-Correlation-Id: c5ae61fc-4d02-496a-4d7e-08df5172f380
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261102123227099003|10067099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: qbbK3ihtUJu+9sg8j589zcpQD3HqGRsc75qWkYc7dQDq/tdykQUJeQb4hT/1+FAKoZ7NojrEY+DCVqDjfnDvFtPVNUOfgPHxFbdrXF305FpJ7Rlr3w6rcYIaZaPEeglG7nPfopcIiriOX25xCdbtsv6mWBUMmV/2K552ymQbjwYCmC4w1RG7gDCzmNuxHGZ7Y0RjT7jB3o2lZ3Dv5hl369EMZMjOR2q2PjTO65vC5GM3xQUiEjRcfI3XoiK2ifwxv/316NS+SSG4RVrS9kgk7w+Jq4d+JGCdLO300xQ/rqzoBpQZsYEVfEfR37epLI50pRJQYupHB7mjxLzcAS7S9hw1J1syw3bvs9GSQpRTHdBkJKlQZn1z+ACMgAa0Xz4491ZIz7jm0Ih3jO7PkCG/SzA7ZJXGeuRavH3e79321F7xwPWoVMJ+CpfVReQnnTx7v40gZ7bFeTz/769AatKoxJnGfBqgQPuLT2UlwylmKxZFF3m5BRGPz+j81orouXx7svYkSDXFU3pe1DvUB644FxV2EoHaDYeruhk6514RXHBCKp4Yg71tQnquDKovhiWNQHbxKQzq2VL2JJfb53fwqFKG1EildeMSrbK7chWLUedyBtC+JciLNyO4dNydST88k/6lFQm2KmnKYU6Spl4au3wJhwoSkBS4ajw6mqGc380=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzZKaFpndWlVcUdnb3ZJZjVUVmREeEk0YmQ0c2ZvWTA1L1BTa0NyaGVPditR?=
 =?utf-8?B?WXJQRGlFOEhvSllRMFplbm5JckVCTnI4Mi9CTElxUFRYQW9DN0FjdHVzQWcz?=
 =?utf-8?B?alFXbnZybkFJUC9NMGxGaGtBN21LdHoyZnpsd3IydjdHN0NnbXFHVSt2dGJ3?=
 =?utf-8?B?YzM1dGxYVEgxaE56WUNBYWRlV0hraXRHK1hjT0VoVER6b1hRY2svLzlHazBD?=
 =?utf-8?B?YzFOSjNNSExDdHZIY2FBc0FzVlhJb1p0V2VPbEluNjdMK2JRNkRMYXlMaEx0?=
 =?utf-8?B?Tm05TG5NQ0xzTDljWnExQXN1SnRzYTNJb3VNK1dINU9HUEkrc09scVYzR24x?=
 =?utf-8?B?Y2ZLbld4ajMrT3kwVU10K3BCZTgrMXF2bjlPWTh0SWVDZGthYUhTUDhnZ0ZK?=
 =?utf-8?B?N3dSZzZxM0JKSi9aRzRmM3ZHRnp3cVRPQXd1NEp5WWhFUjI4eExWbCtNaFFW?=
 =?utf-8?B?NlYycVBGelUrblFDOWxSc2ZZeFF3Y3VtM3IwdVpYeUZLVTMrd2NNWFJ3OGhW?=
 =?utf-8?B?SHdmZWNRdDBrbGpuRmRRYTY0ZDkvZTBzelJGdTZ6SW5jSm5NdHhUVU1QVzBH?=
 =?utf-8?B?YlBmejVyM2hEWnI3a0drMHBrNnppSy9UYXZ1RS9ZMEp6L2t6WVpycFZ5USsr?=
 =?utf-8?B?TS9lK25JZ3k0Q1FzdGNGY1IvazNzM0c4ZkU0TlgwN3NBK2ROUHdiaVBodG9w?=
 =?utf-8?B?Yk9vYUJ0RllBR1RQUk55WEFlOHhNZlY1M3I0K3RzaDM1NU92Q1FSZ3BDL3hX?=
 =?utf-8?B?VEVmWnpKUTNERWNPaDYvYnRCQ2RvS0xJZ01vUjErSW9sZ0kwV3E1WDgySlF6?=
 =?utf-8?B?bWFNa0JDckNNWWg0MnkxUVY3dHkydzUrdDA0OURDdWZRckw3UCs0NGgyZXVO?=
 =?utf-8?B?WGNwa0V0Q1J3Ui9MMkxmcklwM1RDUE9RVHd4bS90dVJNMU1uVFJra2RFdGEw?=
 =?utf-8?B?MDQ0SUFVQUwyVDl1VktlOHRMbU91STBhTjRZSWMrWHlQT1IydmEwcDF3b1RE?=
 =?utf-8?B?SUxrQUFxbE1JYkdzZmNqU3pVc1NVUEkwNGZNY002NnNZTWtRTzY1bXhLYjlN?=
 =?utf-8?B?VS85cFRoSlpCcW4xYldRT2hhbXliVk1NYWtCWkkyNHpaNi9Cdnh1d0dpck5L?=
 =?utf-8?B?VUlMT1h3YWJBZjRCdnZMZG9OUlRmajNPckNHTnV5UHp4dDBOaFVDaUF6ak0z?=
 =?utf-8?B?Y210YmhOQy9QU1hLSkkvU0h0dUJMUXphTmtnS0RMNFFXcWRhK25tZy9keXpP?=
 =?utf-8?B?c09LYW1KSGhKc1dndkMwQll3L2RLVmhsdThZckNocjRXdDVSYWVNcnl1VSs4?=
 =?utf-8?B?R0VuT3RNRUViWU5qYUgwMFhUR1c2SHNGNzdNNXNxdi8vWVZEYWNJbEVWbTRY?=
 =?utf-8?B?d2gzdnQwNWlvSVZnekpqS0laaW1xRFpYdVJYUEpUYmFXVy9MQmxOVG1ZY1RG?=
 =?utf-8?B?cGNMRytmaTFKQ2t0U3Q2aG1yRVpqZ3BoZzN3NEN3S0lNWkMrUE42SFBsUTdn?=
 =?utf-8?B?aWRna1BkMjFzMVYxTW41M1ZPc1VFenFxeWhDS3FDUFhYZUZReXFxWTVDTVhF?=
 =?utf-8?B?K1dPTzdBZ0RYT2JiQWZuemZMNFB6YVR4THI1OURtS1NQNzNLbWtuYnNuNjc3?=
 =?utf-8?B?SUgxRlFtMkxWTEtmQ1NUOGhqSE9ocjlDTWVGbERDOC9JSDFwZGsrV1lYeHA4?=
 =?utf-8?B?TUloWDg0aUFBK284cGlYeEhyeU0vY2g5MDljdzFXYzlWMHdTcHhvNTV2dEFI?=
 =?utf-8?B?dUNVTXY2MHJxYVFBVXM5UFY1YVUrRTBrVW8yZjJucy9ybS9jR2N4NnJaUWls?=
 =?utf-8?B?MzFtMWkwWi83QmErK041QUF3WHVNTkxvQm16V05Eb0xKU2pKMUd4a0FYaFV1?=
 =?utf-8?B?T1hqMjhBOEVjSlJ1Y0tjS0E5S0EzUzF6WVYrZERYbkszRjcvZlVlcGVOUFpJ?=
 =?utf-8?B?ZGpxL2JlWHZDUktHRVpEdStyNkZSa0ZMUlpPMnpxK3VheEJBbWIwNlpIMkhP?=
 =?utf-8?B?RlM2aHBwU2laUEk2azJzV296QmZLK2FpQURhN3Z5akdzTkZiNHlpTEZIb3I5?=
 =?utf-8?B?L0xvYnRsMVBhT3o3bU9OclhTM2RkYis3YUpWTUZoVVFZcGVuWS9yRGMvWGpi?=
 =?utf-8?B?dnYxRG1ZQ1poOUwyQW9PUE9KaE5nYlFldnAvMUtseFVUbVJGNXVoRTI4SXlS?=
 =?utf-8?B?VlFpY2ZocWozQW9hTzBTV3RNaUg2cEd4dmh6bGdLbm1OVWhaZkdFT3VaUFFs?=
 =?utf-8?B?VC9YaHlRSE16Q2lRa3BQemFnSk9TaXU4M1BYYXV2clJDOXQxZ3lPNjVpQUll?=
 =?utf-8?B?a3VHUnM0YWFtS25xT3JUVkloSmgwTmEvYWkxcmE4dnkrbmNUZDdQZGVNK04w?=
 =?utf-8?Q?SLNxDY8iDgtMyV0M=3D?=
X-Exchange-RoutingPolicyChecked: exNOSFPIy4Ai9NF6M5t3hGVGgGGgfBUiZE/z9jxseBv90aQ66NYFm5mwrcZ8kth8rn2D96ZwtuiZYYl+gGHU39U85rLq4LhkMXrp0hJInLq0tEO1g3d0xMRk5EDb/JBh4uex071w+m5hevKnaMjgwerjRvPk1OFQEmVsNYkcrATxseHrM65wwqRF3gKmgde8ST67m3BPFIQqFJ5zA94roAPrlfW2xYH2BpCi+b+7jteJA5pIZ76RADSoSgEAj9OdcCTo+3pAoTh08mGWtGhXP3a3ph9T1cXcrqlIpee3vwta0Aw+OYDaAVJZ/W5FLZjWmzMAuvrYtxjObM6rN9KKcw==
X-MS-Exchange-CrossTenant-Network-Message-Id: c5ae61fc-4d02-496a-4d7e-08df5172f380
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:23:46.7886
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ++S415mQKx8NNKEx3PyYK0TS6p1HyA5DRfSFPbFjrNitHsJNMqzvTaTMtqh1qPd6AMVG43zSCsI0LhqLVrTETw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB131926
X-OriginatorOrg: intel.com

On 01/12/2026 12:54, Yixun Lan wrote:
> From: Long Wan <long.wan@linux.spacemit.com>
> 
> reset() permanently set OVRRD_CLK_OEN and FORCE_CLK_ON for SD/SDIO hosts
> and never cleared them, so the SD clock was forced on for the lifetime of
> the controller and hardware auto gating never took effect.
> 
> These bits are only needed during the CMD11 1.8V voltage switch, where
> the clock has to keep running so DAT[3:0] can be sampled after the
> switch. Add a set_clk_gate() helper, force the clock on from set_clock()
> when CMD11 is in flight, and restore auto gating from card_busy() once
> the switch completes.
> 
> card_busy() is registered for all card types since the CMD11 sequence is
> an SD/SDIO path and the DAT[0] level check is generic.

That is a bit of a misuse of ->set_clock() and ->card_busy()

spacemit_sdhci_start_signal_voltage_switch() seems like a better place to
turn off auto-clock-gating, and set a new flag in struct spacemit_sdhci_host
so the driver knows it needs to turn it back on.

I'd suggest implementing ->request_done() and re-enable it there based
on the new flag.

That way there is no need to look at SDHCI_COMMAND.

> 
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
>  drivers/mmc/host/sdhci-of-k1.c | 49 ++++++++++++++++++++++++++++++++++++++----
>  1 file changed, 45 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 9f15cc6a4a8c..e99e972f006b 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -12,6 +12,7 @@
>  #include <linux/mmc/card.h>
>  #include <linux/mmc/host.h>
>  #include <linux/mmc/mmc.h>
> +#include <linux/mmc/sd.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> @@ -163,6 +164,16 @@ static void spacemit_sdhci_prepare_tuning(struct sdhci_host *host)
>  		spacemit_sdhci_setbits(host, SDHC_HS200_USE_RFIFO, SPACEMIT_SDHC_PHY_FUNC_REG);
>  }
>  
> +static void spacemit_sdhci_set_clk_gate(struct sdhci_host *host, unsigned int auto_gate)
> +{
> +	if (auto_gate)
> +		spacemit_sdhci_clrbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> +				       SPACEMIT_SDHC_OP_EXT_REG);
> +	else
> +		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> +				       SPACEMIT_SDHC_OP_EXT_REG);
> +}
> +
>  static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
>  {
>  	sdhci_reset(host, mask);
> @@ -173,9 +184,6 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
>  	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
>  		/* SD/SDIO: bypass PHY, use TX internal clock */
>  		spacemit_sdhci_setbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
> -
> -		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> -				       SPACEMIT_SDHC_OP_EXT_REG);
>  	} else {
>  		/* eMMC: use PHY function mode */
>  		spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
> @@ -212,6 +220,20 @@ static void spacemit_sdhci_set_clock(struct sdhci_host *host, unsigned int clock
>  		spacemit_sdhci_clrbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
>  
>  	sdhci_set_clock(host, clock);
> +
> +	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
> +		/*
> +		 * During CMD11 voltage switch to 1.8V, temporarily force the
> +		 * clock on to ensure DAT[3:0] can be sampled correctly after
> +		 * the switch. Auto gating is restored in card_busy() once the
> +		 * switch completes.
> +		 */
> +		if ((SDHCI_GET_CMD(sdhci_readw(host, SDHCI_COMMAND)) == SD_SWITCH_VOLTAGE) &&
> +		    host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_180) {
> +			if (clock)
> +				spacemit_sdhci_set_clk_gate(host, 0);
> +		}
> +	}
>  };
>  
>  static void spacemit_sdhci_phy_dll_init(struct sdhci_host *host)
> @@ -497,6 +519,23 @@ static inline void spacemit_sdhci_get_pins(struct device *dev,
>  		sdhst->pinctrl_default, sdhst->pinctrl_uhs);
>  }
>  
> +static int spacemit_sdhci_card_busy(struct mmc_host *mmc)
> +{
> +	struct sdhci_host *host = mmc_priv(mmc);
> +	u32 present_state;
> +
> +	present_state = sdhci_readl(host, SDHCI_PRESENT_STATE);
> +
> +	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
> +		if ((SDHCI_GET_CMD(sdhci_readw(host, SDHCI_COMMAND)) == SD_SWITCH_VOLTAGE) &&
> +		    host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_180)
> +			/* Recover auto clock after voltage switch */
> +			spacemit_sdhci_set_clk_gate(host, 1);
> +	}
> +
> +	return !(present_state & SDHCI_DATA_0_LVL_MASK);
> +}
> +
>  static const struct sdhci_ops spacemit_sdhci_ops = {
>  	.get_max_clock		= spacemit_sdhci_clk_get_max_clock,
>  	.reset			= spacemit_sdhci_reset,
> @@ -561,8 +600,10 @@ static int spacemit_sdhci_probe(struct platform_device *pdev)
>  
>  	sdhci_get_of_property(pdev);
>  
> +	mops = &host->mmc_host_ops;
> +	mops->card_busy = spacemit_sdhci_card_busy;
> +
>  	if (!(host->mmc->caps2 & MMC_CAP2_NO_MMC)) {
> -		mops = &host->mmc_host_ops;
>  		mops->hs400_prepare_ddr	= spacemit_sdhci_pre_select_hs400;
>  		mops->hs400_complete	= spacemit_sdhci_post_select_hs400;
>  		mops->hs400_downgrade	= spacemit_sdhci_pre_hs400_to_hs200;
> 

