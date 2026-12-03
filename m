Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287499;
	b=AELPtcl70EZoF4XosdAoQuNh53AommQGfMD4YcXwwJtSFrCG1ubwD47yXDOHVsg4dOs0
	 78yWc0DsqElPYT+mf91kZ/QwKfG3GgivzmXQoBV1x6wswq3XSkWOW5YWkDetIYDN4jK+3
	 gsOKsTTusYw2p3rw+ksHBfe4ePphBTUTSmJ2RD4KnjBgiK9/wdHAvEyE3NKHRNC/Vbg2k
	 72ZwAH3TA7neDM3g3yOUZg3KMxU2iW7hjLcNXEDHJrlqCtu0UvXVf2484rSMLgcfXcMSB
	 VtpwtSgC+sfsIFQm9bEhen/tOfY+rhIjUhojspA6vskQWcTG0gu2ynRkjiHektFkuuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287499;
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
	bh=C8YfyHsfJlKi1V31DCfjVYUKodL5t6xsncdzNTWqCXE=;
	b=e2OoQnmtnJxn53T/DsW2tyTFxYNZC1Scmoi75Nka8d74f16GEMYu2a9zpI3gTn9gYuH/
	 d0VoCqi61n2o9DeI+IxT5Y3RqsjRpdXIxD68zynpjBhSMEbYsX+wxE9awcpDlOiFiyryW
	 ppH09Da6VTwAOX9Fr7d63Sn/HPWJljVz2ocz6sXvEo8SwOE/GAPf/03M3rYWp4f4Rla9i
	 MdH596Psh05uvhGg6+veoevAxzQxs429spdSUlVCthxN1jMhe6Z6I4ZG3o5QbkPk/iCY5
	 rj6tZ+Dt0iGAAmKng++D6EZNx2MQQmU3kABIWkymWUmDR7yC7grL4MUpbPxv/Gmtpkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=SDfWbGzT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.52
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010052.outbound.protection.outlook.com [52.101.46.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1CE606A322;
	Thu,  3 Dec 2026 08:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F1CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=SDfWbGzT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dzUCLqbwNee9Yi/IUxGT8huF9VFKmvVtyZBsTftQjF9elDkW5wkEAbG5h3DamYdm+m/mHhKQPYFf7j5Q9YcP0XJOMzp6LRvd8MfUY8XntCY0+juDnZA6TrhwiBJjCZjDhVG5yCTNzHXPBlGRnDNFhR9nsKZscXec/IP0Po0f9wTjFBcwa1ZniZFNeYb49lR/snWjy/OmWplYVl1pPrN+z9UwS2YtmiJNp4TvdvnMguRyy980yhrrw00LgQFmBD1emo7mWfLCKEqpm6t0MwF2XKdMjEOEvapMX3l7I+0II4Aw75JklafjN+L8/WO7SpQ5tLMsMuMUPFX6S3H0NtiaNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C8YfyHsfJlKi1V31DCfjVYUKodL5t6xsncdzNTWqCXE=;
 b=lk/UKZxEqb8dJQTlPhPNrDAU9x7DXQQ7V/X+t5bNiObK33mQAdH7MQXnO/RBFbPxr4T2iH8ZRosV7/sgubZRNTpIVdj3YOEOEC+zlLU12XOLxCtloD4V5wRDGJSN7SCUtQMYAGu6PT98FmYzL8c6TgVH6Vq1/uJEKn3OwGP5v3WcF9idYM3xkoyhEJb9VuV/NcreGK4agF5iaPxXB1rxdzhyeHwI87k+b+eY2KPdAqv4iz/EgfOvAabqmRncQIRkohpH3R3s6bnFoiHG8Z+wI1UFdc/2BCxp8IYMXT/aKKJUjX9gR/Tivn/6UOhXCVJn030tkGq2fzmn8uuMOmN+hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C8YfyHsfJlKi1V31DCfjVYUKodL5t6xsncdzNTWqCXE=;
 b=SDfWbGzTKgPOOjHeEAlJ3IFV0KTRj9g4VbB8hrIShcmmP6C4M+zAY26u8zmdtX0U8EwH7gFKbijtfa8c8apnW6p9fyyqYHspwQkErfersL2qyvMqKSvQll98Ej6MKZPVlis/NWBJHIJL0Tt13p5w9PX1PNlpblYbLOHTTz5tWKj/s9mXDwknZHXbK2nIuEm/wT7eNqGK6/AUEa/HP9h7BbP6EDVMHdFah9UOpv8jPW66UpBfEL5zX8KyquPbR6CqNgTRqDBso30+nSRSoFePdd+Qt3m4NbhM1uegUxpw693piyiIqS9gSjY4XoZMejv4CxRJ4VKEIx+kVCsOKDpsRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by LV3PR03MB7684.namprd03.prod.outlook.com (2603:10b6:408:288::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:44:54 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:44:54 +0000
Message-ID: <3c7c58d6-c11f-41f9-a114-81cec932d083@altera.com>
Date: Thu, 3 Dec 2026 16:44:46 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read
 path
To: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-3-95a94a0aaaf3@altera.com>
 <0163d3d3-432b-478b-90bc-22d6c3f03656@altera.com>
 <60757981-b7fd-4c61-862a-d224047a33d1@altera.com>
 <984535fe-7076-4972-8e4a-f8e54386a7cb@altera.com>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <984535fe-7076-4972-8e4a-f8e54386a7cb@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SIAPR04CA0026.apcprd04.prod.outlook.com
 (2603:1096:4:28a::17) To SJ0PR03MB5950.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|LV3PR03MB7684:EE_
X-MS-Office365-Filtering-Correlation-Id: 54071c4f-b831-4708-9114-08df5119b3b6
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|3023799007|921020|18002099003|22082099003|55112099003|56012099006|10067099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	VRISij3VdnKiuQdSJhfbO7yH7wDi0gUviOA3dzrrKGa0alNnqGMkNIee7nRnXL6NMa2IFBY0kUPESjjtMO2lLc2oQrtfxsYafuwuwlo6YiAaF1zhnLQpUcjddKmejoAhv8dpSFrICrPJnUBYVzkIn9qXWnIzJeIizjcNUE04CiaUdy+MXVMWMGV9IyyxAXqJbQjiGHGLdDR4RS3QTJrU4xcFgsS20H4hjkx2XG4eFgcWdvn0kVo7bdQ0ocHzYs3VpKXXuB0/sMwi7HDZjAMTleUuRV22eG9nsz8P4+NpAITnERD/g4rZVzPDFJEPixTkzovsCcMqYghDEOom0S0gDZeH5V1BKY7uTTCIk9Le65NjwaobC+ERBFPSkT4wN5SoOsJ+hhsFCXUyzi/uCb9X3rhAEXLOnO6pxKk9+pGLGzrRJnRNlfMfjBiigzl3ro/bmwFa9d3WhiAOwHu79VlSvzrRI76TjF+vb/owj6MQu7yEZoNYoLeZ0yS/13N+sdDyFEikgFtQvchJWJHGLYKEpij0CuQCQr5Zqhi5j4gKBe19Urfo64Au9Cd0lHjbt3P+iCvcC742v2ZZmRhtH5osn/HflU8LCZ6CZ959bOhJMew9dg8MTTODa4sMIHn0UH8pM5TOkwJNcTiejFENda1eU9Pmp4zrgT2NDqA1vdgk5/IOBh8g6yQDoIMCR3YXfpUu2pDfLmN510n+vPskAmoVDw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(3023799007)(921020)(18002099003)(22082099003)(55112099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VllRak9walA2czJQcG9sNWNDYlo1enRPVmFMTzhycHZxbU1HVjFJZVlrTnBs?=
 =?utf-8?B?WmVrNHd0b3J3aHltdkJqeWNHaGRZNXAwcWdPNFlVTXZSR3ppVmtUbFV6OTl4?=
 =?utf-8?B?bDB3N2diT2VQanRwTDJaN2Y3d21rVkphMUh6YlVyclA3dlJOVTRpQis2K3Rn?=
 =?utf-8?B?ZjZCL0prMkhpSGxJbUw1NUYxK2hBbEFuakxNazJ2a1BXNzhqdFBFclNGekY5?=
 =?utf-8?B?WGIyZGVzTVE3b0hUZEpod1BXN3JYdU92eHUyaGtnclY0OEZIcEt1UVZWakVp?=
 =?utf-8?B?QU9COFJMNXJTZndaNVkwOUxvVzhybFRGSHM3ektRVktDMU9vV2JaclNkUWpp?=
 =?utf-8?B?UGxNeWhSQkZNV0FuaFhmK0lsRmd1NHREK25rWjI4S2VRNEdXb004Nm5MS1Aw?=
 =?utf-8?B?T2tPM09pR282eUsrRUlnK2hYWVBGSUlGUnB4T0xHZFlkczl6SmpZRUZzanF5?=
 =?utf-8?B?Z3BaTHBlVWVoZ1RLK0VvSkRUdjRNL2h1VXlKQ25lbU1DTTZ2eUpFS0cyWm0w?=
 =?utf-8?B?WEp2bmI0eWhsZlorT1lLTjhiYlpTejZYL295ckdMUFQ4eThiWDh1aCtjekE4?=
 =?utf-8?B?andlcFB1VmpuY1c0aXhpeTg2T2daS2ZSNmwrWUIvWVh2YStpcUlNVlpxcm02?=
 =?utf-8?B?QlA1VGd4S1RpcUpHMXZoWHNUMno3VjNqa0Q0SGxzMVE1YXpOMkJYNTgwekRq?=
 =?utf-8?B?OGxzMmxQTG5iSTQyQzBUWDZQQlRKclU5a1dmd1Z2bUlJbkdmQUJjcllab0ho?=
 =?utf-8?B?QnNqV0h3bEk3YXZpN2psdzRGQUNMVkxlWGlWaGI4eUFzR0tyQzBPY0wyblNn?=
 =?utf-8?B?VjhWYkYrWG9nNklOTWs5MHVGWm4vVHc1WEgxVEI0ZlN2MGZUQ1hFdERadktw?=
 =?utf-8?B?akhwSGhST2tEMWhvR2FDbFpoZjZyU1A4aWZkSlhNZ3l3U0hzYW1zd0N4L2Vi?=
 =?utf-8?B?bTNkVnhrY25nUnNRT1hDUEdxb3RwM09HbWJJSWd4eXVpZnRuY3lJbmtWdlhY?=
 =?utf-8?B?eTJOQUlxclVUdVBoS3NPbko4VWd6azZmYWNiOFRQVERFTWN2QUpQQUpzVDZC?=
 =?utf-8?B?a0xHRzlMU0NaK094VENwa0lsZFd2UXV4YzJ3ZTR4cVduL3VveE1CbXRhSXZw?=
 =?utf-8?B?UUw0cS9wdk9LNit2V09Kcm1WUGlLeDlLSXk2Ny83bmFoRjZmTElReHVIbHNR?=
 =?utf-8?B?QmtZbENmbE5oQnRNWGVLZmZIancwMHpaazBMUGFLc2trM0xVZVBjaDNyeEJ3?=
 =?utf-8?B?MTdKcVMySEw1cDRCd0VhOUhqMnFRdlFuNHdnME41aHF1NnI0dHVjSm5kc1FG?=
 =?utf-8?B?VlE2bE9aanBEUVFRekVsWHdMZlhOYkxzeWk4ay8zRWlOWFQ2cGVoY05nYkZ2?=
 =?utf-8?B?RUdGU3NVb1ZWbVVvSTdwOWlkVjl3NkUyRFI3b0VIc0lXSmZFV3I3RExERm5K?=
 =?utf-8?B?dXplZWdUM3Z4Yks2MjZMRjUybTF6U2ZabFdYOFQwcks3WWw0T1JCYkpXODlV?=
 =?utf-8?B?TEpLYXFoaTlXWFZGT3k2a0VqVnY4eGR0VWMzTVdlQWtUaGVIaENMNC91b0hj?=
 =?utf-8?B?MWc1VmpDRzRNS3V3M0d0VS85eklpKzF5YkFUQmZSSDRHT2JuNm40dCtNbzRp?=
 =?utf-8?B?aURsMERoQnByQ0xvOTFlK01FYzNtNnZuV2REN2hsUzV2MGlSMG53OVRuN1BO?=
 =?utf-8?B?cThPQUNxSnpObHVVMlRHMUlMeWFGRkV1b3RaenowNTBnaGNQSTlGNkQyMnYz?=
 =?utf-8?B?dWMrWWRoKytvVFVla0VzTDdpcDZmU3kyemJ5V05yQkxFUlJKbjBFYVVuSm1S?=
 =?utf-8?B?RXFlNjVwU1NscjBockZwNDZJdDBOZVVGWGFQeFMxSEtpS3dPNGVra3NDS0xi?=
 =?utf-8?B?RDJkZC9Ra2NYa1RrWWVzL3hWT0s5NUI4ZXFwV09yRi9jaDVYL1hvS0xqQU0r?=
 =?utf-8?B?UERRSWFJdVY1SjdQVnRKWG5WdjdWQ2VYTlBjUUYxNXVwZ1kyalN5QWdtT2x4?=
 =?utf-8?B?ellsd2dSZWtncUtWNFJ3M1Yzc3ZCT3FSUDg0VDU0TmxRK1JnTjd1clBtcnlR?=
 =?utf-8?B?aUJKUXVmeVREN2lUTStNR1pxQ3FPOUpYTHBXY3hmajZxT3IzODV4bEw0NElU?=
 =?utf-8?B?OU5TTTJVd3JXeHVTRDd5eDIyM0tSMWZsQjZzdzJoK0pHY1B1TU1zOG1CNEYz?=
 =?utf-8?B?QmhwSlB5bit3ZXdtK0tyd3ZsMi91VytMRjhYNFJpQ3hNR2JOdThkOWNGL3Mv?=
 =?utf-8?B?SUM4K3NLdUovQktXcm5iL3UxU2VMTWJYNlVURUZYOExkYVVweHJoQndobkN0?=
 =?utf-8?B?YWdjY3c0Q2RIMGRGalFoQmtvemZBamNMK3VqSzYwRXJvTGVXU1hjZz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54071c4f-b831-4708-9114-08df5119b3b6
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:44:54.2064
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yk8yZb7oG/5V0V5zEj0ij0w6Iy2mjr1uw5U6lLhmFjC12cfkaVRP6GWWhokbph3I4O7iqFm+M/Rg7SfckSjcCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR03MB7684

Hi Tanmay,

On 2/12/2026 4:12 pm, Kathpalia, Tanmay wrote:
> 
> On 25-11-2026 13:18, NG, TZE YEE wrote:
>>
>>
>> On 23/11/2026 3:06 am, Kathpalia, Tanmay wrote:
>>>
>>> On 19-11-2026 15:15, tze.yee.ng@altera.com wrote:
>>>> From: Tze Yee Ng <tze.yee.ng@altera.com>
>>>>
>>>> DDR50 and DDR52 have no CMD19 tuning, so the SD6HC extended-read path
>>>> relies on static PHY settings. Two things are needed to make it work.
>>>>
>>>> First, PHONY_DQS_TIMING (phy_ctrl_reg[9:4]) was left at 0 in every 
>>>> mode.
>>>> In extended-read mode the RE# (rebar) pulse is held high for half an
>>>> SDCLK period, so its width in clk_phy (sdmclk) cycles is the SDCLK/ 
>>>> sdmclk
>>>> divider / 2, and the field must hold that width minus 1 (0 otherwise).
>>>> Leaving it at 0 in extended-read DDR duplicates one DDR edge and 
>>>> corrupts
>>>> reads. Derive the width from the clock divider so it tracks the
>>>> integration rather than a hard-coded value: e.g. 1 at divide-by-4,
>>>> confirmed on DDR50 hardware where 1 captures both beats and 0 corrupts
>>>> reads. The field only takes effect when the fabricated phony DQS is
>>>> selected, so the computed value is written in every extended-read mode
>>>> and clamped to the 6-bit field. This timing model follows the Cadence
>>>> SD6HC PHY documentation.
>>>>
>>>> Second, the remaining read-path knobs need board/SoC 
>>>> characterisation, so
>>>> read them from device tree at PHY probe and apply them in the
>>>> extended-read DDR modes (DDR50 and DDR52):
>>>>
>>>>    - cdns,ddr-read-dqs-delay: read-DQS delay as a count of DLL delay
>>>>      elements (each cdns,delay-element-ps wide), written to the 8- 
>>>> bit PHY
>>>>      field (0-255);
>>>>    - cdns,ddr-no-lpbk-dqs: fall back from the recommended loopback 
>>>> DQS to
>>>>      the fabricated phony DQS.
>>>>
>>>> Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
>>>> ---
>>>> Changes in v4:
>>>> - Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
>>>>    device tree)
>>>> - Derive the PHONY_DQS_TIMING rebar pulse width from the
>>>>    SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to 
>>>> the 6-bit
>>>>    field) instead of the hard-coded 2 clk_phy cycles, and apply it 
>>>> in every
>>>>    extended-read mode instead of only DDR50/DDR52.
>>>> - Dropped the cdns,ddr-phony-dqs-timing override.
>>>
>>> In v1 you mentioned that the modular SoM needs ddr-phony-dqs-timing
>>> at 0. With the override gone the driver writes 1 there at 50 MHz.
>>> Does DDR still work on the SoM with v4?
>>>
>>>
>>
>> Hi Tanmay,
>>
>> Yes, DDR50 still works on the modular SoM in v4. Dropping the
>> cdns,ddr-phony-dqs-timing override leaves phony_dqs_timing at the
>> derived 1 on the SoM (same as the other Agilex5 variants). At the
>> soldered-board read delay (96) that does hang the SoM on the first read,
>> but the SoM's phony read eye sits at a much lower read_dqs_delay, so it
>> only needs a smaller cdns,ddr-read-dqs-delay. Sweeping it on the SoM
>> (phony, phony_dqs_timing=1):
>>
>>     read_dqs_delay   result
>>     0                pass
>>     12               pass
>>     24               pass
>>     36               pass, 2 data-CRC (marginal)
>>     48               data-CRC errors
>>     96               hang (first read)
>>
>> So now the modular DTS uses cdns,ddr-read-dqs-delay = <24>. In v1 I 
>> centred the SoM by shifting the phony strobe (phony_dqs_timing=0) at 
>> delay 96 (follows other Agilex5 variants); v4 reaches a valid capture 
>> point on the SoM with the read_dqs_delay knob alone, so the extra 
>> phony_dqs_timing override was no longer needed.
>>
>>
> 
> Thanks for confirming DDR50 works on the modular SoM with v4.
> 
>  >     bool cp_use_phony_dqs;        /* bit [20] */
>  >     bool cp_use_phony_dqs_cmd;    /* bit [19] */
>  > +    bool cp_use_lpbk_dqs;        /* bit [21] */
> 
> One nit: Please put bit 21 above bit 20 so the new field
> follows the sequence.
> 
> Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

Thanks for the review. I will fix the bit sequence in v5.

Thanks,
Tze Yee

