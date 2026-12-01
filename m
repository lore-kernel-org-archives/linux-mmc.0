Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129848;
	b=e2wbrkI3ynvSPyIPWTy72BWXcBf4Q8RGdB7DNdUj0qwt0wtklDUOCOyCUBk/40wxwGcF
	 c1fplc0MERjbNG6zqPcWDcRQBHnXSJzHwSd4nV7YaerhkEnU+mirSXCXUd8AQOj/bTn8p
	 T4SDcGJ6d65xfvcbIhVBQF4UkUxUSUCxlCWukQadWt6SssQ7cWyYwnHgoLe4YrdXOI+pn
	 fwqKqr+XDr5H8M7PVcCATJFfqxWaavp3++Hx7e3ZN+xEZXTqFsvfAIq98lafJlycC/Ol3
	 TpubHfwOR0RB8r0I3kmtL3Ywmzsq8CzvRDdPGGBT4k7JVDY8zEqevYqB76b+dE2m+1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129848;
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
	bh=+GKINxyjaqiuKik6uBbJyjZScS93C9UU7q1KUbpHcdQ=;
	b=W0/e+d2Qhrq6bXmF7UWpkDQh5gCsy32CTlwFbN5NPkHNcn3Syt0BDTCri/0Pe7vD+5bd
	 REzcFq17oBfyLFd1fEIc2DEnAQKBF+DdtH31Z4C9z9IuoC2a6v11zmMM5K1epsN/gcItK
	 X/vGjQlCr4c3IerIjGFA1kME2DnIKudpEuNZgNVChX73tpvLv4267J20fo+TmVozGG9Zc
	 Q1Back+vj71/Hyc0J0K8ecyo66eXp5iqPYEwc9vYMlf73HILnVnLoilxzj6VaV5XnDLut
	 1B2sEmHC4z7J00/ITczlL3RUGqoziquv9IRU4jhFLUhWFe9SfHrr+DN89PPqvzrwNXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pym3QAe7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5705606A31A
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 12:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5705606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pym3QAe7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796129846; x=1827665846;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=+GKINxyjaqiuKik6uBbJyjZScS93C9UU7q1KUbpHcdQ=;
  b=Pym3QAe7EQmIKYBji2e4k7HwfXNooiThaeKJnQur+vHMLmxmvkwCmPMK
   DSv49nOQ+2iIyjlmMsYSBtax/v0Ko8GN0lGc9lVNB2bLvX24qO4iHuJuk
   EYIza06reEVi/m7Ypzfv2fYwXiz9Zkj4aoQ3KnyXdvA9B6RzAzPxtRHxM
   zabtaALyX4v5iYnWe46vwmlF/GQz2l0rTDc8AGgmi/bl4wutbPoOwLyej
   Xbd7Ywm/MKmX7oR0tDoDq7cMViBHvA8UXaZY0Kg6sNSNoKKgRiCtT9Yry
   eEb+Q4cdM5WUuOeX9C578j2a65xvomGVb4s6teb+cwNVSx9YrUFIHWAOr
   w==;
X-CSE-ConnectionGUID: dRuZ7I5FSWKZNU82/rBaqg==
X-CSE-MsgGUID: QUn4MesMTOiOdIZH1Ci3Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5007760"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5007760"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:57:25 -0800
X-CSE-ConnectionGUID: 3GQLmt2hST6bbYxoy/tUOQ==
X-CSE-MsgGUID: SxfR12ytS4CSPgU6SvS1sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13078895"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:57:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:57:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 04:57:25 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.4) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:57:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tGo5A04cJ/+OLGYzX2DnGIgAyx/QAzuLhi15edS41BnYsFcWeP0rDu9r0XYslUMamKzeTzL++nq7TKJEeotAPEMDeU1UPtzh3KCYnfzoPw8vJ5KV3gfPFNlWy8Rg8GouEub759YRR3jb88jer9VzifIjmxTd+Vgj3RbmocMqJ79BzZxogCeqoNBzvWkOQTOi3LeTCVrNsvG1hC0bUNmLltGF+3hB0/4k0NfMOqyBHMoclsMwcmOZ3zlU4GXyaa3wCd/bcM3bfuquxjb512M+LPKxFAVdiiyf66MUPk7G0YE2S2MmH616kzrZA7IPwrTybIBvruA65jNX3EldGELgVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+GKINxyjaqiuKik6uBbJyjZScS93C9UU7q1KUbpHcdQ=;
 b=g6SI7d2ZWwjqjFKB2Ee0N/HddW6xuxBNNKdtg6vvWXUPiINRD3KE2guq7d7b02QuLXMo72+pUEPgNHwjasdpOchiGLd/7/OGv9BaewyXG8EMj1BoACaUNv3AqBfFQwPWgOudMMBjjdkZGBnlsnyal5KOa3wIfYCTZAwtPL2cClFxHKdo+0iTw64K5yWS3CyrEkQXo3q5OA7L4bCyMe2BvZkn1+RJr50kTbDHEF4nIpTsHtBZwnOK2LoRBS5pAtKwHCu6LX76Knj4I+9d6rGytlvhE+PKs3VGIsOgBigdzcDdVVIVeBVKkUzmF0Xivv4dsTFcHmsTe8CyMbbHjTxO3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA1PR11MB6686.namprd11.prod.outlook.com (2603:10b6:806:259::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:57:20 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 12:57:18 +0000
Message-ID: <10875053-ab8a-4fbd-aa31-1b2c3d59e5f1@intel.com>
Date: Tue, 1 Dec 2026 14:57:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-of-dwcmshc: Prevent illegal clock reduction in
 HS200/HS400 mode
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>, Shawn Lin
	<shawn.lin@rock-chips.com>, Ulf Hansson <ulf.hansson@linaro.org>
CC: <linux-rockchip@lists.infradead.org>, <linux-mmc@vger.kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>, Yifeng Zhao
	<yifeng.zhao@rock-chips.com>
References: <1766387485-205480-1-git-send-email-shawn.lin@rock-chips.com>
 <717bb590-4069-4564-ab9f-03afd42da5d6@cherry.de>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <717bb590-4069-4564-ab9f-03afd42da5d6@cherry.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0191.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::20) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA1PR11MB6686:EE_
X-MS-Office365-Filtering-Correlation-Id: d4c7d03b-23e0-4e48-3fd0-08df4faaa19d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|10067099003|5023799004|11063799006|56012099006|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: bjS2uzTDzBPZlijlTfDyoUl9/TN8XMz0ASLAv/vYdCCWRQBsssLN5iOMpV+c1wSMb8z1VQSQWkzvU2uSbzz6QNypRLMxZovKk1XfkvdNSrQ/eVyFpcCFxba/b8SLsGLXA+c+uF0tcmVC5rmWmKLx12/Clo4wMhY2rwp4J8KYDtfvADKtmz/WQnDCop+ljUVrXxKDNc0/OoknSbeYCZB1l9FpZ5m8egWILjiiCesuCgzgiYjnY9ueaSF97xfFPslbLhfAcktam5x9MgJ7DGBCMsnek4K8O9wEGR+Tyms3QaaZSL9OvDoc07jsYbJYr5UK9NUBYHayJL2KAOh4D+CJ/erYOx6sDj74Qn+DfNQxUs4/oowlwL6HG+ebraikqa8wUuTVVQ9Z/VcOp1An8PRMFUGtrV28lW3Uwn9LIdKhY4QsrYEiRqIG91Pf6YvTtZR7YL5qvk0fi+VMThv48r+L/ik7sQVpW7+kSoJesg0ayECk2VfPLcjgF3T7jEG2W8P7fRfXR4wZNrCVQdiFjGDZrjPmKj7Zgw9bE3ZcAboThS8SOURPFvbVZzOVdzXexP21E0ci9DMp2l6QmcE3/qbtemGkTDuvFhnA0Clll+uUfoh59uRQHitz3SexsVG46Bzb7F7pANW/xDWfyoNhZyLL9tjq0tJmiFHhUjA0Hw2MzwE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(5023799004)(11063799006)(56012099006)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGE1TWg0SjNmVWxjWCt1dkpvbzE2YTRpQXV6Yzk3bnR2L0FIOW8vMHo5MWNw?=
 =?utf-8?B?RVg1b1BsS3FGdmFDSkNRMnViTExNbWtJM05GYVBUdklvZVZ4cjZIUVFqemli?=
 =?utf-8?B?Z2s1cjlqUld5OThUQUtMa2YrUFFqejRQSDgzMGZhQTJ6UURONkp3ODE0S1ZF?=
 =?utf-8?B?RGVpVmYyc0tUSTlNV1lrNjRXeS9UQ24rS1pIcm5veC90bVZVV0pWVVpJZ2Vt?=
 =?utf-8?B?QlBPbmdSQWExRUpDZlU0REJaaW80eGJuTHVtVTJBcmVvVi83blk3dWUrVFdn?=
 =?utf-8?B?K3JxTHNwNFFBdW44Rnh1VldDaEZVUkNveEcrYjV4RDg0RDVyeTBCSGdjRnor?=
 =?utf-8?B?RTRuQ2RzSkx2TUhzeUtOTVZkbGhpZ3d2aG1MMEM3MGtyQU9rY3hHbHdxVCth?=
 =?utf-8?B?eVRacHlMZk9kbEhmc09NbTBHUmxkOTQvNEpmdmxMa0pqQjNVb1ArTHBOSkZy?=
 =?utf-8?B?R2YzSzdWTzNQN3N5VEgwdGFuTnNNQ2dTR0g3bElBSXFqQTVXRm5oVDNlUE5K?=
 =?utf-8?B?dStadGg3ajRpbWMrOFZ0bDBsajREOFNsaHpyTjg1VlJ1SzVLQTZJbURsaGtE?=
 =?utf-8?B?REVVMU1ROXp3SGh6M2FtVzM4Z1FyalFRM2JqWE5meGl3bjBGa01lMERvcndI?=
 =?utf-8?B?ekh3OEVaOVlZTHRFSkJsODU4NGlPSUtpZjJpZFhVejJhcFArMml3VUxJWlpS?=
 =?utf-8?B?RENYSWsxNkRmcFRtaVhlK1VPWTJMS25QUEt5TlFJZ1cyM1ZLS1lTalJLcHZV?=
 =?utf-8?B?TnRaeEdXRVh3NER0RThKcUJXamRzUFIzV2xEKzQ2ZDFrK2dKLzZrMFNZTW4z?=
 =?utf-8?B?OWt4VnNvWjYzUEtueDljNW0yK1pVTkt6UWdTSkNJY1c4ZUdMakZHZU1LOEhT?=
 =?utf-8?B?RzZBV21IczZ2d3hiVGlpR2ZhMFZNeWErSFE3Vkl4R3Q3WXhGQlUzaVJmcDkw?=
 =?utf-8?B?NGRPcmlPalpWU2RDUnNWd0xVN3NZV1JwUnJIVENOVjBVVVlNaENMQ0w0UDRL?=
 =?utf-8?B?aWtNNzlVdDdhT3hQUDRHbk9qdnlZMWJIU1ZuZnhxTkNybDFuOGtBQWt1eWV1?=
 =?utf-8?B?b2d0SjJlL2xxVkFGbmp3M2xRd0NidE5NU0VzY1BoVTcxN2trQkE5cmlTK09M?=
 =?utf-8?B?Q09CNkZuL2h2WjJObzI1VE9iMU5EYk96UDlwWU9yOU5wWVVZZGhmUTQ1Ryts?=
 =?utf-8?B?UDNLTUFyZXVBQkkvZVlDbDJNb0xiZEp2NTlzUTloTTRLdGw1bHlRSWQrdkJr?=
 =?utf-8?B?Yy9sT095S3htdkxzbjh5cG93OXh5RzhOeEFuUmNrRFFWQitDWXdWWnU5QzhP?=
 =?utf-8?B?VVE1K3pDdGJpdHpwWHFwUkI0Ri9Id1h1ZEcwMXVyOGNzbnJON0JCbHh1L25n?=
 =?utf-8?B?YlErY0FjRUxtWVExZisrRzdJbXJYS3hZVm9RWWFjdStxRXBhQ2tFRFNhZ3Zo?=
 =?utf-8?B?b3d5RUhPUzIyUjErSU5KUUduL2NibXFvOXlpWm9KZWl4LzEzdDJibVZmQlFm?=
 =?utf-8?B?RVZHMkdmdkg5VUwwWWpHZUNSUEszS3BWMEl3OTJYbVlZMzdLY0FxS2J5d2FN?=
 =?utf-8?B?bEhUZFRpajVLTG9OOEIvUktMYS8zNjRIRG9LcGZ2TTZoUm1JOVlVTjRJZTU4?=
 =?utf-8?B?aU82VkJkWEtoVWVGVVRSN1lqNUtISG5ERHZPeGZBeTB2c1BaSmNpMllSemk1?=
 =?utf-8?B?K25BeDhiUVg5d2FwSXlZd0t2Q1ZsKzRRT3Z4VGkxVHZNMVVwUk1vdFA4Szc1?=
 =?utf-8?B?OHRmT2tJcVlZMEFXYXpWdHhjNUxaTHk4QUs0QnlwZ1dlc2lVbjNkTGt0NzlR?=
 =?utf-8?B?VEhiWGFPM0ZscHZxbEVtYkcxdFV5dm1hTGFOeTdWZ3dYeUQ0QUVsYlZwVG92?=
 =?utf-8?B?SW8wWXR5ZUl1ejRrM1ErdHZGZmZJNU55MWVPeXdBaWVzNjB0bUJZYUYyaXdv?=
 =?utf-8?B?VHAvZ0U3ZDN1cVdiaUswdGVxNllyWEp1QmlkZzBsS2RWcWpaZDFPRmViaGd4?=
 =?utf-8?B?Qkxhci9xR1VqWDBZakR4OFQ0eTdqTGs2V0k1MWpUNkFjRk9UNlp3MUZ3ZkxS?=
 =?utf-8?B?QUZ2T2djZ3IzTG90R0dHVXdYNWRyZHJVQTZ2aEJ3dVZzWXFJS0dxL3lXRWN0?=
 =?utf-8?B?WkFoMVhWTS9Sa0szdnd2alcvZE5rMnkyYjdSUlBmZ2xKR0pyWWoyVEZHQ1Vp?=
 =?utf-8?B?SVkyWTA4R1hsLzdkRDZ5NWlYNGc0ZGNVa2s0ZjQvWlVSeXRJWXVNM2VMbVlX?=
 =?utf-8?B?TmY0ZmZkVktBY3pTdDdnNGZtQjJHZ0R1ckRVaVRMVElBWTNpLy9lSWZFUUpX?=
 =?utf-8?B?REdnbndHeWthUVpJN1Rua1RFbktURUxsVG9nSUxNeFp0ZlZ6SmlkNlRkMDZN?=
 =?utf-8?Q?6WQRRrPnVpmdp2wc=3D?=
X-Exchange-RoutingPolicyChecked: PBfAvgI6rxwufXSAgkRETvuxtX/pdX1K1l69emEkP8dj5EJL3rAD5al2FVdA/h9zTCHZygv1ZTd7XVyebEY7RUCoP46p48OkUwqVcquxGqNCKlCqsGJhMhaCnv916WAgm8vaiaQA1DnwdSrnuLBz/yxHuJt+mFmJ8rEv4f1a8TG8Tc7jnOoO7a7YovVb24DamtUSYIPVsZtAdzUh+Afd5tTO4WfuUX2gk4GoJHBV5jGFkjDRmUcIgvjz3zaosDKC3BBJxYg3w8elKiLng23/7ob6AaZoVfOLvmrDoQiyHnee/NHWtD+gB9W5DSUsoXET/f9X5zaMKuuMTawxOD23pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d4c7d03b-23e0-4e48-3fd0-08df4faaa19d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:57:18.7103
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlc0EFzpRgpwJG5BNhs6Aq1g3k+6ZqVzxGueKj7kU7Z52Sg18pSp/aWIjZtDWk6D1ZoNBIvoOY8CjGi9bPLC1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6686
X-OriginatorOrg: intel.com

On 18/11/2026 18:28, Jakob Unterwurzacher wrote:
> On 12/22/25 08:11, Shawn Lin wrote:
>> When operating in HS200 or HS400 timing modes, reducing the clock frequency
>> below 52MHz will lead to link broken as the Rockchip DWC MSHC controller
>> requires maintaining a minimum clock of 52MHz in these modes.
> [...]
>>         if (clock <= 52000000) {
>> +        if (host->mmc->ios.timing == MMC_TIMING_MMC_HS200 ||
>> +            host->mmc->ios.timing == MMC_TIMING_MMC_HS400) {
>> +            dev_err(mmc_dev(host->mmc),
>> +                "Can't reduce the clock below 52MHz in HS200/HS400 mode");
>> +            return;
>> +        }
> 
> Hi,
> 
> Booting v7.4-rc3 on RK3588-Tiger, this error message triggers three times (I have locally added "clk=" to the message for debugging):
> 
>> root@tiger-debian-debos:~# dmesg | grep "reduce the clock"
>> [    0.585607] sdhci-dwcmshc fe2e0000.mmc: Can't reduce the clock below 52MHz in HS200/HS400 mode (clk=733137)
>> [    0.585625] sdhci-dwcmshc fe2e0000.mmc: Can't reduce the clock below 52MHz in HS200/HS400 mode (clk=52000000)
>> [    0.585636] sdhci-dwcmshc fe2e0000.mmc: Can't reduce the clock below 52MHz in HS200/HS400 mode (clk=52000000)
> 
> Should the error message trigger only below 52000000,
> that is, "<" instead of "<="?

Looks like it

> 
> This would get rid of two of the three messages.

If the message occurs during normal operation, then
perhaps change dev_err() to dev_dbg()

You could send a patch and see if anyone objects.

