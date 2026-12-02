Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199160;
	b=kR1fIYaLr1/L13SzDXd+uUKfm2FqUdrppY9YuyzdA8f0qxbrikYe+mld8/u92zbsMsgE
	 tWUZM467y7EH7KqyaD1c5MTawUBczl4KgWnh11y5dxdGnj+t8Wsd9VQgkkmESyqRywmtP
	 j2hX3tBO7ErnP5UjGjSesDIx5jHQQ2QKXIBjHgAXauWNto3nTA1ZeRoo9uDTmEeFi8N8G
	 7C88gtlihtvRzGMJeuQPgNI0k+2Ta/WsMgKNzSIFm5WI7qGnzeO4sprLJBRb1iZv3Yv/b
	 aAWd64lvFL9KsiCVIa9Rh9B6OfEEEra3EdX7s2nyyzBLcuPU/kEEHn7BDr9Ht+QrZxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199160;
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
	bh=KBqANYBt+ySipWmPUPwAblFoCG9MGqXOiUdQT9ka4Hk=;
	b=lFCrieCZ6Pxb7p6yHhvAoU6nKAEqk83s+6EJddLu0POror/lg1l9rgy23vokqnUJgXGG
	 bGg+vaYa+V7FrvF8n0KIyTTFQZ/TxGXGZ3ZAegvAnDuW6f7e0MSEwYcC+LO8sFDnfHqXW
	 OHnKlb+OZnnPFEh1NDJNvjFpllFrqrIFbEk3IgWccDdPPLSVbpQvU9xJXLivwlit1Tc4y
	 Ia4its66Mu84GL2X4j192LcpkQ3Dkr7/cz1vgvZlgUWO23+yFLZMX+RqzL52Aym/29K4Q
	 whhoCzUijV+GikSjwkU1xDKqKp5bYCuD6PvlDqw+FUq0oaPKPbZpB5MhuniIw68ZjTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=LblTj5Qj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.38
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012038.outbound.protection.outlook.com [52.101.43.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE29606A31A;
	Wed,  2 Dec 2026 08:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=LblTj5Qj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ulZY4MSC0Ees1unlv9ra80CbpKiiagOKq0ScJ3u2IuCUIDqs37fCM3yqalaVhY6O6WdqYR5NgnP3tWXlLPjmBoXNAhuZWr92yJ4D3mzkx7UjUixwhkrpaS7acUmBZXFCk1ZdKv6wmK9qvtyKPoNY8IikuhLxZ14ZZbTyOqLt5Xq+kMTJ4uwS0S9W+56B7Mj7d8DfTCgPLGzrZWlbhxWyN3+oe1krDSYVjVbYgF8rsgM0u4s8IwoaVfiMnS3f3BXLz7qfNmdwBGfi1fkBu9j+BnRzuBT0sx6SwSIo97QwphrsTa7tuim3gdXwWDKWOqqlu2B8+vYqwY8R1oep27DHgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KBqANYBt+ySipWmPUPwAblFoCG9MGqXOiUdQT9ka4Hk=;
 b=XiqNB69gGragnMFI8wHOw3cKmBYNoz3rBYmE7SZ5lnpFbwGERXkUDz3blHuBmhaGapYAcJYs3RwW0z6OLx824NWAeZbAvbmbX75VDZ1/K4HtDTfLcfEf15kE9KGLS7Xi46kXuJA4AHsQPX6BQjgxlEqWP1rdEkQvx9ZW38ZnzksPeUJtmECq/WiKJtkVRE6w7UqNU8NUxldbSad6U/e0PdG+vgBUwP7spEWmtIC2sT+DKM5OJZ9fk3zBuSSrJuOOgA0o20tUOSw0xTsrvCENFn12WhCWcFfRMxECv3A0OlJ/ppn7Wqo/oO7B1YqrjX8tSw98WuTju2/CfeKcGgMGUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KBqANYBt+ySipWmPUPwAblFoCG9MGqXOiUdQT9ka4Hk=;
 b=LblTj5Qj6a784daKfGdpj20DXUkeMqSQQ9U/r9T3tvAqN9DSZABbiyGZuC12JjpNZaA4oTS4CtfD4Vvqw5zEvrYrNhoOPDaQrDoqx/VIUyqDbdKI3DcH3SnHKg9rF7sq1Tht8vn65tPbq+2oEmbgARWmJc4R7dBM2lTMo3d6bgjaCXOmEe5A9JdvABqNTab0WI2mJWsWxjww+0uk1iq74aRoB5el/W5vsI2tdpwPvSX7DRLVRlBQo1TSddN+hK/vXAPtzZsBHZE1eJe4JklqkZq3Cix3oD2ndEOHsej6gMdiuZOlRuJvs/d0VSB4p4TgZgIkdgJeI/v0VE+pyEWbCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by DS0PR03MB8295.namprd03.prod.outlook.com (2603:10b6:8:28e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 08:12:38 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:12:38 +0000
Message-ID: <984535fe-7076-4972-8e4a-f8e54386a7cb@altera.com>
Date: Wed, 2 Dec 2026 13:42:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read
 path
To: "NG, TZE YEE" <tze.yee.ng@altera.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-3-95a94a0aaaf3@altera.com>
 <0163d3d3-432b-478b-90bc-22d6c3f03656@altera.com>
 <60757981-b7fd-4c61-862a-d224047a33d1@altera.com>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <60757981-b7fd-4c61-862a-d224047a33d1@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN2PR01CA0230.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:eb::15) To DM4PR03MB6208.namprd03.prod.outlook.com
 (2603:10b6:5:39c::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|DS0PR03MB8295:EE_
X-MS-Office365-Filtering-Correlation-Id: 01974d12-9bf4-480d-050e-08df504c0733
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|22082099003|18002099003|3023799007|921020|55112099003|56012099006|261028144727099003|261026121527099003|261021123027099003|10067099003|261026140227099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	ENkTiM7HFBenVWptXYcTbZhNDUe+AvKb5+H3hfMAY5aGNeQFndCeerJL8kE71/1aVTDalPNqQ2oDAfg+c56yQHWUDvEvBi+MOvDl4yL0wF7UmIi6A0fNgUsrcDfXPs76uZN//PN4RF8h7t8bxEGifqBRjVB2fLa+i+792pma7Yc3JQlHNYlF9Lo3lEFUmqDKdm6NoPYjHZ6F4V79HmSNSA/L44RUgew+4ISEokDjYO8dxrZtm9fe8UhIMvE2ZV5a3bCR9mIPQlSHNI9rS9zOUcydfSbCFI6SXnQ+HfomsksZBe5vcGGS1S9bdWSD7AmijyrS+GlT+c6I06bRLqT+7vckBUL5A8hrB8KENXTBd+bKM/Pxi7yQMp7mXpgXyVfk0RY1JReDgW+NBx+7tqx+mGwpRKmzI96b31yM+Ax2EcXog7+MZft0uOUlzgxCoGnem0gwKm6sMhVQmRJsnRidmgwdLpDrGt2hIUcxMMjE1r/8CydbUusMNUZ+peOixNwLCq3tC79qe7pOjSxihs76n8qz97kD1V0dIVAyh8sspRtIfyRvEI9oBPLsiM3IuJlAPNnWQYbRw5lXCVcRietYiAiE5y3IWG3dEYQA1YFqlHb2E+JoqqWwR7fJx8GVG4oOR5UK3RVVDsMukarL1fE7b1rhkwijB8dN7pqFtmIfaVbdKIut4OA0jVDjqhEZKfrkB1bSn6JUtSxqdjOtLLX47w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR03MB6208.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(3023799007)(921020)(55112099003)(56012099006)(261028144727099003)(261026121527099003)(261021123027099003)(10067099003)(261026140227099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ckF5SFBtU2pLMmpMcGIvZk1GN2ZRclRWTlBNb0oxeE1TZ1NkV1RqSEN2TmpN?=
 =?utf-8?B?dHFSQ01FRGhHNk9EMEQ1dnNCODhDN3ZRYzh6SWptU3JuSG1Icm1jMExRVHdS?=
 =?utf-8?B?UFI4dTV0T055NnBKV1lFQ2hBOW82cEVMcW9zZ0dVZ3c3T2N4MnhFeEJhRFBE?=
 =?utf-8?B?THFXa3BxK09XUFNVNmV4U1RTdnhCTDByNDhxRjljUTZ2Q2pQMzYxZTUzdCtY?=
 =?utf-8?B?TjF1RGhyUGdlY0ZxSGRCOWxvV1BtRjljYVgzb3ltazJMdkRMa0ZsQ20yaStN?=
 =?utf-8?B?OVBDcW10SGhXc2hmVVpBaVYweEp1RG0ySEVUak8xeFJmTVNlOGJkcWsxNVV3?=
 =?utf-8?B?aUN5TWJVM2M3UnB1N2hhKzdPN1VFNHJyQWI0cmlIcm5CMlI2eFhZcHBMeXdq?=
 =?utf-8?B?ckViQ2NieFhabVZaWUZKZXpQRTl6ajc1dHUzME5ld2VhNjlkSm1td1A1aUFO?=
 =?utf-8?B?MURVeFlGcDdLREJpUG9UZmdQU0dkeE5rT0Zra0pXSU45RTNIakw2RzNrTVVu?=
 =?utf-8?B?TkJ6WUl0VTdIeCtjdWE1b0xaN21KTnJaZk5KZHcxck5zNk1IZTc1RTFxMnE2?=
 =?utf-8?B?cnZ1ZUVwdHJNZm5kcDNtODRJYjNCYlVzdVBRUW1ORzJ0NGR3ZkNsbzRpWVIr?=
 =?utf-8?B?WmNkallUcTlIVUl3NWEzZWJoS1BmVzhRMHI2SVcxNkxMZk9CMWk2S3BHWDUv?=
 =?utf-8?B?eG9oaFBEcmpBdlRiMWR4eUNWNlV0NG5qVlA2cTFrUHduVWo3WU9vQ2NjMmE2?=
 =?utf-8?B?aVAwcnIzdyt4OGM1ekNkb25FcGQ0aVp3N2R5TUY1MFlqakRxc2lTVHJValg3?=
 =?utf-8?B?Q1p1WDFrcXpoVWg1MS9nWHZlMnprZXl5YlFSRFhGU0tRV21ONHpDTFpNOUkx?=
 =?utf-8?B?aE0vZzU4amxVdUlVSkFqMXVnNldqMlZqeWRMS0Z5TlhGZUZFSW9Kb3VFRHJm?=
 =?utf-8?B?Wm42bWVBaXRja3VnaDJTKzNsUGNydnRqWmh1ZXJMMGVzYTIzMitMaEZQWnQ5?=
 =?utf-8?B?OEo2QlFtL1l2dkJFM2FZR25Tdm9sZnpSM042VXNCSkpoQmpWMnk0dnZXMk5s?=
 =?utf-8?B?enpTaXgxUklaWjE5TWxGcisxd203bXQ3ZTczUGo4RTgzS3NZVXM4STBicEVS?=
 =?utf-8?B?R0VCQllpQVpwL29FUFpUc3B5T1JVS0N5TDQyZzJ6VHVUM3Y4NlJBTUFOWTRp?=
 =?utf-8?B?QkpEeU0rNHpNWkcyT2ZrYkFZei92R2hKN1hiT0FBa2twU0RDaFdmNy82QkVZ?=
 =?utf-8?B?cmdqdzJrZ0xyaHEvUGNaZjJHRmkyYkVmZGxCRUR3UGMvc0xuZHhxQVFvbU0y?=
 =?utf-8?B?R1ZER01zcFUvNWw3ZzQ1WjhqaUpXU2pGRmtScHY2cGNQSU85Y0laU05NNTdq?=
 =?utf-8?B?Njl5b2FzNEU3UUJ0UFVxUGVxM2lDZ3dIZHRpR0djVnpZTnFray9QN3ZIcUUz?=
 =?utf-8?B?SkFHY1ZIQWVsV3FTOGZlN2dYbE56WEdoeDA4UWVzQVBSZ3JwamVmcVlXOC83?=
 =?utf-8?B?VGU0d3dhZHd2L1NpRTRpaE0rZGlhMGpCOVNOQ3MzekdEVTVkYlMxYXllOCtR?=
 =?utf-8?B?MU84cjlBeHRkVVkyM2xGMWR5YlR6STJlNTlQTnphSGFTUjFRNTFEME84N2ps?=
 =?utf-8?B?WXk4VTV0MkRzS0w2dDNuaHN4OGpYYmYvemNnUis2QklxODg5UW5BUGpnc2lC?=
 =?utf-8?B?elU1dHBkdDdtQzJML05sQ2Vkd2p4N0NDd0dVeEN2NFR0b0Y2eDg3NjdQTXEw?=
 =?utf-8?B?Rzlha0NPL1VldnNoNlM2cnlnalRKOGZHbGZTWjcwZHhaQXZBUTJDQVkvVHVl?=
 =?utf-8?B?MldyaC9KMk1BTGtPSFpIdVp4Z2lEU2pkZWtaZ0NsRkRVdXZkTEIwV1B0NjNI?=
 =?utf-8?B?WTBBeWZPN05xQit6SVlhdUp1V0lvMlhUZW9tRVFQTllaYzRuVHExblROWFcz?=
 =?utf-8?B?VXFLNXZtekFZOFFtcDRzMzczQnZoN0tzTkNnb3hoM3duVU80NHpBQnZzQlhj?=
 =?utf-8?B?bW80RGNpMUdmbTliZmJ1ZGNFN3dnUm9jT2NpUVBJa1c0ejAxMHNZNW9FVk1D?=
 =?utf-8?B?NnV1TFRkSUlmUi96ajd1SlNZMDFWdi9BdDVmNVh3MGQ5NUtkSThmNVZtR1Z2?=
 =?utf-8?B?RFRvTi8xNm9wUTFLayswY1IyUVlKTElUa0xDV1M2aU1qbmw3b3ZtbmFoSmdK?=
 =?utf-8?B?bXhVSExQcFpTTzJSd0RVY29hZE5SQ2xSNjVZRHZxNFl6c1hTbjNIQmhwZDZY?=
 =?utf-8?B?cDZPMUFTalBRNUJlWmVZOVV1SWpRQ1dwcU9zempYajJYUWkrTEpINU5sSkpS?=
 =?utf-8?B?TFBOVTJkWEt2Qjgybk9CUFhuZDkxM0FOb3NEN1pYVEsvSjZFL1c4YUc4ZUc1?=
 =?utf-8?Q?zJiwaH0d9z9zzPCo=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01974d12-9bf4-480d-050e-08df504c0733
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:12:38.1153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AGjf++TUq5nz+0Zm2QdNnAi/AuQVKdDTsj4RaKd6fs34eyNdD3wb04tYJ8cy8tg8qpdT947oph/WBRvZWHzUBDxHbFDBLHLr85BpHsXeEVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB8295


On 25-11-2026 13:18, NG, TZE YEE wrote:
>
>
> On 23/11/2026 3:06 am, Kathpalia, Tanmay wrote:
>>
>> On 19-11-2026 15:15, tze.yee.ng@altera.com wrote:
>>> From: Tze Yee Ng <tze.yee.ng@altera.com>
>>>
>>> DDR50 and DDR52 have no CMD19 tuning, so the SD6HC extended-read path
>>> relies on static PHY settings. Two things are needed to make it work.
>>>
>>> First, PHONY_DQS_TIMING (phy_ctrl_reg[9:4]) was left at 0 in every 
>>> mode.
>>> In extended-read mode the RE# (rebar) pulse is held high for half an
>>> SDCLK period, so its width in clk_phy (sdmclk) cycles is the 
>>> SDCLK/sdmclk
>>> divider / 2, and the field must hold that width minus 1 (0 otherwise).
>>> Leaving it at 0 in extended-read DDR duplicates one DDR edge and 
>>> corrupts
>>> reads. Derive the width from the clock divider so it tracks the
>>> integration rather than a hard-coded value: e.g. 1 at divide-by-4,
>>> confirmed on DDR50 hardware where 1 captures both beats and 0 corrupts
>>> reads. The field only takes effect when the fabricated phony DQS is
>>> selected, so the computed value is written in every extended-read mode
>>> and clamped to the 6-bit field. This timing model follows the Cadence
>>> SD6HC PHY documentation.
>>>
>>> Second, the remaining read-path knobs need board/SoC 
>>> characterisation, so
>>> read them from device tree at PHY probe and apply them in the
>>> extended-read DDR modes (DDR50 and DDR52):
>>>
>>>    - cdns,ddr-read-dqs-delay: read-DQS delay as a count of DLL delay
>>>      elements (each cdns,delay-element-ps wide), written to the 
>>> 8-bit PHY
>>>      field (0-255);
>>>    - cdns,ddr-no-lpbk-dqs: fall back from the recommended loopback 
>>> DQS to
>>>      the fabricated phony DQS.
>>>
>>> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
>>> ---
>>> Changes in v4:
>>> - Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
>>>    device tree)
>>> - Derive the PHONY_DQS_TIMING rebar pulse width from the
>>>    SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to 
>>> the 6-bit
>>>    field) instead of the hard-coded 2 clk_phy cycles, and apply it 
>>> in every
>>>    extended-read mode instead of only DDR50/DDR52.
>>> - Dropped the cdns,ddr-phony-dqs-timing override.
>>
>> In v1 you mentioned that the modular SoM needs ddr-phony-dqs-timing
>> at 0. With the override gone the driver writes 1 there at 50 MHz.
>> Does DDR still work on the SoM with v4?
>>
>>
>
> Hi Tanmay,
>
> Yes, DDR50 still works on the modular SoM in v4. Dropping the
> cdns,ddr-phony-dqs-timing override leaves phony_dqs_timing at the
> derived 1 on the SoM (same as the other Agilex5 variants). At the
> soldered-board read delay (96) that does hang the SoM on the first read,
> but the SoM's phony read eye sits at a much lower read_dqs_delay, so it
> only needs a smaller cdns,ddr-read-dqs-delay. Sweeping it on the SoM
> (phony, phony_dqs_timing=1):
>
>     read_dqs_delay   result
>     0                pass
>     12               pass
>     24               pass
>     36               pass, 2 data-CRC (marginal)
>     48               data-CRC errors
>     96               hang (first read)
>
> So now the modular DTS uses cdns,ddr-read-dqs-delay = <24>. In v1 I 
> centred the SoM by shifting the phony strobe (phony_dqs_timing=0) at 
> delay 96 (follows other Agilex5 variants); v4 reaches a valid capture 
> point on the SoM with the read_dqs_delay knob alone, so the extra 
> phony_dqs_timing override was no longer needed.
>
>

Thanks for confirming DDR50 works on the modular SoM with v4.

 >     bool cp_use_phony_dqs;        /* bit [20] */
 >     bool cp_use_phony_dqs_cmd;    /* bit [19] */
 > +    bool cp_use_lpbk_dqs;        /* bit [21] */

One nit: Please put bit 21 above bit 20 so the new field
follows the sequence.

Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

