Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623489;
	b=gs3PJT8JXEaZWnxPVhPCWG7M9TR8KaW0jXI+GMmh1YVQ0keYDEXVrtAdJVylsjrnTJSf
	 Sb/1xHzUycQTc+7C0AXJVVkLW9nFcO9wO1pDA5sGwWScVt5Sb20bR7jDKoLSMLmsj+1Qt
	 JVKZVkSTkWSscXx4QpybJ+vm70wv4Ylbd2ybFu0YXz16mJjv5ZRZ3YK94OAY1c4OMegU1
	 7hJJzKeA91HIyz6IKQe29loDYV2vKxgLEcz2kNDkRRnHEk/fxXlS/I9XXzD9dWxsxy+Q+
	 bXYuyCjxa6b2WfZrxW+McUsqmmtOT6nHyjO5ZsiV2C4n8bAMaPUOGXStOoVlc9luRtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623489;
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
	bh=MpVBKdbe5fEoOibWoalNfm/S2OSgRxf+BAaTRquYnhA=;
	b=pyn2ve6YCr+NU4V8LMmAK4L3zVdjgrKmRHbhhyrVpg9GmMbCWl7u+66/tFkKQYHBQv/Q
	 jTJyHls8WqyL2HXCRAKjHPwLFszOISYmjYxRey49GFh87U5oVXpBZcIqIfSgo8t5HVg32
	 fDPFpIWHf0DgyKw62tVPS1KREYQLBQBxHyU8yqfBlPSw1z4ffQuNSuJhkraT2px8k31Ij
	 /h/l/F3q69+5gUG8GE6FeJ9NQQkFtVUGCf2m5lrPclzoHJ/OHtZ2vAglf7FoxAOuPjOYb
	 AMP/AQL+IA90iGr1IzvCGW1klMCX7hz8YK9U3NX3B6w1qGB0W+xnEO554oa27qWP3rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mF+cvKIZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6253606A332;
	Mon,  7 Dec 2026 06:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6253606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mF+cvKIZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796623488; x=1828159488;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=MpVBKdbe5fEoOibWoalNfm/S2OSgRxf+BAaTRquYnhA=;
  b=mF+cvKIZO9t/q7f2iIlHKl3/aIFdw18ZK3waZ7ZLHk1FMZ8wMUjfTQfC
   A8fN2i1H1Ahx1imUR/pD6od9Cdy31c452n1IFLeNTb83mruSSYFM1drsp
   SEUiXcKc0J0J78BMHQ5uspmurJ63lgl4zmZ2INIvGO3nVZK9yjVXy+s9B
   qOOYxzonrDLibQYPoGGQ9zCyNc/Y354ToKwQJam8rXhkIuBvB9zP/2wbl
   NzMjCUZ7+fZ9R2RGYnLwBjBW42SKJ9gc9PJUlybPRHnyQZAoJklhKU1PF
   /TkvWOjz6GJCBZdbwMCtWArrVv9uMQxb76CrrlWAO0mp92Tbhgft9ljXQ
   w==;
X-CSE-ConnectionGUID: d/iML/toTe+gvWCOiJINIQ==
X-CSE-MsgGUID: zjJqJPf0QMC9r5mQJDaOVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5462596"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5462596"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:04:47 -0800
X-CSE-ConnectionGUID: RKB6HKNUSDu6lbrUibM2MA==
X-CSE-MsgGUID: QKes2570T9mJqL+utIoWtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14513562"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:04:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:04:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 22:04:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.32) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:04:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oRHGptNYgrEntp7R1Bj/iORPu30brtzD4cIX9h9VtsVHczlNIoXWp7Li6gvKVvte3qcelCUD2vdP0HhGvAr3MuR0jG8Q5vR0kYIoqQOT1ea88PTyZAX2kULdkDil70Izb39dfgGNTVfGnmo+8dnpsbcsCbSjnAjr3qowmk8aedN2UC9hLdNX+CUA1nHH8h0MOP7B/tXzZJb4+gT6W0UGVv/i23y4d8Fhu+s3WCb4cjfdvuoAyfCCNg17q1rVnj0+3bf6/ZPXZca9qW2JN7g8NJd+r1wAtsgfM/4H9hm8C3EzPjzjaJ4PZkmAu1EcZU4gWh93FJ0D9Gqv12B15oIlSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MpVBKdbe5fEoOibWoalNfm/S2OSgRxf+BAaTRquYnhA=;
 b=hj4l2jXV4WoaqEBe+DjxWCiinysOVmIteLoVYCDP4lBNnad/YyrvwAJO+Zf1j1AA3eWb7X/Wb/yBzx4dkuLP6jnOQnVxQGkUP900UbvK5ita+JthODj1ltx0TMWL+Os8NBE42MD7NHmYPsHTpBve7C+cE+HRZIsi6anFiFPBJMC4+zWOG0CqSeuA0VkmHVXoq1hf0bpAHEv62P9eFMeWijGVWHM6kpOPN6smL7CaZ4Q6F7/1rv5puUgFKhzewVGpaXqsGm54Ycm9Sg+BNYSyrojcTo0FyddSQWeiF2zHaf1sh6rJHWW4RnpTOQFVteqeZimAF8y6VUMAA2KDipC0bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by BL3PR11MB6481.namprd11.prod.outlook.com (2603:10b6:208:3bc::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:04:33 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:04:33 +0000
Message-ID: <8981c1e9-0f6b-4906-a8cf-b74574b31ca0@intel.com>
Date: Mon, 7 Dec 2026 08:04:29 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mmc: cqhci: Log error IRQ details and card R1 status
 on recovery
To: Athira Palliprath <palliprath@chromium.org>
CC: Asutosh Das <quic_asutoshd@quicinc.com>, Ritesh Harjani
	<ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	<linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-1-404b8d26fdcc@chromium.org>
 <2627cb5a-a67f-4d85-8c7b-d8f8382ebda1@intel.com>
 <CAMdUbCOQvaVYSAGHgn6yraL-bWx-kPHxt8vjp5wzK_cYxjDt4Q@mail.gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <CAMdUbCOQvaVYSAGHgn6yraL-bWx-kPHxt8vjp5wzK_cYxjDt4Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0167.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::22) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|BL3PR11MB6481:EE_
X-MS-Office365-Filtering-Correlation-Id: a07a59a2-8437-44d3-7795-08df5427f6ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|6133799003|22082099003|18002099003|261021135927099003|56012099006|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261022113327099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: rq+INrkOL3CKz5pMcLDu0406eejm88n3NYA1/jKDbQm9aNFfx82B0+PC5zaCKX0g8BZbSJdQDoE0qd5cPucIB39GMzQaGE0P9KxKS+bKXuyymPa3VFpWrdHdsuRv5nlDGUJAK+eDG4oabOqVUBAjYtRtJLJDEREegfwi6ibSgBDefiJEzfCMoNyQcVK/n7XPW/HV7gEqftG8tl3qbZBQmpFHn5ABp68oea5Cl5R5UsL3qwoRBvSMlPZh6IUK2hofFlagsbV2OGn2f8lInFBy78UagjEGRKJaWcxecFce2Wlm/oPW773CKsgtRSze8lK+PlaWO7i/zio7Q3GXRJIKJ7FIvWsfxVt0KfJspHq22okaYdQpqR4shnIMTJMx7DiULIX+nnNnHVs5l2PCXTOmhOIotxCJu8VdKi5tUFp9d9Eq2yRhHjG14JrZvta/MoufspdGe3sl5P7YX+xPluQGuZ9CBfCUtHtk37djk9EpJvDFGO4oF+uX4a+ytKg2FSoqMVTQabQDKpPx+YDxeHfM7Ukxn+cI1uHJ5WQDYgBgegMZE6MaHLrmrq4brC9ReHOEiRc6lziDcAm0PCGyoBYG2zlo3oziCy5gGFabpkb2P2Xy7edFsNvxfBEU/yosLpYMilCmhKqik81mmcIaXSPFzFUwAnpFYDTlBQZ8zUkxcJs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFZ2Z2VXeTdFMkp2MVMrMERYZzJjUWJFNGlIa2NjLzRpa1VoZ3hmc2hmNE1Y?=
 =?utf-8?B?Z3VWYzFEZWJSZGNJUGY2V3hNNXJ1MHlJVUNMcUpEQXJGOUtUNWY5c3VCU3Rk?=
 =?utf-8?B?TjcvYllOdFF4TlVpbzFIY0VRL3hyNVVqaG9Kclc3YXBxM01uK2pLYW1xVnBk?=
 =?utf-8?B?T1dRMk9sSURFaVpSODJpK3BTUzhYMSs2clZQbFdmc3Bya1EwN3pmd29TT09B?=
 =?utf-8?B?U2RLZjh3Y0tVOHZLYlVNb3Q0S1NZeXMyT25wbVU1ZzdWNER3bnlJWEFqdnFO?=
 =?utf-8?B?dk9ESGdCeUdEb2hSLzVkTG5YVDkwUm1LUmlkbytGcU1MZ25kN3NVa2VLb3lK?=
 =?utf-8?B?VnVJTEJRTXljdEtJSTlyRVRnSHB2dlEwWkwybDZoQ3ppQmY3STRzYnFXMHB1?=
 =?utf-8?B?blUyak04NW5tcHJ0b29XN1FNZXRWTGVrV3NEMnlKdkVTVlpvTXlaQlQ4bWNo?=
 =?utf-8?B?TVBhQWZpNkhXVTdaandRMkhrZHdrNHJQZk10RU1jdThFK1l5dFRCVVRsTVdm?=
 =?utf-8?B?b3JrTEtoZmFueUpWN1lJaDA0TDNjb1krblBZTUNyRG9WQ0EyZWtGaHRhSXk2?=
 =?utf-8?B?VnpCNldudWR2VEhReGZxS2hUYUhEdG9zMVV5LzhJZVFqeVdsNXdELzQ2NHhH?=
 =?utf-8?B?ZHVZSlVScTFyTWprRG9QRmpJZGxQQ1UreFdKaHo1bnRuN2dTd0U4NzZDV2hO?=
 =?utf-8?B?WWRWeC9XSXlQTTVyU1FqTnpBdjlkK2ZxTlJ6cGFRMU45RHBqL0l1OFhVUGpI?=
 =?utf-8?B?Zm5tT3RUczBDVncvSU56bERLczl3b0RER25CWHMrNHpiVlVZYy9JVTRMRTJi?=
 =?utf-8?B?V20zLzBOSlduc2pOMEgxN1B6YWJqV3FhSUJGVG5TeFF5OE15RUNKL1ZEaHZM?=
 =?utf-8?B?ZXNZZG1aUVBNcWRjSnhtKzVnZDhxTmZyV0YzbmYwbG11WEZuQUpRNmZ6c1M5?=
 =?utf-8?B?Yzh3MXZvUXNFSVJ2elZWRTNRUFVZQnQ5ZENrQng0TVhKcUtLVzEzWk03K05s?=
 =?utf-8?B?QUdMeTJLQVlqMUptYzY5b29sV09pQktvOHpvc1hjZXY0YzJIcjhMb3FnVjVL?=
 =?utf-8?B?dFN6UFhBWDJtL0Ridy9BZkVGcUNWLzVyNEU0UnI0bE9ra2IrU3FDTElSeUtP?=
 =?utf-8?B?aWFMNk1qUGZGSUc3bGhuMjZqVm15UmNXVGRTaGRBcDRodWJWQStDU2piNU9W?=
 =?utf-8?B?bTVwL25YbnpmdU02UUhjeExyMkZiQ3lWdGo4Qm1ub0NIbEovT3FWV3ZCUXNO?=
 =?utf-8?B?WGhFRExsaHJ1bVJTVVQ0cWEyelM2eTF6WU4wNDdMcHFmVDBvYzBuMDgva2cv?=
 =?utf-8?B?WFZhdVRvOUR1VUlqbStsM3BBUk85dy9QSS96U2VSNXhXRDBhVy8wVkdFSlp6?=
 =?utf-8?B?SHp2SGRRUVlyaHFnZ2ZEWEsxcVUxb1RaRXBveDFsSE1YamNKVmM3WGlScDkw?=
 =?utf-8?B?SGhsdlBTdTFndStZeU4rLzg5SHpZVjlLVGFtU0FHejBSS29QL1p1WUtRRCts?=
 =?utf-8?B?bUhRMmFLT0ZEVmF2bXd6YkNoemwvRXVWck9GVFJ5MWsrL2lUUEtxcDdPcHVt?=
 =?utf-8?B?eVVRbHZIWmZBOFE5d1dGQllsOUFvMkM3WDlkTzNlek40VEswbmZuTmd4Mld2?=
 =?utf-8?B?LzJQWVBScTlqcGkrZFBwdHhjT1lqRTN1VWpSWUxzQ3pXL1Z1cUFVbWFtUHl0?=
 =?utf-8?B?aVIwTXhxajJwM3VzMCtzL21CcHgzbHFiQzkvL0ZVRTJob0tJa3AwYjlROENW?=
 =?utf-8?B?ZndoQjYwNEQyNm9iWW01cUNPbDRxQW9EdUNsaHhoeDVkcnlqNWRQLzBEZExE?=
 =?utf-8?B?NmRFRDVWQ2xQOEVxQVVVamt5eFpkSUNReVRKR1dJMWdRRWE5R1JqZ01JeHlp?=
 =?utf-8?B?UE1jSUJrcGNaYm1GZ0VWeThPcXNGNEQyK2hGSUxLTHlRWjJveTA4TGhMSnlO?=
 =?utf-8?B?V2hUNVd6Q2FWVEJzUklJeDhrR2s3RHFmU05Vcjk0QjRSVHd5NWQxZ0J4bSsr?=
 =?utf-8?B?TzlPSGpOYjBTQkhSSDBCVk0ybVdqcUhXMUtnWmpFZ2Jycm04aDhEelNWQmw4?=
 =?utf-8?B?bnZpdjRyY1lvSnROR0FuTHhwUWxFMWx2M1hxdi9xTWVSY3VVRWo4cGhYTnR1?=
 =?utf-8?B?NStuUFh5TXZ4NEJoWU8xSS9IRW41Z2FLNVNVNUZCT0Fpb1FUZ2VxKzJJV2Ja?=
 =?utf-8?B?SmU3RWhVc1FHVmRIMDhlVnNvczFURytWQlVlNUZBcWFRMi9tVTQ2c0dOSWNi?=
 =?utf-8?B?M3lBUDFXMEdQZm4zUnA3ZEdMVjhaLzViR0dkSm5RL29aMmh5cUQwTGtKbHE3?=
 =?utf-8?B?MUVDQm90a2JpNjF6dnZ6TDF0Qm1YSVlCejBGbVVQSVRQcThGb0NSWmZqNkp1?=
 =?utf-8?Q?S1XpUjuHy9sJCqMk=3D?=
X-Exchange-RoutingPolicyChecked: OJRCmr90V5VsMcooQS35jaTqg1IdnFrVWtn+YsCPlocAtpiywiffY+UmKYXTdqg05c+c+BAmyAoOUO89js5dazlX2/b4H3FvFw6VZU2/u8NT8WmcyCraQUiw/mZU3LoJ8zZhGe21AbVX/qQ0xu1Qhxk6B+SbwwnP6QaWJ6nuATfZ5EccnTGHQhN7qGYO+hf9CGcvE4h0RWm9WTkuyndoJNEQ4CGRvnoM7zumXwMwaNSfY6vTUpvsFLblAQvBYEbAVP/SIBNHNR1NJAW6qw+YtANclgrmDfDWEz9tLPu7rzmNaprH8Dmq/+WgI43GDBbKHWsINU0zBx0rWYlg+v/pJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a07a59a2-8437-44d3-7795-08df5427f6ef
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:04:33.6195
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MdnsXlxXGlbS6T10DVGccjDj5q1ZOVZSgtBZp3rJdE96goxbRjL7tZLJWP/Vd4sf0ZzX0basSACkjN4LMNCFRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6481
X-OriginatorOrg: intel.com

On 07/12/2026 06:18, Athira Palliprath wrote:
> (Resending in plain text for the mailing lists.)
> 
> Hi Adrian,
> 
> Thanks for the review!
> 
> On Fri, Dec 4, 2026 at 4:23 PM Adrian Hunter <adrian.hunter@intel.com> wrote:
>> On 01/12/2026 19:20, Athira Palliprath via B4 Relay wrote:
>>> Currently cqhci_error_irq() only logs the error IRQ status, cmd_error,
>>> data_error, and TERRI at pr_debug() level and never reads CQHCI_CRI or
>>> CQHCI_CRA (the eMMC R1 card response status on Response Error Detected).
>>> As a result, production kernel logs on CQE-enabled devices only record
>>> "running CQE recovery" without indicating whether recovery was triggered
>>> by an uncorrectable NAND ECC error (R1_CARD_ECC_FAILED), a bus CRC error
>>> (-EILSEQ), or a host timeout (-ETIMEDOUT).
>>
>> What about making more use of mmc_debugfs_err_stats_inc() instead?
> 
> Two reasons debugfs err_stats isn't sufficient for our crash diagnostics:
> 1. When a rootfs eMMC error exhausts retries and triggers a panic (e.g.,
>    dm-verity panic), only the kernel log (pstore/console-ramoops) survives;
>    in-memory debugfs counters are lost across the reboot and debugfs is
>    not collected or enabled on production builds.

Could add that to the commit message

> 2. cqhci_irq() already increments MMC_ERR_CMDQ_RED/GCE/ICCE, but aggregate
>    counters don't capture the actual R1 status bits in CQHCI_CRA (e.g.,
>    distinguishing R1_CARD_ECC_FAILED NAND wear from other RED causes) or
>    the CRI/TERRI context correlated with the recovery event.

If needed, more error categories could be added

> 
>>> +     if (status & CQHCI_IS_RED) {
>>> +             u32 cri = cqhci_readl(cq_host, CQHCI_CRI);
>>> +             u32 cra = cqhci_readl(cq_host, CQHCI_CRA);
>>> +
>>> +             pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
>>> +                                mmc_hostname(mmc), status, cmd_error,
>>> +                                data_error, terri, cri, cra);
>>
>> Might just as well put cqhci_readl(cq_host, CQHCI_CRI) and
>> cqhci_readl(cq_host, CQHCI_CRA) into the arguments list.
>>
>> Also, we probably don't need to optimize the error path,
>> so could have only this version of the print, and drop
>> the 'if'
>>
>> And it feels a bit redundant to keep the pr_debug() as well.
> 
> Makes sense — I will drop the redundant pr_debug() and the `if` branch,
> and emit a single pr_err_ratelimited() with cqhci_readl(cq_host, CQHCI_CRI)
> and cqhci_readl(cq_host, CQHCI_CRA) inline in the arguments list in v2.
> 
> Best regards,
> Athira

