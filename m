Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349467;
	b=eg2mgT7xTaOl27i1P7QuLsFdY4v50swac48patbJXhB0fHrfr6dQE9DpUz09bMWxdKxK
	 9LkDE+9YDxZkb7qC4bo8sb1UrNN5yVWj/iVgi6BTO+via9F+Bhl51lLw8dA/vItEVYAaX
	 wpebVPzHM0vXV0hYckTnMr0TZiNWBVdasnzuBJtE0dpeMlJ6biq8L5/llOPhzyQLok/he
	 ecfL2vcuzlAu9qwprbkGlz89EjdC43rwA4lUSJr8FVzT6vPqCKfCU7Yfh2mW4PYHh7/Nt
	 tnAO+4WbRTnGYVEV1KKHQ9QkLnyCX9pR6oO/MXcYwfDmn+coTWf4zu2d20UWlX5cOvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349467;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=snO92pjGvBzyyeRAgHSD5XrioHcgBqsPUEHOsIJ1vfs=;
	b=Q93TWhPIzsb1uLjQkNOJNhx2EBSgtW3wxs7VfnrXX3fGuohcmT+S/JDb36pgiA7p/jOr
	 isuCyZqRvQ7rsprCOOAz6cfDTAgpnCvnxX+Vqxy6luFachJMTN9YU4+RAJ9rQk4CCzqb3
	 jRKZk88k3to1pf9rkEXPHMmJX0ftkbxpP8soJL1jkhaeahWKP5LBdbL+V0BBdk0Wz9veX
	 DMLsXYt9/PQXIOIbhogygIWzYEnUXiTvKH1n2C9RXa2Rf/tODb5n5Pn417NPUPoAANeTp
	 9dHMbcARH8QFZGPx2+arX4FSI3a+jDt2vEESLPcczBWOYjgVhppQTPc24elZVBSQPRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Mi7k6zsU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.40
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011040.outbound.protection.outlook.com [40.93.194.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A359606A32F;
	Fri,  4 Dec 2026 01:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A359606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Mi7k6zsU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q32ermKN4QCbFUDYTP7tIL9bKLFzEyZzg3LtTvbDxY0V4mY/wU32qCM9PxbN4hd8TZ6NZpsMeaviI5LxEW+ilnY7TH4RG3/b81frm05z4ya9UHQEg0wyLNz/0uTt249txepLMS+p9B+KCSIY82KYefHcQBLchOuI4mLkTc4oLE37TYyEyYXT8lEd4iRfGddrHWt8ma4hdApDT8AHDq6E8pzHn+E5GslSsXijaVypRtZE1R4/5g0Z1xZuJd+WpZNl5S1J4BJSYwjmW9vx/ob2xSuKLK5fdWLzSrkKOBLjnGO354j0YyOWvuCUTfdgR+0zSH8xavAstkjA4DmhpsD0gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=snO92pjGvBzyyeRAgHSD5XrioHcgBqsPUEHOsIJ1vfs=;
 b=KHMzSyKu6ZC21NB0z44DV1Hbcqgpnw5GMRRYoSYO2co57P0Kn+/FNYHcrtLusPXtu06WdvEjp9cAm8FuJ3iSfFyMnCHf9UpB3Y+Th2AYttdRZn0RWNDLGnDQwnreh3i1BzRRBMvV9SchFNFut02T81nw9ZpgrVYCtaZqleLLEU2bFYqkjYRfHmp9QcJL3EfuUqiOybKFZxKe5qE4WlhbDx6V1FP7GW2GP4gqNq37Ri6+Yd56p0kYujcqgTXMG3nalza4v6UKKqqgE90QrrJTc3X5wHYtECudBjM7fUVG//Yxhiu4Mg099x2GInaHozJuo4XIbtJ7Kg97Wp/wC5R7cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=snO92pjGvBzyyeRAgHSD5XrioHcgBqsPUEHOsIJ1vfs=;
 b=Mi7k6zsURbsUq1MTfRR0X2+FKbxYhjQt3GA9goGeCgUNCTQ7hM783lctj9Pe/0310JW1CM47ySL7xrRFvDMz3NTa0LJdmntKNc5Jm175T/xnvLstG6bexd0ddGSghbPWVb1WbZSH1w4c4GjOf0k3oBeDzb5lRLCU7VGA5WXhMK/pHkl5muDqnVQ3/DofZDKQM7VIRhCJ4Ukma2JpoCrrkqYp20BOmAhtvz4SeIMoYYzPe7k6mGvr1UOd4hu96UcHX7TVL7h6otARbHpiXbFlAz19od14N1RTcyG31L8HyQ6Ji88cW2ecupzMssvdumeXTWp57TzAT2ZCrpb9t5OjPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by PH7PR03MB7048.namprd03.prod.outlook.com (2603:10b6:510:2b2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 01:57:44 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 01:57:44 +0000
From: tze.yee.ng@altera.com
To: Adrian Hunter <adrian.hunter@intel.com>,
	Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH v5 2/3] dt-bindings: mmc: cdns,sd6hc: add SD6HC DDR50 read-path tuning
Date: Fri,  4 Dec 2026 09:57:32 +0800
Message-ID: <20261203-sd_cadence_ddr50_v3-v5-2-103e98bb8b29@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261203-sd_cadence_ddr50_v3-v5-0-103e98bb8b29@altera.com>
References: <20261203-sd_cadence_ddr50_v3-v5-0-103e98bb8b29@altera.com>
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BYAPR21CA0023.namprd21.prod.outlook.com
 (2603:10b6:a03:114::33) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|PH7PR03MB7048:EE_
X-MS-Office365-Filtering-Correlation-Id: e55c5519-0b56-4c3f-3c75-08df51a9fccd
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|261009223027099003|3023799007|22082099003|18002099003|55112099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	FH2o0cJwv6PGy7KQXiJ67tBBVBwIrqDamxj8zuOL/c1MlNknwfGlpJRzxgkdwkt3EY6DgisrhDzgWXupEo7sqW68EJ3kPMH6ybLyh4k8YEcbNLR7sSa+6Q1mXIrmVWO8O8CFuuPkMkjHMPHFTwmW+BcSNMZuO7u7RSnqr5vD/eDCHTNIW0Ryo9IPwEiUKwi5bXIwczHdJ9oLd4D2U7LYgtzOBPfwAjj2P1yWYNryLgFWHrCNvB3ART8Vq9UO/R+dX1+2Q0z4GNecwQ1qzphpzj4Q3AH3mQwGizwxJOVJRmO/qTWd3auhj0OAfr6gY2Hxu5tv4fNbESxcbRHD709Qhfpc0ZyiqbpYzaBIwc3seZPl5CFjzrzHkOm4/JLL81jjE3WdfyJHOxmmIuzOFTUrzwwhP6ggUQQmdkLbUUbzTuaqe/1F+BPDbupV10N5yZnEGyweVDe6qXL2Xmzm3O96qrBUo40rWseBq8P0Vd90pp2LS5di78roPDdLdLjVXyoSQcma1a8FpATj1BDWmj7txWkDOqpGjXQrbg2BwaZZyGtjescDVPYdoyJLM/eQtKAcRIT8tpMTlJf4yMVji1sAShUTXOx2j01VFH3jeCAB2wIUsKquYbyXRodycLLmCbluJ6+XNwYMFoymFruHi67yGRO87H5wpG+SKTBuw3Sb83k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(55112099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cXVBL2V4K0x5cmpYc0dITHFXUkl2WVJOWWtBQWhwek1nOXREb1hQVXZIbHNy?=
 =?utf-8?B?STg2a3BaV1pYT3lJU3lVZ3hzcEhFT3g2Tk96QUt4WDE2MmovOUtIblgvbFpW?=
 =?utf-8?B?ejNJUXpEcUE3UVZKejRBNGlKcnJKR2RzMGpxK3FBc3BDaWwzbmFLalNxTTU4?=
 =?utf-8?B?bUx1dkhtQ0oxaGgzbTJwUXZHeThOMVRYVW14eXNQdW5UcXprN2p1SWZlTzdv?=
 =?utf-8?B?RFMrUWZ6TExXRWlHZHlrY2t0bFJQelR5amhxeE9XL1NTQ1kvcnlhNmx1dDdw?=
 =?utf-8?B?T2VTaEtKNngvWXJJWElCR1ppbXdQanA2R1QvZHo2ZW05RTJEWUJVK0dsRkV5?=
 =?utf-8?B?dWZzVzdQeEtzNVRseGZQWkU4d1hqV3ErWkN3N2FtdUdaUUFVU2Z0QnRwZDBn?=
 =?utf-8?B?TGVIcmNOVnZhalExU3VNQnJZNXYwOTRoRkwyT1NWTmtEejhNak9INWFIa3VV?=
 =?utf-8?B?cGdSdjVQaDVYK1NuUG5iRlBjUkZiLzZsN1ZtRkJUd3AwU1hzUkJYT2xiZzMx?=
 =?utf-8?B?TE9TQlFjTnVmRGIxOS91VGh1cVlDK0RpczgzeWg0NGNqSVpZelFuZ2QxKzR4?=
 =?utf-8?B?UlVyVXpKNnpwb0hoOUZLa29uaEo1Y2NVRkE3ZWlZUFhjdnFKc09YZTFWSWox?=
 =?utf-8?B?ekpWbjMxNXJkdG53dDNzUk93Smo1b2Y1MDNwTTdQUXRnUzBpdnpocnVHSHVQ?=
 =?utf-8?B?QlBjQzFpSGZRRyt4MHFIa2syNkZrWVdhNWErZVJEZGEzYkx0dzlkc1lNbG95?=
 =?utf-8?B?dmFUTlU5aXRLT0VHYXZjNmxjRExIcHBreHRIcG1LNCtnY29sRXAwMzI1aWdH?=
 =?utf-8?B?VmlPeG40NEdnMDNWUkJkWWVTQm50aGFRQVNMNC9VdThKNC9hbEJnUUlPWkZH?=
 =?utf-8?B?S3NOWWQzRnQ4MlFJaDhCdzJ1bzZRU3pSbTZrczFHNmpnNVpqSlZuT29KNnZR?=
 =?utf-8?B?a29Ib01JWDdWdzhxcmUyVG1BdFV0RUt3Ui9Cd1NHQ0NqeFBsRzNpUmdHMzU3?=
 =?utf-8?B?MUh6QlZrVThiNElINkNXQXdrYW5URVZBM1dnSkhPWTRsR3RyR0xGREhtTXFP?=
 =?utf-8?B?YnhHWEplTVU5amtETUpNTkJDTS9xZ0N4WHRZWnBuenhCUWVPN2RJOXhuQjJ6?=
 =?utf-8?B?TXJiWkJwYW1XNGVLam9VZTIrVEtUZzJQSXlFVTNsS3doMFB5S09LMm9WYUgx?=
 =?utf-8?B?Yi9ZWWRPUjhFVW5Sdlk1cy9mR3A1VEhWbGpNN1VJNjRYOXJwME5zVTkzS0hn?=
 =?utf-8?B?OS9Mckd2TFN5Q2RSZk5IVXJJVGtNRWFydDlST0ZkMU5tcDVjL0RnbHIzMVM5?=
 =?utf-8?B?Vk13RzhBWmpSa01HeVFCNmdlUFdWLytjNHoyNlRTZEw3aUU4WVlNN1pNc1kv?=
 =?utf-8?B?SEp6b1BOWDZmS1Zxb3B5ZDBoUEFoK0loNmVSZmJzSWd0bCtIRmN3bG5YUytV?=
 =?utf-8?B?UXpKOXpyTUlibjRnejJyb25Hbmc4M1lWQ2o3VmRrdUM1M1BxK0dPU0NNT3hJ?=
 =?utf-8?B?RDBBcklFQ1duUjdYblkrYWFZTDRoOTE3eldmTkJMQUtlYmxvOTJBdjVtQWJs?=
 =?utf-8?B?Umg4VzJMek9QWnRwbEZJYzdub1EzVFNhMFU2SXllWFBtTGVPb3g0c1E4Zld1?=
 =?utf-8?B?aUNhM2kvb2dsdStMMDlvamRZOXdJZ2dzTWVBM2tTcFcxeGpzWjB0ajJGMjBn?=
 =?utf-8?B?MEF3L0duZVpSMG1QZjNEUnRuZllRUC9WUzZucng1QWh3SWJOOXRDMEFhV1Ri?=
 =?utf-8?B?eXd2dC8rbi9ZY3k3M1Q4WHlvT1pzeENXTy9xVW9MczRQM1dlcWVkVzUyc0Z2?=
 =?utf-8?B?SDBjRmlpL2NucTBaUkw0WlhqMmIxWkJJL1o1Nzl5VExxc2dEOEQ2d0NvQ1Bz?=
 =?utf-8?B?T21MMkxzQXpCNHF0RXgxZ3NPS2VYWEExVTdSWVlNMzZiVjFZb280SjkzYitp?=
 =?utf-8?B?Q0IzWFZsem0xMVR0eHdENnYvRTFKYzMrd3YzTzQyU3RLNUU3ZE9MMEVzWVVx?=
 =?utf-8?B?N2xOQThvWU1GVzZnclc5a0xVQjBya0doWlNkYVFLVXVnN0Q2VGlVWDU0Z3hp?=
 =?utf-8?B?Z1JPRG9jWCs3ZkdaYVY4MFJyQjJnSmwzQzBCaXhyMUg5aTZvbWtMYy9ZOFA5?=
 =?utf-8?B?b1FkUWJweXNaWDZhOHNDQ1gxUXhITXVsNERIWGFLSDVkbi9yM0xSVzl2Zy9o?=
 =?utf-8?B?T256WjFPU2VYMTc3dGpaeU1iNjFSNEJMbFN4NituNmxtdnpVSElnbFJGNzFl?=
 =?utf-8?B?ZFVLbFhZTmhMRzQzejhyVDJjRkU3QTV3RXpzUG9mTU9UYitTd2ZKN3dKQnlS?=
 =?utf-8?B?WnkrOHZPYjdSVDdNQzlwaDJiS29xZmdpNGxaYjZYdG1GTWRvRUpxQT09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e55c5519-0b56-4c3f-3c75-08df51a9fccd
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:57:44.5696
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JKii143wVRpGTQC3BIEe9OkDCXy5HTnxuA+R9MqiteffTRG8+M/VgD0KGptAzFDNwcToknn8FTTGRHgm6tZFkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7048

From: Tze Yee Ng <tze.yee.ng@altera.com>

DDR50 has no CMD19 tuning, so the SD6HC read path must be centred by
static, board/SoC-characterised PHY settings. Add two optional SD6HC
properties for the extended-read DDR modes (SD DDR50 and eMMC DDR52):

  - cdns,ddr-read-dqs-delay:    read-DQS delay as a count of DLL delay
    elements (0-255), each cdns,delay-element-ps wide, that centres the
    read eye (default 0).
  - cdns,ddr-no-lpbk-dqs:       disable the loopback DQS read strobe and
    use the fabricated phony DQS instead. Loopback DQS is the recommended
    default; set this only on boards that need the phony DQS read path.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
---
Changes in v5:
- Added Krzysztof's and Tanmay's Reviewed-by.
- The binding is unchanged from v4.

Changes in v4:
- Dropped the cdns,ddr-phony-dqs-timing property; the phony DQS
  timing is always derived by the driver. (Tanmay Kathpalia)
- Dropped Krzysztof's Reviewed-by since property set changed. 
- The two remaining properties are unchanged.

Changes in v3:
- Re-expressed cdns,ddr-read-dqs-delay-ps as cdns,ddr-read-dqs-delay: a
  count of DLL delay elements (0-255, each cdns,delay-element-ps wide)
  that maps 1:1 to the 8-bit PHY field, instead of a picosecond value.
  (Krzysztof Kozlowski)
- Added $ref uint32 and maximum: 255; dropped the redundant minimum: 0.
- Used plain description: text for the three new properties.

Changes in v2:
- Retitled to "dt-bindings: mmc: cdns,sd6hc:". (Tanmay Kathpalia)
- Renamed cdns,ddr50-* -> cdns,ddr-*. (Tanmay Kathpalia)
- cdns,ddr-read-dqs-delay-ps is now in picoseconds. (Krzysztof Kozlowski)
- Replaced the read-DQS source selector with a cdns,ddr-no-lpbk-dqs
  boolean. (Krzysztof Kozlowski)
- Reworded the phony-dqs-timing text. (Krzysztof Kozlowski,
  Tanmay Kathpalia)
- Dropped the SD4HC note. (Tanmay Kathpalia)
- Scope the new properties to the extended-read DDR modes (DDR50 and
  DDR52). (Tanmay Kathpalia)
---
 Documentation/devicetree/bindings/mmc/cdns,sd6hc.yaml | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/cdns,sd6hc.yaml b/Documentation/devicetree/bindings/mmc/cdns,sd6hc.yaml
index d5ea2717904b..9f48a737241a 100644
--- a/Documentation/devicetree/bindings/mmc/cdns,sd6hc.yaml
+++ b/Documentation/devicetree/bindings/mmc/cdns,sd6hc.yaml
@@ -74,6 +74,25 @@ properties:
     maximum: 1000
     default: 24
 
+  cdns,ddr-read-dqs-delay:
+    description:
+      Read-DQS delay (DLL_SLAVE[7:0]) that centres the read eye in the
+      extended-read DDR modes (SD DDR50, eMMC DDR52), which have no CMD19
+      tuning. Expressed as a count of DLL delay elements, each element
+      cdns,delay-element-ps wide, written directly to the 8-bit hardware
+      field.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 255
+    default: 0
+
+  cdns,ddr-no-lpbk-dqs:
+    description:
+      Disable the loopback DQS read strobe and use the fabricated (phony)
+      DQS instead in the extended-read DDR modes (SD DDR50, eMMC DDR52).
+      Loopback DQS is the recommended default; set this only on boards that
+      require the phony DQS read path.
+    type: boolean
+
 required:
   - compatible
   - reg

-- 
2.43.7

