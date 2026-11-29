Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795969061;
	b=QdicWH5BlQ3O7ZI5CQMZ/qIUv2iGRPg28cS077+zwMJwb225FO0XIr+OUmz82+FjnT/J
	 ruSuDMTXu6q+9vs70m8+F8zQdEKA11aScnFk0itusMr7/ZAPoyzYKx6qb+bEYaanK2ptc
	 G9BdE3dUYNfSwkqDb+5/fTHAVfQPBwZ2HPcSOrxUS54OdQDAUA8U1R5foKPFZ43V7CmnX
	 P9f36C+iABwGRWcT7oIfmxEpn1DuyiojzKCMBhtpY3t5QQ+yniViYW5kmjXR1UcsQ1yh/
	 yP5pewcl8nMjf+0JH5RU5RV35XGney9w9Be/HGvGs6yspiU6GN7sRCTBxLzP62eCQyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969061;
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
	bh=GEz8AF4k4rpwtFsjzUHvZgwHoysD/XslKj1q9QWJqt4=;
	b=Pjx8jCTT4o6GKoKM6RA+X8Jsg33H0bV3z4zRR9CogQjYEDRD78FvlymIcrPg2KMnDZWF
	 dW2/C3dq3AaqAmt/9GZmrK/pvI52lDvqPmk7dRF0ilM9Wey/b9CX+RL5oykStP0zsMokg
	 6GWVOf/TbSOpVy0hxhlzNt+WpaQTgdVJ44lpScJ+o+X5hQL1k9PNvredyG2oT7EJ6TzPl
	 HdVOPII2xeH4Ax5H+mvT//8W7OLLBNhKerYyNt/o8XnRDjoY3ft58HLfHD2+baJrTvehi
	 g1B8tZRK8OGxaxD8b7w48/KVQ62JLWu49qvBPGbaUxvrSrYprnNfRUM8LzZx4hVHZdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLuIYff0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC153606A31C;
	Sun, 29 Nov 2026 16:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC153606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLuIYff0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795969061; x=1827505061;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=w5oDG+5Rc/lulY6afP6oBGZ8yxP6RCnq5v3u/KG6SXE=;
  b=eLuIYff0A9dL/A6ccusTs34wdzvTnKXHZ5Wja3P1+JCd1AcZqrR0fjQ/
   CQb14HTAy/Sgu7iLZIeVhYsMPVeb/MbRIEsjPVsxbmXn2NHU0Hj2TWA8X
   urf+NoOuRDSGa5+y+RKBWktKcP9QzPsjouF4E8QBDL09qC5ZrwBjEyYC2
   OMMZNkfXnKoom5vDwmE3ygQ+Mp/PCLeI2aBWA6It68GahJbEHSYXc8MUo
   7AmObc36N7EjhTJodXCRdLfhtOta8tx1FRAHMSTcXda0J8pDSeqa25qcK
   wFOBbT6qbf5Xy3TuKDWKpXo4z9xo2RtMPOCTVVGT/CatiU8DxTpH2YKAu
   A==;
X-CSE-ConnectionGUID: ptBKf8GPSG6oeHZNfoh0fQ==
X-CSE-MsgGUID: fQ84PTUHQkmNrHGYDC25UA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4808924"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4808924"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:17:41 -0800
X-CSE-ConnectionGUID: vtvUGVcFTkW0eGbCnGRi3A==
X-CSE-MsgGUID: 0OMndeDtT2e9/ONLUVB4PA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13059050"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 08:17:41 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 08:17:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 08:17:39 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.33) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 08:17:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vMRFDt6+wr696+Kelv0wNzr0k3nfAzkQgxVVnN5Tdydz5jpooC6j6qxc4ahqfJakWlKyKY2upnV3+OVQoUTA1ujvCvyNmLKFLpzF5Hg978hKwt4rhJTWac3A3Sq72spV4bhZMhYisg6fsr+KkPCbCgJkWc3YmRoarnq7thhIrdTNDp5rzI9mRKZZ/lsSjlJWKNzH0Sod8B2IpWUBracTv/qNPv4BdYwc7hH20BCRJIvVh3eQMwjhfqLM2XzxU6dxVLX2VUUFuLVSeVov3HnFo7hRwoOlwj4Nyx964Wokbt6EQYC4V28OESyBSCJVS8xTGOfWQCDF/Sx9t3Xj3+Rn2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GEz8AF4k4rpwtFsjzUHvZgwHoysD/XslKj1q9QWJqt4=;
 b=mXUZv+BsVczHmRWsypsedILZiLMdcQ1r2Pv2F2+aVsEE2skhJrMxszMlXPDWHP4yQnGZaESr/on3im8STUorIp6xrTpoQC8r6KaS1MK5fJXMwpJy4pdGbPGi1udNDwlGs6d9DI4C9uya+ZbSp1kxwyeDHzKOpJs9e3JPqx+LjMBRg+CyC8yUk5WdkM0/Rjx49Gr7yHVivHZdmzbv8ShhTXycbPCixqhCBl/R5GB0Ai/1iwDqThYL6m+t39UwLHshy/3F0kKcw1POt+3Fp8XU+KdjBpxBI+YwaeS1kMZQZxueLSazQO1ETP7Z7Ys9ptyl2OjshFHzl4z8xCIrD2UCVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by PH7PR11MB5887.namprd11.prod.outlook.com (2603:10b6:510:136::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sun, 29 Nov
 2026 16:17:37 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:17:36 +0000
Message-ID: <a8b55eef-6ddf-4afd-83ec-b6c5f201dc34@intel.com>
Date: Sun, 29 Nov 2026 18:17:30 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: mmc_test: Set "cnt" to the allocated size explicitly
To: Kees Cook <kees@kernel.org>, Ulf Hansson <ulfh@kernel.org>
CC: "Gustavo A. R. Silva" <gustavoars@kernel.org>, Wolfram Sang
	<wsa+renesas@sang-engineering.com>, Shawn Lin <shawn.lin@rock-chips.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>, Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, <linux-mmc@vger.kernel.org>,
	<linux-hardening@vger.kernel.org>, <stable@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <20261113065859.i.967-kees@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261113065859.i.967-kees@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0140.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::23) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|PH7PR11MB5887:EE_
X-MS-Office365-Filtering-Correlation-Id: f30204b1-e772-4a10-0305-08df4e34480d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: mpmUCBWkj2SgBtV/KT0XrTNSM3Op5DVqZxjEDJSpJLD7WVnNEXK7BTApZE01y3+9qUFTRYXDlv/RQ7m9OB5evCEPjO3T2ZwGOWSNJV6hhpFLjkZUD3g7MYDhiCZ0rJIve4FOqUWyhEQZMin3Ge+gx0ZDZ56G99fGc5G0buxD/m8qfe+A+CvP6MS7IyzTEsujbdyvDdXDdYnvXK90/Jc5g45EMIk44OaGbTK3eQWjNjJQ2Wp3340ARsKamj5SluPAtznWIAh+HIUZIQ9bQ4ECELUfBnfw7mwYlqAMIjpB0CyVIulXyimwLPVFoqVBza5l/ftg26gim2IuiS+65XxRGGKt2M+Vw3s3sQu52iPpm+X1mcJFabR+IpihSXK29FXXrpoZKzH8YqPkyxpYgG/z1GBpfEocDc1EyYctTftZVJDLuyOBg1cEKp0WY86wBQogXuhR+r08zcjnEh7/Ecg0ByXS9R2JIKf+KQIsSlZnlsz8AlMZY8PSovpfV7b5TUoewV2vIfQEsnrAPp/AmbwSNtKaENspeqtGGYYY7OA/RohMLIRp6m50cOAJVuyJsMlfvb8Ka92OvFVq6KEHytFu8FmTq1Vfkyww5sTU+9Ka4pdBt2O/spQ6+AodNUW0L0IcDLRE3VlsOtMg1bYObUD2NiZ/JBlFpXXfOSO0dSSi0rw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zzdxdzc3WWtiVExmMXdJbit5MytEVktRaFhHMDVwaHRDRHhsZjZKZzRad0wz?=
 =?utf-8?B?TXcwcGsrRHFBQmVrOXU3Z2Z3S3RwQXpqWmlvVFlnM3k0NllQMTZTTlhOTmFK?=
 =?utf-8?B?b1Z2OEkyK2dMcEJDS2VEd3FNeGRQaU9rbFZkQXliQnQ4YjFZQytlZEdvaDk5?=
 =?utf-8?B?YW84Nk5qSTFpeDRUTFU5TDRyVHZiamkzUi9scWR4Tk9VNGVzK2tXbUJ3b01J?=
 =?utf-8?B?R3c5dE1tT1B3OEJ0UWVja0VobGtPY3ZKcHN1Qmo4MWZ5R2FKUkhSaGQ4NEda?=
 =?utf-8?B?NnJDNjhGUzZ0dnVWdlpSNjNJeFlzTzhQSzBtNjFTWWhHbU5aMk45NmgvSCtL?=
 =?utf-8?B?VFQrVndTR0VsSElhQ2duK1YzTHhyT1A3Y0crVWZ3YjNTcUYrUVVncjNhdysz?=
 =?utf-8?B?NXFOUzZiblpTeXk5ejJhcWJMaEFsdm1KTnkrazNEdlUzWTlDQ0U1L2NQYzRK?=
 =?utf-8?B?NFJBZFZxL3RSZis3UGlHTFd3c29ZeFpIWnZPTGxHS1FKQ0NSUEZlVTk1RkFM?=
 =?utf-8?B?VkFTV3MveHJBRW9UcUU0WFhzblRORHRMN014dFF0R2ZyL3MwZHN5QXNNVGJm?=
 =?utf-8?B?eWE2K1pzVDRmZ0QxQ0FqVDNkTkFIQVVDRmxXZFhjYVJ4WFVkSG1FVGVKTXRQ?=
 =?utf-8?B?dFZINy9OajgxRXlaOWhzVEs5NE1jc1h0Y0tJdGlWTm5ONmRDQmNjNEFlSWc4?=
 =?utf-8?B?NUdyeElwQWUxREVERURIUW5aRmdRNm5kZ0Y1ZVRIblpsQ1kwd2RHdVJFa3ov?=
 =?utf-8?B?UytSRDNuSmhrN1NJSVBDTEZYbHduMTlENjVhR012NTY4NW9tS2FqU2kxTEJB?=
 =?utf-8?B?eEJkZnNpQ3pNSG9YMmdCdDFZSTU4Tnp4Yy84VG0xVWlJUWFaN1hUZEJSVVZj?=
 =?utf-8?B?b0RYU2FFTmVJRFJGWEtmcGlPOTZPVi82djAvb2dLZ2dZaklCQWlUWmo4RHgr?=
 =?utf-8?B?WDVTbHlLZ0hOVk56WTFPYU1VK0JBYit4eFRZRnBtZTUzWTdxb0hCcEVFRnhp?=
 =?utf-8?B?RUkzeVU0eEcyQTZuY1V3YzBwb0RCbUcyMzNpbE04Y3VzTEUyTFl3TDJrVHRx?=
 =?utf-8?B?TXlmem9jaWJQaE91MERiZ0MrUC8reDRETTMxQmpPL3ZYK3FKTFdmd0V4cUV3?=
 =?utf-8?B?TkVpYjY4cFRNbjJQcTc4VVVqWW4rVHJSUjV5N2N6RWl4VU1URkhVV0EvZHZQ?=
 =?utf-8?B?ZU5MZU1DT29iUCtOY1VpaUh1OWVscTlJVlV3VlQ2RTluNVNVbDREY0g4d0Q1?=
 =?utf-8?B?MzYvZS9IYnY0dExyZnpjS3ljb3o2QlAzVDBQYUFoNVU0TVJFd1VkdzlSR3Vn?=
 =?utf-8?B?WDNYa0dEUmpUNzhySDA3YUZ4emJ0MUF3N2lrSStxcTgrOFQvZlkxUzZqNjVy?=
 =?utf-8?B?NXNPRlpCalFiUWJWcGwwQXAvcktNMVZQVktpSXNFOS9hMXdxR3pySlJyQzBV?=
 =?utf-8?B?U0tkZndIY3NmN08yVVdpbUJUbERaYm5aaDVQKytneHcwY25JMWkyaUZVdTRU?=
 =?utf-8?B?QlhSVkhBUVp4TFRUUlhSRm83YU5MN0hXQ084MnF2SDZvUXpudWdWOUN2OE9V?=
 =?utf-8?B?TktSVW54alJWU0Y2U1ZQYzk4UmlMWk5tY0xjWldnbmlFZmFOUWxJcFhrWEln?=
 =?utf-8?B?cWZYek1SY242cUE3V1JTaVRyRDlzVmQrTWV3VkRGUEJJZE01TXNjYlVMQVQ2?=
 =?utf-8?B?OHpRYnQ5UWFQbzludG1yQlVpSXIyS2ZtZ0g1cmhmZE9wRUJwRDR6c0FjbkQ2?=
 =?utf-8?B?YzJJbmVSZk1Wbi9aY3NVYUxRQjRyTElZU080N1gyTGN3TDBMNXlZcUorem5Y?=
 =?utf-8?B?RS92YVVPRFVoSXpLWEJaOGxLUy9hek1ncnJoL2xRRDBsdlVvR3VrWUY1Q0NZ?=
 =?utf-8?B?L3BVRkphWGpYZTQvYThKNWExYUN0RlpZSS9WNEZVSkk4Vkl3QXh2V0xYREdw?=
 =?utf-8?B?SW10US9Vd2V6OWhiRmhvVWw1NTNYS1N1d0V5VG95d2dzQXI3TUlTWWpUV1Za?=
 =?utf-8?B?ZGNWQkxqSDNLcS95MDd4ODlWM3NQN2JRQmlkbTNNNitXQUNIdEVoQXlXcVVz?=
 =?utf-8?B?NUl0bFI5bGlCLzg5YnlmL2JUVkFvUFAwVzJuWkhKRCtnZzJzYUEyS2VXeXNk?=
 =?utf-8?B?YmFhbmk2SjJuZFFEa2xQZ2FiVmZGcUxRR2xlYU9HejVkVDA5UmsvMEV3cDRR?=
 =?utf-8?B?WWlWMDFwclprdkFlS0YvOWdQdUVhekdna3BXRDE4N0VZRDBjRUVvMFlud2xy?=
 =?utf-8?B?Wisxd2g1NVFHaHpucVMvZ3htSjh2MEE0VzNQdzdndzV3eWxmNWpXejZhaFpT?=
 =?utf-8?B?aVEzSFBBVGMwYTNPbWt2T1puNWZReENXbjBWNkFjLzlaQWpwWUtMT3VDK2pM?=
 =?utf-8?Q?PY8UsFy5RtxqT0HE=3D?=
X-Exchange-RoutingPolicyChecked: Xl7JPGT0VNrndcq4E0V8ZtqqgbHgRVc5LVQuLL82wLOE9nTddOHPe00fyOgijGa9tJDCGW7Utr9WISy3YYhKRbJkczdVCerDKQEqMHc4eq/lCoj1YJZZN/JTlc4XRbQ1EBrzDFNi1VhOuXPSnZQ/l8j0P+9eEr1k/Nu94qvIiEPs+DH2U8+F1CIIDbmenGN0xVFB3u2kyN/5FMsQGPrdslnl4eIQPqRasL67mXVcXhZccsIkf/7peLMazIRSPmeFL0usFPkJ1ktQ6LiF0ctlPxJjIyxVuxkKmtKt+pFGlVcYG9wFGrFlkk5EonuKJK33oulcqDgiH44wEkMsT6RJiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f30204b1-e772-4a10-0305-08df4e34480d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 16:17:36.7311
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vgo7kNzNLDBdI4QVjrVMP7D2I9FukksbKH9RUNuqCGORBB9PlPQSXz7zMMotTokrUvmivYiXtkzby6lAsbqpUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5887
X-OriginatorOrg: intel.com

On 13/11/2026 08:59, Kees Cook wrote:
> Since commit c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling
> after kzalloc_flex() conversion"), mmc_test_alloc_mem() bounds its fill
> loop with mem->cnt, relying on kzalloc_flex() to have set it to
> "max_segs". kzalloc_flex() only sets the __counted_by() counter when the
> compiler supports __builtin_counted_by_ref(). Otherwise mem->cnt is still
> zero after the first segment is stored.
> 
> Set mem->cnt after the allocation, as that commit's description intends.
> 
> Build tested ARCH=x86_64 defconfig with CONFIG_MMC_TEST=m and W=1, with
> GCC 16.2.0.
> 
> Fixes: c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling after kzalloc_flex() conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kees Cook <kees@kernel.org>

The kzalloc_flex() and mem->cnt usage is confusing, but this fix
works so:

Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/core/mmc_test.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..aa30df9d33d8 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -357,6 +357,7 @@ static struct mmc_test_mem *mmc_test_alloc_mem(unsigned long min_sz,
>  	mem = kzalloc_flex(*mem, arr, max_segs);
>  	if (!mem)
>  		return NULL;
> +	mem->cnt = max_segs;
>  
>  	while (max_page_cnt) {
>  		struct page *page;

