Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287876;
	b=Dm9iXxK/NQ1UaGjdP5lpn7jg7QbDLgskfzuoNx+mq6EUMJZAH5XcaxSjylTynGG+gdLh
	 p66an/zWVFIzCRYwHoKoQnZl/1eF173AZ9gTlBfxX/liHJxgKFiidnOJML4HBESMKLW5L
	 CgvVn24KVGOi1nDO3I4y7YHd6ZJQewAVcZwczQojHC4x4iQuSWaDcnckJmmU0sJqG9nRE
	 xaoZ9Tu4f2tNfwYeNVv7o7Wzez6P0WUYDUSK2JcnLvbF9AJBMl0kKll1gDXVWIyIzDSbE
	 zHJLoCZDGHU+kHwg7CgZt44KvWZJz6y/vbFRvAccJrwrDQtV0OvY1uvT06rC4poRqBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dmtn0JChmhYCwx32C+fq2gN2QRGhDlIkQ4YAFOK979M=;
	b=d7eIjdejMSUFUZNJOaRr5UPCEi7g0dqu7arySnyNMaiPBag3l9hPeVtIUDpgeFkarb7O
	 YgDKqukjTDespJAUsgfY9iwkDdS0Y/ZQ1RG9Pq8CDlpC+/8LxmGftn0jrcc9+QqWTlnlO
	 mtskg79svbmsZo8jSPrvwDx8JiciTzYN8j8IVG7PpfAUKdGmHsg8t1rFrQpSdpWnN1ktB
	 E4fQFa6naDXG2Iw2HjJoGBxl45jWlxyuqN1wSUAv+rZJZOr3BmHOVf/Tw4M47lOdsoIQx
	 UR3pMgqNnIFqam35CZDOS3apH9i22U1fSdRMbvtau4iE6GI0Wqt88k/pPqrIaZD/UNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=flKcmqXK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.50
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010050.outbound.protection.outlook.com [52.101.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE290606A32C;
	Thu,  3 Dec 2026 08:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE290606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=flKcmqXK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b95PX4xBDh4nKEH920I40LHCBJRhPgpgO1FxXcuy35R69mV1CIW7B4T5SXWrSjFgJ4KRubtc1Yp9XnlNrcfc2rLCZztyBGJrYEoJtHrRO3l04sQG35bVjafGyiznQO83TQFKTfwOJUyZWr8b8ckePSqaJuZupgqPjs4OYlSCa3VMMuVAgJaQAauvgSntaftNrCboyRb1i6ITvsnSOZovYFzkCpZ7ZDzRcMOYECOJTHE0eLdDV5CCkt9Qg+x/kEh/siu5BNwvNbITY/dv4aN7H7tusOIM35NB4BvzXAFAe+z0nyLzYqTFVDfE131/eiOKmFl8hT/6MoSFg8ZE+gldIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dmtn0JChmhYCwx32C+fq2gN2QRGhDlIkQ4YAFOK979M=;
 b=u8AtmRGVcRysRoePV95TcfBOl12cIstFa4Zz288CII4yrreooWZYVjy16k5ZmSX/+ceYmcBYnRbqsCwsz7buiCDlmmJozkFFdU6K4GJMCDbuBG6ZlMALlDnXvq20R2a2UUz4dYSz8bHUx+tM711gPFc7lNT8H7s2pwLc7JO8KxWhpPsj5zF7u91XkoFuYZn5NDAPv/3U26b7/7gIa+IgPAyYzC3MIlUK+RqorWVRPf0q79+mTFeFeOYeAimkUWW+4BSYpLJFCbeLMRaUsTKNlffC20B2GaWxYHoCfBHoPqxGYRBxYNkAVYvP6ALTNmbUnyD+v7DrJfOM3znlYesw8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dmtn0JChmhYCwx32C+fq2gN2QRGhDlIkQ4YAFOK979M=;
 b=flKcmqXK6d4FdOCMulFZlKokAsZ31+p7WJCiT0ET7vm2DvJLoj2qkY5Fs24NGJkNKN1EIQLqQocjVy0RUg7k0Oq1LobhIhWHB0Yn1JshuiH+QxWbl3EVOlUm2k8GnW/5ehaiela1ROphSB4ERZFfnDOuYkvmw2SJ2vrhFEeKd9iYq5wTqam8tm+pA0UjInzW/CWY64w5oSRH7Kz0qm6Vy74xOYqiUJxO4uiVanOCZqPWqlrs/TkJ1BHQpjMvXche/97nMLDJFfcEZh44vxo8p3VXW96A1kPCJZBIhu4YHZoFur5LYLhBYhJpqA050Ihu64mvsOPGmxwJl0YJfco3jw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by BN8PR03MB4978.namprd03.prod.outlook.com (2603:10b6:408:78::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:51:12 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:51:12 +0000
Message-ID: <ea6798f2-27d2-433e-ac60-da5e11ba5c36@altera.com>
Date: Thu, 3 Dec 2026 16:51:04 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read
 path
To: Adrian Hunter <adrian.hunter@intel.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-3-95a94a0aaaf3@altera.com>
 <cdf7f33f-9383-47d6-8482-cb415572a889@intel.com>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <cdf7f33f-9383-47d6-8482-cb415572a889@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR04CA0016.apcprd04.prod.outlook.com
 (2603:1096:4:197::7) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|BN8PR03MB4978:EE_
X-MS-Office365-Filtering-Correlation-Id: 62049ecb-4dae-400f-876c-08df511a954e
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|55112099003|11063799006|4143699003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	a7vN1XQIlSQ0s61kxSkrj3mBoFcs5eJPDL84eh0y4jix54k+Fua9PqYBu7jB+XJG5hGRMXvfgV1OlUcwAZOHucLe00QEAGgFpk+Wjbn5PhuSHSpXT0R7/CAfmtm/XsI9DxHMgEGDA/TRM5oL+qmAs/AAfXF3rtYHLwbr7+GXy3P07IXi7xafj7Xi5CtFLukfShHjxgXQhZ+w8pFO+KXhLOCkMaEA4fvUS6jsTwZmrBT0xyOZnIo1CZ7CyaUliWVCx4xlIBp4Qsxn1cvtgOxBoYqMxkQMqDXa9S4/3GEZyi55MU+5I1XVHpHToGamO/GiY2UE8Q2k4MTJTQoYSJGVRRhDcE4NYnDcOn1Jo22XsNJS8jIlUkBBZSkPEhLM+TVE4hYV3yX8+KxDDgk+AQle+aF1RqYazfOP6lO6RACrr2jqrefmtqLjY9yccc4/VL1WI+Pfk8J/wdM0DWRLi4Pd1q62w/w9ZL9EOV2RL135QELyQmf2zYwlomr4EmpVIX17pI7TC5SWEi/oGqhyXaPh8zrvSGGK9lnqPnj/yiFTRUhV3R5TLvIsGVRM064W7kMnX6UJGvMgcM2eNiEvkaYNMFL+Y5646e5qOUx1maW7VmjN6pjMXnPAm0cyBA+jb8mhzml+fwwVgrCt8GsKEIDkRNYu+6khVxRXNHrIf4tB8Po=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(55112099003)(11063799006)(4143699003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cU9udVdHRTczeGtkc0x1STFML2t1bGRpSG5JZXUzYm5vU0JvMVduTmFENlNv?=
 =?utf-8?B?YkJhYkFTenZJeXErWmUxdU11TzI0c3U0TTBKWDFmSkFURTVEejBkQXMwR3FH?=
 =?utf-8?B?a1NpU1BvQlF3V3pQU0R2U2Q5anFxQUI3RVQ0M2JtTmVUeDhTZ3BPM3ZWMS9Z?=
 =?utf-8?B?K0Q3MGtEQUpxMUhtbEtBTi8yZ0dPM1I0L3RsaGFSTUpLZE9nZFQraVhmV2Fk?=
 =?utf-8?B?RnpZYWJYNzgxa3o1M3gxRG9SeVZxQVpRZjcvRjViempRZWttYTMrNmVsbnVI?=
 =?utf-8?B?Mk5rYWdGbHVwZ2RrV1ovUUZ1UXpvZ3NZbHhVdjdQZGMzVUxGbTN1NXA4VVNw?=
 =?utf-8?B?eFo4NlU5Ty9EaUJVM2ZZaTZudnFFQzFzb3JFZVArOG9LN0p3Umowa0NOOXdk?=
 =?utf-8?B?YkQza0VlNFpuVk4wVlMwZHlRcFZCVk1UZ2ZhSEtaWENOUVUxQ3plUjBISEhD?=
 =?utf-8?B?WFpUWlNkVHF3bjJ5YXNrd0JIUFl5Tkx0Q2tpV0VuVVdmb2VuNlZ4bm94dUlK?=
 =?utf-8?B?SEFnVUlIY3FYREFFR0VsMEcxejlGYituSkdadHVSVEZmd0FudCtwbmxNa3Rr?=
 =?utf-8?B?c1VjVldxQjdTTDVTbm0vZ2Q0RE5TVVk1eVVDUkNVaklrZkphVHJ2djNSckRH?=
 =?utf-8?B?Q2JxUm1zQmt4Nm1KWnFSbm5NQXNnTmx0Mm9PSHVCL1BuU3JhRDJCeWVHMHVM?=
 =?utf-8?B?QmhIVktpOG5xT0dBQkV6M2twV2pzZ0VBMmFCRVcrOXRqUjVxU2FuZE9TcUVQ?=
 =?utf-8?B?enZRTktFQ1gyS3FMK3ppb2xBWlVwd1FOMHRxZEQxaGpFbUFMN25GVDM3bXli?=
 =?utf-8?B?NXZxMG0zRlRRdEJmd2VLSmFxMjdhdm8zUlFiR3luMms4dlJoNlo2TzlkSDBE?=
 =?utf-8?B?SEo0eWYzRHkyMXpESmhTRDExaFBkR1JWb0VRMk52cjRRZllGN3l5M1dDZzZW?=
 =?utf-8?B?ejFlY2FPS1QvTEpMSGxpVWZQOE9qZUdjS0RZeFFCVU9oOS9hMTJBTDVoVjFI?=
 =?utf-8?B?WnUxT0JuZUdJcmZzeEM2Q0YrdFBlMTl5Vzd0RGMxSkpRNzNxSkJ5QkpFYmlY?=
 =?utf-8?B?NmU5T21GMGRVZnZBNndOQ0tKMklVSGFDekxEVEV5OFEzeXJvV2lXYzBobk9n?=
 =?utf-8?B?aFhLY0FNbGI3QkQ4Vm15QlhRSFdQUDVrV0RKczhudnVZRWdYbUJZU0Q5elRV?=
 =?utf-8?B?YXFUaWNMczA0ejlHSEJReVJFQnBUMzcxMGcxeXNUM0FDMEYxQVMxWGlQS2x0?=
 =?utf-8?B?d3FITzlTZFNLa3h3U205ellDVEdPbjU2OG5DR0FRR0ZpcmRCSnZsdUErSDFU?=
 =?utf-8?B?QnhDNnJQU09DQ3pBQ2pjODUwa3YzRmUzNDJDeDZ5WFlwOG9zU1VPSzUwemlS?=
 =?utf-8?B?czBueVBaRjdUYWttWVhXMDFrZnYvdnlhRWFhQVM3cU1XTGJUbEtKelk3RW5z?=
 =?utf-8?B?Q2NiMlJtSjdGVXdBTi83QmNQRUJsVFhNbW9HL2RPRktBY1ROR1RqdThMS0h3?=
 =?utf-8?B?T2FhaWRMOU1OYmdXL3oxQTcvZ0svSzZUb0J3cFNaOGFXWjBGdHNScytGcFlw?=
 =?utf-8?B?a2tSZzBXeWRpKzFNYzdvR2xUa0Y1eWUxVCtJQk10RTU1SkR4ZGJuMmpTRGNB?=
 =?utf-8?B?OG9vN3JYNmIxZTRVeWhDSU1hZVdoMGxHQzllZzg5Wi9hTTl0VWVVRjBqNmVO?=
 =?utf-8?B?Y1VqUUlHckxYN210MDFEaGN1ZVB4V000dVhHSTViSnIwb0U3N0hPekFvSjFW?=
 =?utf-8?B?ZUVJMWg3QzJpc3dPY2ltQmVVd1NlNUsxeWZBa1hDalpPWGEwZE1jQ1U5RkpI?=
 =?utf-8?B?TTBxa1A3b3FQRDk0N2dwVlRqQTNad3NVa1ErditWUVNwamZINFQ1Q1JNKytR?=
 =?utf-8?B?M2F5WGZTbDhMdjluY3NJc2lmZHNyU09YUHhTNUE2TGRlRUpxNXgwUWpEWUZi?=
 =?utf-8?B?aC9SRy83WE5HaWFyc3oxUkFsTk5MUnBWVWM3NGNMUU8wRGxWTnNlYWlKUEdq?=
 =?utf-8?B?T0ZoaVBrSUJxL1E3NzA1SzFsVy9MNk0waVVub2UyaEpTMms5ci80NkNudStP?=
 =?utf-8?B?d2YrZWMzd2FCMFlSZWh0Y3JURVpIb211c3lEbmIzSXBHY28vWG1Mc0gvdngw?=
 =?utf-8?B?UWZSbjNlTGJDRjY1N2kzOVUxQ1UzZE1jZzErblFreTF6TmRiSzREdFAzdm1Z?=
 =?utf-8?B?VE9iTmluTktNTDdXSm1lKy9OSDVSTnd2YUE4WmJkOEtqRlpVQ2E1MjU3b2xm?=
 =?utf-8?B?NGpwYXR1V1NKU004M1huVitlTS9NbEhsdFR0dGRrSmlFMmpNZXkzU2I5M29Z?=
 =?utf-8?B?bUFuOUhBYVlHVElQRE9VT1dBalgwam8vUjR0VG9rZVkraU1JaVF4Zz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62049ecb-4dae-400f-876c-08df511a954e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:51:12.6959
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qaW9vtGO33X4bhYKwYnpzmJ07JHyaGPJuVkUSo/KhYWxj1TXXrUqRt+DZqjLxNupkncSmJ4AgofNEgWzWYPBlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR03MB4978

Hi Adrian,


On 2/12/2026 3:50 pm, Adrian Hunter wrote:
> On 19/11/2026 11:45, tze.yee.ng@altera.com wrote:
>> From: Tze Yee Ng <tze.yee.ng@altera.com>
>>
>> DDR50 and DDR52 have no CMD19 tuning, so the SD6HC extended-read path
>> relies on static PHY settings. Two things are needed to make it work.
>>
>> First, PHONY_DQS_TIMING (phy_ctrl_reg[9:4]) was left at 0 in every mode.
>> In extended-read mode the RE# (rebar) pulse is held high for half an
>> SDCLK period, so its width in clk_phy (sdmclk) cycles is the SDCLK/sdmclk
>> divider / 2, and the field must hold that width minus 1 (0 otherwise).
>> Leaving it at 0 in extended-read DDR duplicates one DDR edge and corrupts
>> reads. Derive the width from the clock divider so it tracks the
>> integration rather than a hard-coded value: e.g. 1 at divide-by-4,
>> confirmed on DDR50 hardware where 1 captures both beats and 0 corrupts
>> reads. The field only takes effect when the fabricated phony DQS is
>> selected, so the computed value is written in every extended-read mode
>> and clamped to the 6-bit field. This timing model follows the Cadence
>> SD6HC PHY documentation.
>>
>> Second, the remaining read-path knobs need board/SoC characterisation, so
>> read them from device tree at PHY probe and apply them in the
>> extended-read DDR modes (DDR50 and DDR52):
>>
>>    - cdns,ddr-read-dqs-delay: read-DQS delay as a count of DLL delay
>>      elements (each cdns,delay-element-ps wide), written to the 8-bit PHY
>>      field (0-255);
>>    - cdns,ddr-no-lpbk-dqs: fall back from the recommended loopback DQS to
>>      the fabricated phony DQS.
>>
>> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
> 
> One cosmetic note below.  Nevertheless:
> 
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> 
>> ---
>> Changes in v4:
>> - Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
>>    device tree)
>> - Derive the PHONY_DQS_TIMING rebar pulse width from the
>>    SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to the 6-bit
>>    field) instead of the hard-coded 2 clk_phy cycles, and apply it in every
>>    extended-read mode instead of only DDR50/DDR52.
>> - Dropped the cdns,ddr-phony-dqs-timing override.
>> - Stored ddr_read_dqs_delay as u8.
>> - Dropped Adrian's Acked-by from v3 2/4 since the patch was merged and
>>    substantially reworked
>>
>> Changes in v3:
>> - Read cdns,ddr-read-dqs-delay directly as the delay-element count and
>>    write it to the 8-bit PHY field; dropped the ps->element conversion
>>    (divide by cdns,delay-element-ps) and the FIELD_MAX() clamp.
>>    (Krzysztof Kozlowski)
>> - Hoisted the repeated DDR-mode test to a local bool. (Adrian Hunter)
>> - Removed the probe-time dev_warn() that validated the firmware value.
>>    (Adrian Hunter)
>> - Unwrapped the of_property_read_u32() call to 100 columns.
>>    (Adrian Hunter)
>>
>> Changes in v2:
>> - Updated patch title to "mmc: sdhci-cadence6:" since it touches only the
>>    v6 PHY.
>> - Renamed the properties to cdns,ddr-*.
>> - Read cdns,ddr-read-dqs-delay-ps in ps and convert it to delay elements
>>    (dividing by cdns,delay-element-ps), clamping that quotient to the 8-bit
>>    PHY field. (Krzysztof Kozlowski)
>> - Read cdns,ddr-no-lpbk-dqs via of_property_read_bool().
>>    (Krzysztof Kozlowski)
>> - Dropped the v1 per-property range checks and redundant FIELD_MAX() write
>>    masks. (Adrian Hunter)
>> - Apply the overrides in both DDR50 and DDR52.
>> ---
>>   drivers/mmc/host/sdhci-cadence-phy-v6.c | 52 ++++++++++++++++++++++++++++++++-
>>   1 file changed, 51 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/mmc/host/sdhci-cadence-phy-v6.c b/drivers/mmc/host/sdhci-cadence-phy-v6.c
>> index 22d56bb46d75..f3a878e86f9b 100644
>> --- a/drivers/mmc/host/sdhci-cadence-phy-v6.c
>> +++ b/drivers/mmc/host/sdhci-cadence-phy-v6.c
>> @@ -126,6 +126,10 @@ struct sdhci_cdns6_phy {
>>   	/* Active delay element (ps); doubled when one SDMCLK requires > 256 steps */
>>   	u32 delay_element;
>>   
>> +	/* DDR read-path overrides (SoC-specific) */
>> +	u8 ddr_read_dqs_delay;
>> +	bool ddr_no_lpbk_dqs;
>> +
>>   	/* PHY_DLL_SLAVE_CTRL register fields */
>>   	u8 cp_read_dqs_cmd_delay;	/* bits [31:24] */
>>   	u8 cp_clk_wrdqs_delay;		/* bits [23:16] */
>> @@ -142,6 +146,10 @@ struct sdhci_cdns6_phy {
>>   	/* PHY_DQS_TIMING register fields */
>>   	bool cp_use_phony_dqs;		/* bit [20] */
>>   	bool cp_use_phony_dqs_cmd;	/* bit [19] */
>> +	bool cp_use_lpbk_dqs;		/* bit [21] */
>> +
>> +	/* PHY_CTRL register fields */
>> +	u8 cp_phony_dqs_timing;		/* bits [9:4] */
>>   
>>   	/* HRS07 register - IO delay Information */
>>   	u8 sdhc_rw_compensate;		/* bits [20:16] */
>> @@ -505,6 +513,7 @@ static void sdhci_cdns6_phy_calc_dat_in(struct sdhci_cdns6_phy *phy)
>>   {
>>   	u32 hcsdclkadj = 0;
>>   	bool strobe_dat = (phy->mode == MMC_TIMING_MMC_HS400);
>> +	bool ddr = (phy->mode == MMC_TIMING_UHS_DDR50 || phy->mode == MMC_TIMING_MMC_DDR52);
>>   
>>   	if (strobe_dat) {
>>   		phy->cp_use_phony_dqs = false;
>> @@ -517,6 +526,33 @@ static void sdhci_cdns6_phy_calc_dat_in(struct sdhci_cdns6_phy *phy)
>>   	if (phy->mode == MMC_TIMING_MMC_HS200)
>>   		phy->cp_read_dqs_delay = phy->hs200_tune_val;
>>   
>> +	if (ddr && phy->ddr_read_dqs_delay)
>> +		phy->cp_read_dqs_delay = phy->ddr_read_dqs_delay;
>> +
>> +	phy->cp_use_lpbk_dqs = true;
>> +
>> +	/*
>> +	 * In extended-read mode the RE# (rebar) pulse is held high for half an
>> +	 * SDCLK period, so its width in clk_phy (sdmclk) cycles equals half the
>> +	 * SDCLK/sdmclk divider. PHONY_DQS_TIMING holds that width minus one.
>> +	 */
>> +	if (phy->sdhc_extended_rd_mode) {
>> +		u32 rebar_cycles = phy->t_sdclk / (2 * phy->t_sdmclk);
>> +
>> +		phy->cp_phony_dqs_timing = rebar_cycles ?
>> +			min_t(u32, rebar_cycles - 1,
>> +			      FIELD_MAX(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING)) : 0;
>> +	} else {
>> +		phy->cp_phony_dqs_timing = 0;
>> +	}
>> +
>> +	/*
>> +	 * Loopback DQS is the recommended read-capture path; allow boards that
>> +	 * need the fabricated phony DQS instead to opt out in the DDR modes.
>> +	 */
>> +	if (ddr && phy->ddr_no_lpbk_dqs)
>> +		phy->cp_use_lpbk_dqs = false;
>> +
>>   	if (strobe_dat) {
>>   		/* dqs loopback input via IO cell */
>>   		hcsdclkadj += phy->iocell_input_delay;
>> @@ -680,10 +716,11 @@ int sdhci_cdns6_phy_init(struct sdhci_cdns_priv *priv)
>>   	sdhci_cdns6_dll_reset(priv, true);
>>   
>>   	reg = sdhci_cdns6_read_phy_reg(priv, SDHCI_CDNS6_PHY_DQS_TIMING_REG);
>> +	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS;
>>   	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS;
>>   	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS_CMD;
>>   	reg |= SDHCI_CDNS6_PHY_DQS_TIMING_USE_EXT_LPBK_DQS;
>> -	reg |= SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS;
>> +	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS, phy->cp_use_lpbk_dqs);
>>   	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS, phy->cp_use_phony_dqs);
>>   	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS_CMD, phy->cp_use_phony_dqs_cmd);
>>   	sdhci_cdns6_write_phy_reg(priv, SDHCI_CDNS6_PHY_DQS_TIMING_REG, reg);
>> @@ -715,6 +752,8 @@ int sdhci_cdns6_phy_init(struct sdhci_cdns_priv *priv)
>>   
>>   	reg = sdhci_cdns6_read_phy_reg(priv, SDHCI_CDNS6_PHY_CTRL_REG);
>>   	reg &= ~SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING;
>> +	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING,
>> +			  phy->cp_phony_dqs_timing);
> 
> Unecessary line wrap
> 

Thanks for the Ack. I will fix it in v5, together with the Patch 1/3 
comment. I'll carry your Acked-by since both are cosmetic.

Thanks,
Tze Yee

>>   	sdhci_cdns6_write_phy_reg(priv, SDHCI_CDNS6_PHY_CTRL_REG, reg);
>>   
>>   	/*
>> @@ -863,6 +902,7 @@ int sdhci_cdns6_phy_probe(struct platform_device *pdev, struct sdhci_cdns_priv *
>>   	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
>>   	struct sdhci_cdns6_phy *phy;
>>   	unsigned long val;
>> +	u32 read_dqs_delay;
>>   	int ret;
>>   
>>   	phy = devm_kzalloc(dev, sizeof(*phy), GFP_KERNEL);
>> @@ -901,6 +941,16 @@ int sdhci_cdns6_phy_probe(struct platform_device *pdev, struct sdhci_cdns_priv *
>>   
>>   	phy->delay_element_org = phy->delay_element;
>>   
>> +	/*
>> +	 * Optional read-path tuning for the extended-read DDR modes (SD DDR50,
>> +	 * eMMC DDR52).
>> +	 */
>> +	phy->ddr_read_dqs_delay = 0;
>> +	if (!of_property_read_u32(dev->of_node, "cdns,ddr-read-dqs-delay", &read_dqs_delay))
>> +		phy->ddr_read_dqs_delay = read_dqs_delay;
>> +
>> +	phy->ddr_no_lpbk_dqs = of_property_read_bool(dev->of_node, "cdns,ddr-no-lpbk-dqs");
>> +
>>   	priv->phy = phy;
>>   
>>   	return 0;
>>
> 

