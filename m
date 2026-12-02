Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197864;
	b=sTrRchkMCXoo7cNcJ/Zpndc740rHPOlfFem8Crhm/5pDIDTXAcg0My1xVmkXKdqNrcB6
	 9Hf8y1TpsrTP/PKcH6Q7XRkXKn8Rr5oRGK4Zjyve2ph7wfXhgIPXU1oJXujjm/7xDwtPY
	 5uGaBh6NVm1SLA7OFZXkuQ89vR44WALCgsplW2bBsbS2F3BiLURlVmrlMYh3brDLD4m4j
	 FcEtFaZ89JaIOF2jUuJ26CJ0R01ks02tbnXTyyOaVFBQHUgNyKybJ7Kw+kzP1rjia4dgk
	 P65jgiY3+ZIAg02/s8ZKbEI6zCjTMEw5N8vEhQI1Qv3CRwGvmWMHpopxlMrC3pjm3hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197864;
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
	bh=EpAi8j7xk0EnCUuI9LtlPTYjDm4qPjuNV6KqA4bKy1s=;
	b=elOgo5sRReQNMza33KoDNXKfeb5MJBSUSIbaL5PghB7pcckAGeNtRT1AhpUPwpgvK3nh
	 afc/dvMiF6oYkC3lMZ95d6S8bGKKrxlH36PWOT7EXQZdatj7/jWLIRajLLV5B69ZWVsoU
	 g867xYxNcsGcQglgQgN6NpYJDCJL982lrkkgm7Euj4lP5C/IcK03AfAGm9nyn41oq2L5L
	 SstlpKnoEBRWblsRGXNTE3RdaQcL8npOB/mBfb1cH31i2WdUyA+UITGgqJ8N/U34Mn5c0
	 yhszx6DFXou3ZEj+lHsALAo3j0FGbQ4OKxVtXbMGnTCbii3x+pw3ZRGZ4QZEbam634A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GWsXVhPO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788BA606A31A;
	Wed,  2 Dec 2026 07:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GWsXVhPO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796197863; x=1827733863;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=EpAi8j7xk0EnCUuI9LtlPTYjDm4qPjuNV6KqA4bKy1s=;
  b=GWsXVhPOgFUw0Bt+JGKX6lut6J3IaMQ724DEwaGCEy+XDQDcJnuBB/tz
   ERHcG6VgzowaHvGvwnVOIgFhRWqFhBDAV17S1pJ4K0O5FXpDr/kk8w2zf
   qSsoR0i33MhpeEPzIX4trvlVmzLTakS4xrgwEaFkAabg1XMPiCgNx0fzd
   njsDK+SMgeFQ1LzQxpQkfbhXPd96sQ/Db2YGY+Icez571f4i1n0kmNqHK
   quGz5xAgAKHs9d53m5OX1C1rTjLG5VDz/Ql0RijKC7SjeJwqRpoFl9oFh
   MtNjBmDnPbiFzftC72se+Z5InQ2jkAJ18K4wgM66ArSglOp/uXwMit1sb
   A==;
X-CSE-ConnectionGUID: 0iNs+mbvQy+h6MzpnlUPtQ==
X-CSE-MsgGUID: jF+r28IxQN+5OPsn58laDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5209918"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5209918"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:51:03 -0800
X-CSE-ConnectionGUID: WrVc1meoSI2i0me8evs9lg==
X-CSE-MsgGUID: 7I2w5q1MRsOcWJt+pq4nMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13831066"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 23:50:56 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 23:50:52 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 23:50:52 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 23:50:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ESXEDCNoKmxCnmpqvmjwaGWn68WuKy7i7zPn30w75ttz7DSnzhvbKCbecAc3gGN5jHWOnsBqKEHpf6F8g06SfOvayZk67NWV1maWJRn5McuSGr84QsLK2mXu/G5KyqjQ312HTMWum+cWKOu9PugjAmNSNZz4MY2Kk13wRRR+MSRvLX4EOha9wCT3h7DAnU4Q1sBXdLTJ7tgHGPecYtBAT2PTWIYlhtDgXEnRsLpKeD97pIsnnuwiBVjc3F0VoguKVwD6TYpVjYTwyYdlQeEeqCajkTY7j1m1vVh1gNGRmahhZe3FUUJZaMeysisfnJvsWw3W3yW8Zos5eotJw4STpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EpAi8j7xk0EnCUuI9LtlPTYjDm4qPjuNV6KqA4bKy1s=;
 b=YcLj97yqBM2VEWqiy6E3jq1WgKm5QtcpAt/y0RSln+/OduV1oHoq9SzMRCLHSjdzyeS3AO/486yS65YWZ+33xfxRaSIcitfAIlPBkBhrz33lpZHtK+KuRNmuTYdP+0UvY/Fr5et6HGTPbOwBNfSsNE8rVfJba+EgumccNWfW0AnKmAzIsNixzo3oqkX9vH1A654EjkEp+e8cf2SNdVpDUUl2ccm/AcGHNUy4/gmNCiDBBcr/7QKkUIwOrCQ2rdEl+mTkoEUJeQAuHa1QwexsdYALup6UH8KyAPCwBWNipdVlL4Q4shq60Qw0NoBdydrsNIprkt4YOUCj3UbNji1lcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7215.namprd11.prod.outlook.com (2603:10b6:8:13a::13)
 by CH3PR11MB021866.namprd11.prod.outlook.com (2603:10b6:610:365::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:50:43 +0000
Received: from DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7]) by DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:50:42 +0000
Message-ID: <cdf7f33f-9383-47d6-8482-cb415572a889@intel.com>
Date: Wed, 2 Dec 2026 09:50:31 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read
 path
To: <tze.yee.ng@altera.com>, Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
	<linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, <devicetree@vger.kernel.org>, Ulf Hansson
	<ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-3-95a94a0aaaf3@altera.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261119-sd_cadence_ddr50_v3-v4-3-95a94a0aaaf3@altera.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB7PR05CA0089.eurprd05.prod.outlook.com
 (2603:10a6:10:36::25) To DS0PR11MB7215.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 09f2e7ad-72cf-4002-57eb-08df5048f731
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|10067099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: IX3Q0nKViM7dNw/Rr9YEKtLJeH+d8iSW8IrtCY1r7KkoA+F4Drx9mnp42m+GXCefAltKy13EWiiWjiaoUBeOYGFGnxxLGiTEa890Tb2KAEMchH1q+o07O1+sUF9XS7mDKs90Mob43Y/cZphTIClVXeee6IDKCxnpkHPNpuf/ntYbMigTiLjgRNQT8s441X7iqGZoX6kZ3tZuFhx1QwBHifUIpGnOSNAISt8mxoHXDKXijQkbEoLYUHPKSWSQzQALHuGOJHwWKVspXfv9XwvX+opXTFvv1gjthcoav8QqyMxsJS8xMqceQrn5tyx5l/+toOGYgqUP8HSM0aC9fBrJcAD0F9/iVxqaZSd0cNV9julUAAIOI9rB/TtwAeeE1S8Z2Ukv6AxYI+7xOAMYJgwb6fpuNUsxkGIbH9uMb89tGngCf+gw3uMQRQQEguac2Q1AWuiCB5Pd890ZyTd8l1HWAEw2e3QPmI6eyqi6+oM3wXR3QiJLfOPqcAvKXFluiSk22k6YtDlEQTG9GO2LqK3VBXZG/cxJ90+o8nqj64OrZW2wE+U3ANyFpR1XM3f8KrubxulFRz8vIZEpU3vR2bsfICeyeZsgs96CSDh8kzzbx0blI2HkXEkQScBOh8WpVTJ9qAfjKF4s/q68+bxuM2UXfc4aAWiNHR4EqneCCfiUIP4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7215.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFM5SVJsNUtwR0dpQ1AwYllHOUl1Wk5UdEpaUHg5RFA0dEhzRVFCeUpYYXA2?=
 =?utf-8?B?eFNrbFBjNlpTTGtCSWE4KzZxcW9YUm9zaFJBcVNMSGRZNDM5UU1kRUgzanQ1?=
 =?utf-8?B?UGkwK0NROTg1ZzlIcU9yMzN1Uzg0Zkp2SjlJWEZXUkNnSTFJbnFYNU53S04v?=
 =?utf-8?B?bkZ1cnd6QkFQSjZxMTcxUDJ4cmpLcGxIbHFNVXJaY1pGZ3cyZzRaNDB0eFQ4?=
 =?utf-8?B?ZGpYMS9YMVRJNVZwaG84QTk1MHF3bGgxRzVFMzk1T3dVOFVmdGV1UStrbkRa?=
 =?utf-8?B?OEprdG9CaHlXZWt4a0E0M0czdnR4MXg5K2pjYlVYZ1k0YmQrZFk5MDJGWTJ5?=
 =?utf-8?B?Q3hhZGZPVGdReWxURXdWR0lFUGQ5SDlkNXdwbkFNekVBV05zYTI1T25SWnho?=
 =?utf-8?B?R00vQWhCUDVBbkI3dmdsSlZUTms3dHJmMVNaQWNKWWI3Rnd0ZWl4djNKR0tB?=
 =?utf-8?B?ZmF5a25oSjhvQ1JDRitvV1crdWJVekJMdTNDRmhoVjNJTC8wRnRvWmpVMHdR?=
 =?utf-8?B?ZUxwRy9kbHBMRmN4RmxOS0FHVzBVYzl6eWl6OUpNSkRXQTlPTnFFSk1XTDR4?=
 =?utf-8?B?cmpmek1sV2QrRDRHTXRRRnRWenkzai9wQ1lHWWptQWJpNDN5OEt1UGRFWllB?=
 =?utf-8?B?UHd6TkV2T1AvaFpsek9tWFZrb1VZREdqa3Z5NzQ4dmdOVXp6dkRJTC9OL0lT?=
 =?utf-8?B?aFFpZXp3QkJLRnNnNy9TUWh6Rk0rM2NYa3FuZ0FrMkc2YkZ4eCtpZW51NU9z?=
 =?utf-8?B?THdPODRsbmdDWTByZXpMQlNHSnJSdEYzRFA4YjczcE9mTzhNWURUNU1RZ3J1?=
 =?utf-8?B?UHVCTEpOZmFyb3B1OFROZ0pyTlU1NlBHVjFPb2N3TDVNM1N3MWpEUnJwTUR4?=
 =?utf-8?B?MFV2ZmtiSVRoR2FTZXk0eGhsK1B6bktISFFqZTdmeHk2ZldMM2Q3NWZGODk4?=
 =?utf-8?B?Q1llYlUvYXorZ3JtZXo2RUJNem1ESmY0UVNIbDcrQldVbEFEa1NxYW5UM0VT?=
 =?utf-8?B?UXhwWndlcUt4bityakY1ZzFGMnFKWTBhbk52eFNQVVZmYmc0MWltbEdRekta?=
 =?utf-8?B?RlBMZDREMkpnR1hQcG5lZnJBUkpxMkZ3SlBvemRobWZxMTZrcnJqTGlQUXJD?=
 =?utf-8?B?T0hqZUh5UWM3SFdsdm5MQ2VvdytEaWVnMWFNV2YxNTBxQjRNcWorS3BnL2N1?=
 =?utf-8?B?bjVKVjg1RDM3MFphZlFFS2RWRTNNYjVGV2NFUHdrUWJtOS9pNFdhWWZDNSt2?=
 =?utf-8?B?akJnMVNnR1k4UUZwR2ZoNENxU2paa0JQLytNbVNmcDlYbENFN3FDcE9hdmpV?=
 =?utf-8?B?UXlmVG1HbHVxK2kyb2VmbHpuQXYxQVhTd01seEY3ZEJCV0U2V2RQK01OTXA3?=
 =?utf-8?B?WWY3cVJyOGVsdDZpTHpYM3MvZ3ViaVU5SVQ5RHkxT2JQSmhLUy95NkRsTUhH?=
 =?utf-8?B?czAvb3krVnI0WEZCU2p1RHhTM1NyT0JUZWtVdFQ5eCtDUkdRWjE5VzNUbGpG?=
 =?utf-8?B?Mk9zTkdLVm10SitxQjJmMkVraGRwT1R3ckEzZHlkaGN1ZCtQUEJwQ2RVRUth?=
 =?utf-8?B?UVB4RWs5ZVE0OTFaSDBWZWVkbmw2d2szOUlDUWloWG1PU2tqM3UvYUxkL1Fj?=
 =?utf-8?B?V1dxR3YzMEM3anArYzB1ejRvcHExNlNtcjJaeWJuVUpXM0w1OXlDRzZ5Z0wx?=
 =?utf-8?B?RCszUTU2T3dQZjhkTyt3QTJRNjF5ZFk1YlptM2NkZ3dENHVqcDRud245blQ3?=
 =?utf-8?B?Rk9kbjFYbUhKYTZCQjNjR296N2YxQUJVc0ZpRmtmK09xQkhGOVhYMjd3NGMx?=
 =?utf-8?B?Lzk1dXNFVHVkaDd3aHZnd2dZRmhNM1pGM3ZUZ0pkbWpxN1pGTHRlZktHMnl6?=
 =?utf-8?B?L2NJdjlQNWFjL2F2VFQySTMzN0hkUEcxbVJnSTFZQitaaFErVEUzWjRMeSsv?=
 =?utf-8?B?RXllcXFoZzUwVTRva2lURko5eTZ6VHQ5SFhrUmNrYVR6eUpqOFcvdmhPOWZ6?=
 =?utf-8?B?RmIrUGJCcDZFRXo1WEoyZFd4cExmL3lySVhtSlU0UDZKc2ZKUHlncEdpZDh5?=
 =?utf-8?B?OGNhdXBrcjJURGZXN0lrOVNTbGJFTHVWd1dKSGluTXB1cGEvSytSZlBoRVFt?=
 =?utf-8?B?cVhaNW93bmJkb2NPcDB2NTZkU3l3RVdWdGdmT0FsU2htaHBsZVBxMVVZckNT?=
 =?utf-8?B?K3NseEpuWGFFeVJqZDhUblQwaUJIYS9yRzkwazlJTnlYSENoN0poMHNEVU40?=
 =?utf-8?B?d0duQ09ndUNWKzVkM3d0aHlmNVVTUDNOeUhHdEcycXVoa1FLT0w3elpLRi8y?=
 =?utf-8?B?RWcvV3ZIUVo5ZHkxRnY2eEswbFE2dEpTTzdYZkpFNktLRnoyQWxZbE1LbG1H?=
 =?utf-8?Q?YCiw7u+yNR/o46qQ=3D?=
X-Exchange-RoutingPolicyChecked: ijDiNlQ6YNh13JIEb0tHgSNUDR5dzWXdK64lq7DTJblMPPaV1xkkkY3MUgsCHRv84aBcH21tw6Sjxf66P6ZlIgfB7iq/uP1n1Y8uEi1gUTCJvSVbvA0Qw3vveBSFPhzyZoFbcEmcCkZS+6jAf3Qjsy0XWVXHqSofRX7aVxXFcP7wOAbAQ3tfYwtP8ncSf7aVKWFu2fe9xvd8dEOuf2UY3lZlLAXrUVxsqOAQ5MVdmIPlZTdID3Ul+JqQsGwW7ZQlhFHG37PpmPFiJlAKaPScE5+G7LuIJk4wVsLeKrQQb2QzEmltEFHUjM9NW8wTVMf5g/MSoOL74S2Z9LeIuvtypg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09f2e7ad-72cf-4002-57eb-08df5048f731
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7215.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:50:42.7460
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: But8BZsjUvf2x0LcDz9ZNRgmCi88z/W3wFg7y3BGk5ZYrYSb2SjTXdKkogxbI1xmVpcQU6iF90MYHxY6fUSkUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB021866
X-OriginatorOrg: intel.com

On 19/11/2026 11:45, tze.yee.ng@altera.com wrote:
> From: Tze Yee Ng <tze.yee.ng@altera.com>
> 
> DDR50 and DDR52 have no CMD19 tuning, so the SD6HC extended-read path
> relies on static PHY settings. Two things are needed to make it work.
> 
> First, PHONY_DQS_TIMING (phy_ctrl_reg[9:4]) was left at 0 in every mode.
> In extended-read mode the RE# (rebar) pulse is held high for half an
> SDCLK period, so its width in clk_phy (sdmclk) cycles is the SDCLK/sdmclk
> divider / 2, and the field must hold that width minus 1 (0 otherwise).
> Leaving it at 0 in extended-read DDR duplicates one DDR edge and corrupts
> reads. Derive the width from the clock divider so it tracks the
> integration rather than a hard-coded value: e.g. 1 at divide-by-4,
> confirmed on DDR50 hardware where 1 captures both beats and 0 corrupts
> reads. The field only takes effect when the fabricated phony DQS is
> selected, so the computed value is written in every extended-read mode
> and clamped to the 6-bit field. This timing model follows the Cadence
> SD6HC PHY documentation.
> 
> Second, the remaining read-path knobs need board/SoC characterisation, so
> read them from device tree at PHY probe and apply them in the
> extended-read DDR modes (DDR50 and DDR52):
> 
>   - cdns,ddr-read-dqs-delay: read-DQS delay as a count of DLL delay
>     elements (each cdns,delay-element-ps wide), written to the 8-bit PHY
>     field (0-255);
>   - cdns,ddr-no-lpbk-dqs: fall back from the recommended loopback DQS to
>     the fabricated phony DQS.
> 
> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>

One cosmetic note below.  Nevertheless:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> Changes in v4:
> - Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
>   device tree)
> - Derive the PHONY_DQS_TIMING rebar pulse width from the
>   SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to the 6-bit
>   field) instead of the hard-coded 2 clk_phy cycles, and apply it in every
>   extended-read mode instead of only DDR50/DDR52. 
> - Dropped the cdns,ddr-phony-dqs-timing override. 
> - Stored ddr_read_dqs_delay as u8.
> - Dropped Adrian's Acked-by from v3 2/4 since the patch was merged and
>   substantially reworked
> 
> Changes in v3:
> - Read cdns,ddr-read-dqs-delay directly as the delay-element count and
>   write it to the 8-bit PHY field; dropped the ps->element conversion
>   (divide by cdns,delay-element-ps) and the FIELD_MAX() clamp.
>   (Krzysztof Kozlowski)
> - Hoisted the repeated DDR-mode test to a local bool. (Adrian Hunter)
> - Removed the probe-time dev_warn() that validated the firmware value.
>   (Adrian Hunter)
> - Unwrapped the of_property_read_u32() call to 100 columns.
>   (Adrian Hunter)
> 
> Changes in v2:
> - Updated patch title to "mmc: sdhci-cadence6:" since it touches only the
>   v6 PHY.
> - Renamed the properties to cdns,ddr-*.
> - Read cdns,ddr-read-dqs-delay-ps in ps and convert it to delay elements
>   (dividing by cdns,delay-element-ps), clamping that quotient to the 8-bit
>   PHY field. (Krzysztof Kozlowski)
> - Read cdns,ddr-no-lpbk-dqs via of_property_read_bool().
>   (Krzysztof Kozlowski)
> - Dropped the v1 per-property range checks and redundant FIELD_MAX() write
>   masks. (Adrian Hunter)
> - Apply the overrides in both DDR50 and DDR52.
> ---
>  drivers/mmc/host/sdhci-cadence-phy-v6.c | 52 ++++++++++++++++++++++++++++++++-
>  1 file changed, 51 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-cadence-phy-v6.c b/drivers/mmc/host/sdhci-cadence-phy-v6.c
> index 22d56bb46d75..f3a878e86f9b 100644
> --- a/drivers/mmc/host/sdhci-cadence-phy-v6.c
> +++ b/drivers/mmc/host/sdhci-cadence-phy-v6.c
> @@ -126,6 +126,10 @@ struct sdhci_cdns6_phy {
>  	/* Active delay element (ps); doubled when one SDMCLK requires > 256 steps */
>  	u32 delay_element;
>  
> +	/* DDR read-path overrides (SoC-specific) */
> +	u8 ddr_read_dqs_delay;
> +	bool ddr_no_lpbk_dqs;
> +
>  	/* PHY_DLL_SLAVE_CTRL register fields */
>  	u8 cp_read_dqs_cmd_delay;	/* bits [31:24] */
>  	u8 cp_clk_wrdqs_delay;		/* bits [23:16] */
> @@ -142,6 +146,10 @@ struct sdhci_cdns6_phy {
>  	/* PHY_DQS_TIMING register fields */
>  	bool cp_use_phony_dqs;		/* bit [20] */
>  	bool cp_use_phony_dqs_cmd;	/* bit [19] */
> +	bool cp_use_lpbk_dqs;		/* bit [21] */
> +
> +	/* PHY_CTRL register fields */
> +	u8 cp_phony_dqs_timing;		/* bits [9:4] */
>  
>  	/* HRS07 register - IO delay Information */
>  	u8 sdhc_rw_compensate;		/* bits [20:16] */
> @@ -505,6 +513,7 @@ static void sdhci_cdns6_phy_calc_dat_in(struct sdhci_cdns6_phy *phy)
>  {
>  	u32 hcsdclkadj = 0;
>  	bool strobe_dat = (phy->mode == MMC_TIMING_MMC_HS400);
> +	bool ddr = (phy->mode == MMC_TIMING_UHS_DDR50 || phy->mode == MMC_TIMING_MMC_DDR52);
>  
>  	if (strobe_dat) {
>  		phy->cp_use_phony_dqs = false;
> @@ -517,6 +526,33 @@ static void sdhci_cdns6_phy_calc_dat_in(struct sdhci_cdns6_phy *phy)
>  	if (phy->mode == MMC_TIMING_MMC_HS200)
>  		phy->cp_read_dqs_delay = phy->hs200_tune_val;
>  
> +	if (ddr && phy->ddr_read_dqs_delay)
> +		phy->cp_read_dqs_delay = phy->ddr_read_dqs_delay;
> +
> +	phy->cp_use_lpbk_dqs = true;
> +
> +	/*
> +	 * In extended-read mode the RE# (rebar) pulse is held high for half an
> +	 * SDCLK period, so its width in clk_phy (sdmclk) cycles equals half the
> +	 * SDCLK/sdmclk divider. PHONY_DQS_TIMING holds that width minus one.
> +	 */
> +	if (phy->sdhc_extended_rd_mode) {
> +		u32 rebar_cycles = phy->t_sdclk / (2 * phy->t_sdmclk);
> +
> +		phy->cp_phony_dqs_timing = rebar_cycles ?
> +			min_t(u32, rebar_cycles - 1,
> +			      FIELD_MAX(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING)) : 0;
> +	} else {
> +		phy->cp_phony_dqs_timing = 0;
> +	}
> +
> +	/*
> +	 * Loopback DQS is the recommended read-capture path; allow boards that
> +	 * need the fabricated phony DQS instead to opt out in the DDR modes.
> +	 */
> +	if (ddr && phy->ddr_no_lpbk_dqs)
> +		phy->cp_use_lpbk_dqs = false;
> +
>  	if (strobe_dat) {
>  		/* dqs loopback input via IO cell */
>  		hcsdclkadj += phy->iocell_input_delay;
> @@ -680,10 +716,11 @@ int sdhci_cdns6_phy_init(struct sdhci_cdns_priv *priv)
>  	sdhci_cdns6_dll_reset(priv, true);
>  
>  	reg = sdhci_cdns6_read_phy_reg(priv, SDHCI_CDNS6_PHY_DQS_TIMING_REG);
> +	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS;
>  	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS;
>  	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS_CMD;
>  	reg |= SDHCI_CDNS6_PHY_DQS_TIMING_USE_EXT_LPBK_DQS;
> -	reg |= SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS;
> +	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS, phy->cp_use_lpbk_dqs);
>  	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS, phy->cp_use_phony_dqs);
>  	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS_CMD, phy->cp_use_phony_dqs_cmd);
>  	sdhci_cdns6_write_phy_reg(priv, SDHCI_CDNS6_PHY_DQS_TIMING_REG, reg);
> @@ -715,6 +752,8 @@ int sdhci_cdns6_phy_init(struct sdhci_cdns_priv *priv)
>  
>  	reg = sdhci_cdns6_read_phy_reg(priv, SDHCI_CDNS6_PHY_CTRL_REG);
>  	reg &= ~SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING;
> +	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING,
> +			  phy->cp_phony_dqs_timing);

Unecessary line wrap

>  	sdhci_cdns6_write_phy_reg(priv, SDHCI_CDNS6_PHY_CTRL_REG, reg);
>  
>  	/*
> @@ -863,6 +902,7 @@ int sdhci_cdns6_phy_probe(struct platform_device *pdev, struct sdhci_cdns_priv *
>  	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>  	struct sdhci_cdns6_phy *phy;
>  	unsigned long val;
> +	u32 read_dqs_delay;
>  	int ret;
>  
>  	phy = devm_kzalloc(dev, sizeof(*phy), GFP_KERNEL);
> @@ -901,6 +941,16 @@ int sdhci_cdns6_phy_probe(struct platform_device *pdev, struct sdhci_cdns_priv *
>  
>  	phy->delay_element_org = phy->delay_element;
>  
> +	/*
> +	 * Optional read-path tuning for the extended-read DDR modes (SD DDR50,
> +	 * eMMC DDR52).
> +	 */
> +	phy->ddr_read_dqs_delay = 0;
> +	if (!of_property_read_u32(dev->of_node, "cdns,ddr-read-dqs-delay", &read_dqs_delay))
> +		phy->ddr_read_dqs_delay = read_dqs_delay;
> +
> +	phy->ddr_no_lpbk_dqs = of_property_read_bool(dev->of_node, "cdns,ddr-no-lpbk-dqs");
> +
>  	priv->phy = phy;
>  
>  	return 0;
> 

