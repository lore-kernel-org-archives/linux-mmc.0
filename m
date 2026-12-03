Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287147;
	b=uWv6cqaAUpFsZyPVvF/oG5Hmz32PnC3dbBnJsRDm+QAy86sllULIIanbpWoW1KKK9P2j
	 Sy/8q1Uk6LArr41m30L5mepAoB+kp1tBoEMTP8uNXOdpHFERti1bbzp0+OUrPiLz+DG8G
	 vFvL81XQn+aVSqklpxrf1ptUwYbL0ss4vXEz+oaO7rLnco+Zmw+KcttWnrrL6nW8JdZ1J
	 nGKkCIN8opT59013g9U///e8qruIeEQSGaZhuZVKn+aAlya3k+XqWcM+qq7nDvm1gHG9X
	 sXcj6xaUYe5WGMf/Ev3evUFJTISV+pXxsW209Tuesegu2iJWWvQmRYZYSOtbJ0VoQlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287147;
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
	bh=WkceajaGC7yrNaCyxAAqAEzOoskYffD0bG44+yDSD5s=;
	b=BKT1AY7q+sTi8qH9QSn/MLXhyFeWiJ5KyTivPtzVbTT/41GV6bChV99qnFx9rJaOS/fq
	 Q1MhL0ENZY4J0jrGEa27u93dBvHlJrUuW2Eyo+zSVRyGUo7yR8VOMVSJWVYgyYSJXcO6W
	 1UOjHW5aVZkT62/Lym+hD6gi9lElV3MPTEpTXhGeXs9SekRnfQYcCuQGpbB2okZQAe/VH
	 jJI0VekdLH9+S7oIsw3h6kJkhHIbwHRjP0lSTjeOQZtk3XDgZF0ZOp0We94iQ+cIQf0ed
	 dSPNNBJFhvoFn3wjA6IiMhNGUwTT0rWprXT/GXTxTL7J6HbV56bRahW2Sn8ZWY94jfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b="Mj/uvLr5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.2
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8D6606A322;
	Thu,  3 Dec 2026 08:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Mj/uvLr5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z4uqpkOHg3DGhQz50wEQDNS+/TM5lvabGNqbGHTI+LT7zmlPsJ98oLD8omCxL719yrIWXMgX0/3HIu8iZ3qj2RaUVI+AqNfoDV43brpw9veGxLnQL27gz1gAAr4J52iL4nlNNM4KGZNP3FidAce0qx6vx2AKRpufwI0yc6uPjuxH7WT/d+XsPq+EfOsZ9jJDNm/IOD1snEcur/pycYg5sEYXdtnDLhAvtIOOUKEKA1vJrVNz0raTadAiA8o9lj73PRHoOA3x7OnlZwuDJ0l4eAsO8kQ3qQkyZKSUVjHj2dWHjVeTvQMI+q+xtIYzNO4T+qB8x0aeMUgbqsjCsBzKcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WkceajaGC7yrNaCyxAAqAEzOoskYffD0bG44+yDSD5s=;
 b=t+27tSTTq8ZFdQbIqSRlPhUNG2LBvv0DT9Sq9uLmW61RTB6dUzgew73aoj1MsJcNIciz8mzCwC2fV0Gnl1vapQ1PJXkanLp4DE44JW12+e7xyt9OMc7zpeuJ5XzGSWxFnL+8nkq6jSQ1OKXuTgNk1rMOxm69bBhvAxwEKiFzWPeFI0IwdxEaM8WRJML7OL7/TuctWCzrtRU4vlH4LC7bGMRBKIbUiqvFrU6zZW7x109V6KhesOvv3lNh/Fqr62Hlrby8sdY8JjhqdLsBRpSSl75Z/MYA2IDJZQrYJ1acA5MF5viP1/h2S6yn7q2+hPOnSLV+hyyhSXaaiWqIomrfKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WkceajaGC7yrNaCyxAAqAEzOoskYffD0bG44+yDSD5s=;
 b=Mj/uvLr5kvH+jUJU70mkucjiYoeofB/NvsR0ABvDrqr1769PoIWAyYs9s0Oxzp1mUm6h5O7oxDn6PSrVYmOlbF4k48WSVa6RWeyILybleu/k2K+raNNkPaXyAukqBIyfFbZKyHcpy410QZJtrh9WDO0Tmv8q8Aq9MHUVnOZEo92KdwzY5rW4LSltpryA577nkpAWrC7IVIjdKFY/Pk1WOPn1Jose4u5oHVaXnt1pDKw3fQ8l1fFp/w8sqhixT87ghrGS6Czm3guX0MEOk42gw6oAGbFCZBteiP8iuCJ8AxLAt4JFe7uyAsU+yJURcqFc3I+G9Ity+zWcg2n9pH7ytQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by SA2PR03MB5738.namprd03.prod.outlook.com (2603:10b6:806:fb::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:39:04 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:39:04 +0000
Message-ID: <cd4396bb-e61f-402b-a587-a43be82ed7fe@altera.com>
Date: Thu, 3 Dec 2026 16:38:55 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] mmc: sdhci-cadence: abort failed tuning command on
 SD6HC
To: Adrian Hunter <adrian.hunter@intel.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-1-95a94a0aaaf3@altera.com>
 <b8fc0b50-1e74-4eed-9899-90d6a49d1d03@intel.com>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <b8fc0b50-1e74-4eed-9899-90d6a49d1d03@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SIAPR04CA0003.apcprd04.prod.outlook.com
 (2603:1096:4:28a::19) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|SA2PR03MB5738:EE_
X-MS-Office365-Filtering-Correlation-Id: 6067d29f-3263-466c-4293-08df5118e2fe
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|55112099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	cr4xEnxNd5zF1ywtQWLp+eke6SncNlWFig4i9trHIKjelhWcT0bLd7/bLBPuh6T5ESfuzzlAONgznD40f78+/08xQ+dDsaLXdEP0BSXOpjIDH2A45zQvfTDwupxQ2C64gzxcaizz1NiqL2I5yxhjE06/0DtrhqTkoviwD+CJkeg0+zklcRvROAbY1xf49XZFreNqXUz+JgoB5En/LIhTKcbQDUVPzWOtHMZMvSlviELvJGJM0O6TNSV7msKMuTdGhKVoozcHWKnxBitozaYn+Rf8dKbX4IGgoRKC2F/z6W4kJK7ceuJk2WZmEdtpjkFveCfad3iTt5zem6tLivykJ3GTwiQbuEuoPYUJ5Yi/GjcPIASjytGwGmxC/rIkBztEMvj5xUvYpWkFdnmtYFtuE8RYXFzLq8yt3LmFhRfvUC2i2ZvlRCZyi949QOSH7ptQmkT1EVRXKvseexTwqBdXZLDG73o/vGtHRFep5N4BI/hmcumT6VBVvEvh6IuBMkSWfB0eyCwbwccYDfFzRL7DWsTilOd9kd2A41DfEORHIq9vGRWxDAt8cHcN35B6p70BFb+nTfBAdyO+9bXmC38UQTr+4AuxEx1DsV9z9cONEzx53HvgyWtlYADTv0shFiq812ToTLkiCESdD5w5pR4OBpWK2genZ1IRlaQzvHEZnVs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(55112099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TjROLy9PZTAxVEpDQ3VvUy92K3FpUUZRTENYWFhTMjdqYm5WdENqZlNZeHJD?=
 =?utf-8?B?MEM0ck92MjdLSDlFRlJ6THNkalpISExiTmV1c1h6ZEpiVW41dFp2cUtqWDVM?=
 =?utf-8?B?UjZPL3JXaEZrRHBLL0FVS0lLZkFibEFZNVJCZ1pGeHIwVGpNYi9GZWY1RXdY?=
 =?utf-8?B?RVV6ZEtxL21aQyt5elJGanlnSitIYUhGTEV5L1IxT0U0WTBkNmExbEFhVW10?=
 =?utf-8?B?NjJMWHZKSHpwc2hRYUtUbm5hTjZDNkZkRmF0ZldiS0xaRnNDSGVOTXpiS0U5?=
 =?utf-8?B?aTh3aXZqek9BMDQxSHNTYzVlbXp0TWpMWC90YUlvUk53clhxRDJqUFZIMDgx?=
 =?utf-8?B?UG9jeVNLdUZIWFo5WTRRZk4yMjg3Z2ZSUEZoSGFTUGtGMEY3Rk1ZL25RSzdG?=
 =?utf-8?B?TkhLYy9oZVVSSUxSeEdWOVY4NGZIVmE5TzJ1RTVDYktDN3JRTGVEcFJGeW1m?=
 =?utf-8?B?VytBcERZYnJsc0tSRmxMTW1mTWJOb2lRL1diUUJuWmwyMVJyZ0UzU1J2ZWFk?=
 =?utf-8?B?K1k1ODFHdlFpWklHVkJXWW5CV3ZnVDZXZW1YL2IwM2QzOWRqUTZnb1N0emk4?=
 =?utf-8?B?dEpYZjBxVjVsamY0K1lWVm9mVlVJZUtpamlRdmQ4dE5NRzdCaEpqdDFoRDBE?=
 =?utf-8?B?eS9sbU1pbThWaXNKVThGbUx1czhpM3N4VTBIM0hhajBNWUdCb1R1RzNyemMy?=
 =?utf-8?B?cXZaZW9TTmJ1T0ZYUkNWaUtNY0txdWl3dXJrb2Q4dHhQOFdKMVR3WCtiK2cy?=
 =?utf-8?B?a1VHZlRPaGVuRXV5SHFqWXRKSmV5bHpSUnhHdWdHZlBPcXZIZXIvdnl6TGRV?=
 =?utf-8?B?dW1nSGFTMVJBRjZ2K2hLUXc1YVZvSWFuZlQxOVhQblgwb1FucEMrN3gycjBz?=
 =?utf-8?B?M1k4S0tNd1lVc1grV2JVb0RraGd0VURoQTlHdjQxWWwreFAvOUVuSGx3ek5i?=
 =?utf-8?B?eHR2MmdOUUFvTlh6YmJCVzBwZ1ZPRlRvRCtySjIwM3V5TXV0ZzdpUmpOOGRy?=
 =?utf-8?B?c3dHK2VCWTJNU0d3QWxHUUNOSUxCSTZNSFM3REQ3VlNMa2xtZS9Gc2N2Mndi?=
 =?utf-8?B?aXpodXJXUm5OVzdwZmFoTWlLSWNCaTZPdWM0NWFheFBxQXRxK2FnRllUdDc4?=
 =?utf-8?B?Rkh1c3lwSk1OMzQrQlpubzJHNmNOcVJodU93Ly9nOEdrMWR3WnovUkJxQm13?=
 =?utf-8?B?aEc1UEdpVWVBWEdnTlZwMjYzV3JPdW9iK3pNcmFVOTdSUndYaHYrckd2d00x?=
 =?utf-8?B?VkRucTRVT0FmTTEzSTExWXlBU0x4cHpZSEhYTG5oMFhGalZxUnNRK1FjYzBu?=
 =?utf-8?B?Z0hrdkMxRGV0M3ZmNnBCNnpyYktPQ2RvS0tTY1FXZ00vYzRwTWVnc1VnYlVr?=
 =?utf-8?B?c2NndlZ5eXVNTkcvWm83VEJYRzhDRkdKalgzMjRHYXNEemhEbFdpU1VMcFZq?=
 =?utf-8?B?cXMvT3lGQXFNZUoybXRDb0xTdnpEQkhXbmFDWmdHUjFXZ3hmY1M5bElNcEtD?=
 =?utf-8?B?T2NUaEtiTkozSlBSSGRqTzVMNXZ6N2hxNytsUHBJOExVU2lIcEpiZHZsaXlK?=
 =?utf-8?B?Vld3b3hqT2c4UWFxOTJ1NWdWTVM5MGNTYjR3U04wbWdqc2ZOd01SeEtjejlr?=
 =?utf-8?B?R3dMK2o1TjU5WFhDT3h6ZXhNdCtTTnJHaDh5a1YzYWRXdE9sczlRWTBVS2F0?=
 =?utf-8?B?WHlST2dlMDFraGNLVkUxakZpaEFIWjl4VDNybXFqNU9HTjk3aDNCOWxvR3Ir?=
 =?utf-8?B?ck5uNDI0NU5kQWtiRE56ZUNYbUhVeEthNGZWOW1SR3BnSm5PVXBUL2JlVVhk?=
 =?utf-8?B?SmpFVDdzZndKMEl6cDdiUlREa2FUSS8yL2tabFhxZjExamZpL1dBb0cvdUtj?=
 =?utf-8?B?MEFudXJlSkxHb3BuRVE2TzdrempXb2Zxc09YcEV2YUV2WGo3VXRibno2LzMv?=
 =?utf-8?B?VmtxaHRYdHlKdkR6TmdtR1pBUjlQc2tsUmg4V0k0UUU0QnJ4K2lPSEdXSUpr?=
 =?utf-8?B?TW5pellUaHVvY2ZONVdFTXVxc1htTFdRZ0lkOG94dXhIVHdkKzBaMUdldmRx?=
 =?utf-8?B?aENuR3ozbFdxcnc2aW54ZU9JNUdXQVgwRE91UU5iRVQ1a0R0UnRDQUpsQ0ti?=
 =?utf-8?B?TURtazNYUDhhNWdjTmJPYTJid1drK0t0eDJYWVZVUHVQTmkvSmVQS3FKTm50?=
 =?utf-8?B?Njc1ZTN6bU11Y2ZzR3RXOXpBMHhvTE91bVg2VmdEQm9aVEtLU3E4eDVyOE5t?=
 =?utf-8?B?ZDRkcElaS0pIN0ZrdUtGT0crMENRd0l3QjYrbTl2Ulp0ZnBrWmpUZWxvM3lv?=
 =?utf-8?B?WTBNZ2NmRlJxb1dNZUNWZEl5alZWTGowRGd4WXlqYU8vS25YMW93dz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6067d29f-3263-466c-4293-08df5118e2fe
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:39:04.0930
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tsz+YZCDsnf/IvsGYJrC3ZzOch2mFOYU8mK0c+KNpjwgXcWgbe60SIEBFhmQRQIeAxclO+E/J0HeoJxNuAVGmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5738

Hi Adrian,

Thanks for the Ack.

On 2/12/2026 3:50 pm, Adrian Hunter wrote:
> On 19/11/2026 11:45, tze.yee.ng@altera.com wrote:
>> From: Tze Yee Ng <tze.yee.ng@altera.com>
>>
>> SD6HC uses a software tuning loop that calls mmc_send_tuning() for every
>> tap but never aborts a command that fails. When a CMD21 fails with a
>> command error the eMMC can remain in the Data state and reject the next
>> command, so the CMD6 that mmc_select_hs400() issues right after tuning
>> times out.
>>
>> Request the command error from mmc_send_tuning() and, on a command
>> error, abort the tuning command with mmc_send_abort_tuning(). This
>> matches the generic sdhci tuning path. SD is unaffected because
>> mmc_send_abort_tuning() only acts on the CMD21 tuning command and is a
>> no-op for the SD CMD19 one.
>>
>> sdhci_cdns_execute_tuning() is shared with SD4HC, so limit the abort to
>> SD6HC (SDHCI_SPEC_420 and later); only SD6HC has been tested and SD4HC
>> can opt in once validated.
>>
>> Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
>> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
>> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
> 
> The comment could use a tweak - see below.  Nevertheless:
> 
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>
> 
>> ---
>> Changes in v4:
>> - Limited the abort to SD6HC (host->version >= SDHCI_SPEC_420)
>>    because sdhci_cdns_execute_tuning() is shared with SD4HC, which has
>>    not been tested; reworded the commit message accordingly.
>> - Added Tanmay's Reviewed-by.
>>
>> Changes in v3:
>> - New patch replacing the v2 1/4 PHY settle: abort the failed tuning
>>    command (mmc_send_abort_tuning(), a no-op for SD) instead of masking
>>    the post-tuning command timeout with a settle delay. (Tanmay Kathpalia)
>> ---
>>   drivers/mmc/host/sdhci-cadence-core.c | 12 +++++++++++-
>>   1 file changed, 11 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/mmc/host/sdhci-cadence-core.c b/drivers/mmc/host/sdhci-cadence-core.c
>> index 745455743b01..5e5a74ca25ce 100644
>> --- a/drivers/mmc/host/sdhci-cadence-core.c
>> +++ b/drivers/mmc/host/sdhci-cadence-core.c
>> @@ -330,9 +330,19 @@ static int sdhci_cdns_execute_tuning(struct sdhci_host *host, u32 opcode)
>>   	}
>>   
>>   	for (i = 0; i < SDHCI_CDNS_MAX_TUNING_LOOP; i++) {
>> +		int cmd_error = 0;
>> +
>>   		if (sdhci_cdns_set_tune_val(host, i) ||
>> -		    mmc_send_tuning(host->mmc, opcode, NULL)) { /* bad */
>> +		    mmc_send_tuning(host->mmc, opcode, &cmd_error)) { /* bad */
>>   			cur_streak = 0;
>> +			/*
>> +			 * Abort a failed tuning command so an eMMC does not
>> +			 * stay in the Data state and reject the next command.
>> +			 * Restrict to SD6HC; the shared path also serves the
>> +			 * untested SD4HC. A no-op for SD in any case.
> 
> "Restrict to SD6HC; the shared path also serves the untested SD4HC"
> is AI generated and doesn't make sense.
> 
> "A no-op for SD in any case"
> is not relevant
> 
> Could just be:
> 
> 	"Restrict to SD6HC for now because it is untested with SD4HC"
> 

Agreed the comment is poor. I'll use your wording:

	/*
	 * Abort a failed tuning command so an eMMC does not stay
	 * in the Data state and reject the next command. Restrict
	 * to SD6HC for now because it is untested with SD4HC.
	 */

> but why not test SD4HC?
> 

I don't have any SD4HC hardware, so I can't validate the change there. 
The abort mirrors the generic sdhci tuning path and should be safe on 
SD4HC too, but I'd rather not change tuning behavior on a controller I 
can't exercise. Limiting it to SD6HC keeps this to what I've actually 
tested. SD4HC can opt in once someone with the hardware can confirm it.

Thanks,
Tze Yee

>> +			 */
>> +			if (cmd_error && host->version >= SDHCI_SPEC_420)
>> +				mmc_send_abort_tuning(host->mmc, opcode);
>>   		} else { /* good */
>>   			cur_streak++;
>>   			if (cur_streak > max_streak) {
>>
> 

