Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506870;
	b=Ul8AMmtwSZEco7Td1/ooDtYofzNJ5rXgZdXScxuA//KrN5oihbLeHnNu3TE+Gla2jc/c
	 0IhRih0qekD5g72BUHfQX4iWFD4JsgjfPtijJykb5qQXsTD7cxzQPsVodD1CX8O6v6osh
	 PluwFS2L0Pz1IdNEonOv2p9LiIbI+CzpXM9YqlNhOLZ4DHaqEMhIuwEoAs01jgxpQkGtI
	 HN1WSxPlhND1EosOtEPaeb/UMWdmxwLL2ZXIlaBBVaJZWNA4KT89BL/jipPnrmGWqdfAY
	 Jw3Jh1Z71gGnOBNZhJ9nNunpgWw0JZEtQ79JvZArRVZUiYYyY+2EGVUNS/ZkaIdGRlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506870;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=GdSNge0XYE62G2ou4uBWmVkqXwGxkT3BchoORlNUYGA=;
	b=ho9ggeMrIZbb3WAhd6vGVcAsF5DmcDV2NnrVEDeIMRaWe6Gip13regzBWGLgeO3aXGJq
	 V8ARhFAjGEPkQ0pyzqjOOdMovgHpNnPG990ftDB0Hd1+NNy2/WP7EtoJYPGOfkbWbJx19
	 MRkXdmyzInjbWj3KXe30Z+1P3ze3PAi/skjLhWuyiwJNJwUO8XxLSqQwvyJ8690O2PnxV
	 WNUqCP1ynN+/yVS5lCyJz/H0JVDJRgjUd47haonw8fok9DTgN1Ln2vPFVS6dEtZebzswl
	 6o1eECcKFjRkSg19nN7r/tiWvD6pmz7FXxKKoW1lw/6xq6S0aMqDPK1vsPcQcT8Mm9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=d3Lkx+qQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.124
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022124.outbound.protection.outlook.com [40.107.75.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E65606A329;
	Thu, 17 Dec 2026 11:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E65606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=d3Lkx+qQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WT6FHa0Ly4w2FyTVNoTOzIpT596Uovs02QcSLD0HR58QDOyiRAvwF8uqS6qEq6rOiygzKFvisJ7g3VNaB4Opjmo0a0B4jKHgDCpGD3zcTz+SETHzO+6kh4tZ71JNl2c265psO5pYYw3z5yE6IiMlGvpGXoDaefvFTPyWV0ISAbFtxT0OmDYJU6Vmy95tX3ENn9g5nkxsfnpG85T5F1nyNjzHraNiy5pIyu/jPPunf77FD07UMg4Vwu0KosliAfOVMm/tavzSVp8RKmFlIY+Jmz5YPQsb6WPrfrrpfMGUUgup8xF0wAogygdwNqZf9ZsaKLsebiDkzIL6aF9B3cljew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GdSNge0XYE62G2ou4uBWmVkqXwGxkT3BchoORlNUYGA=;
 b=hE2fXSP8FPCj8kHuub5jKiOfUlG+kQKkkICOPV2XuSYxKj+x/GFNkZLd4ztOXL8Qm9gZfuVorPOZWjuMd46EbbTiU9UepHxFDJyhP8Yi8jGfwe9hLFmt/cdCLgjdjVPt1Ld5y9ET1x3Dq6uGp/3x1fOsUPYKyy5JIOEp2au/7QxpcYCte4lVzztM7Zis7nrIQ8RH6wDh5VAgpKOGuWmtc3jteuC087eWqxqVvr5iz6oIpM4cC8u4s5yjB0TD7rSb3QxxbMa4snoxXmTC2xs0Qp8+iT4SlbITmoy7QzD1qXbZmbk/fRR1s5kOxRE7UDhtexJzk0/Z95OErQnSlrOlGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GdSNge0XYE62G2ou4uBWmVkqXwGxkT3BchoORlNUYGA=;
 b=d3Lkx+qQyCnED/0ao0kutzO7g6JFLCN0Xq28j3LlDJSkcjEch/KtTr93mcfbw5J7cTMdNw7K5coKHDFlFmaOiK5eXbdtKuAOblIk3x2Jn9KZOD4KkaPy96FTsK8IsM4BnWZut2zooIseAdvBVU3SqmKYWu+SkJ7wNVrV7Sqd731IkExThC/XqJJcGVhXCQQ3/WhK3IEUPfKgcVIJzMuqA86M8Gy4mY9caJFFV/GqPlpQc1eINMSD+K74xDgAiVySRuTDia9gRtM0L4eX0At+tblYKSint8Y8Zgp50jb5xiu9Dz2r+a65YR+zDDxmwHDAyiKxHD0lnFFLanxifuQ8sg==
Received: from SI2PR03MB5943.apcprd03.prod.outlook.com (2603:1096:4:147::8) by
 PS1PPFE0A534B0F.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec 2026
 11:27:46 +0000
Received: from SI2PR03MB5943.apcprd03.prod.outlook.com
 ([fe80::269b:66ab:b2e8:13af]) by SI2PR03MB5943.apcprd03.prod.outlook.com
 ([fe80::269b:66ab:b2e8:13af%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:27:46 +0000
Message-ID: <c13d14a7-5d6c-4f86-b4a5-376998742eb5@amlogic.com>
Date: Thu, 17 Dec 2026 19:27:42 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: meson-gx: Add reset for Response Mode Error Mask
 (RMEM)
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
 <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
From: "Rong.Chen@amlogic.com" <Rong.Chen@amlogic.com>
In-Reply-To: <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0042.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:116::7) To SI2PR03MB5943.apcprd03.prod.outlook.com
 (2603:1096:4:147::8)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SI2PR03MB5943:EE_|PS1PPFE0A534B0F:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f04c559-5495-4995-9fca-de6e1854be93
request-id: 91e74fd8-63d7-4bd1-ec58-08df5c30c5f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|376014|22082099003|18002099003|10067099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|6133799003|4143699003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	oftXv747wfEgvKeB2fd63eZxLi3OoGw/YYJKxxWhtCiH76NcxNLJV5gYrx+IkiVI7PL8BOZ040dNHNc+4rWNGwVkkT0xNke/ZTrT5sZuO5X3rZISYCHSZZKVfNdC0qc+8lKADVVHLggadPCTT0hgtRfJ+IWAyobryUHeOc7zV/hFxxRSgkVhxFddpqcqXbSfM/NEOwwEIGcws76z3R9+9Rz7AEDdJd4/1OwvN1xq7UpCSOrnNgqtshwCuuQbY8RXfQIF6TKqhMRKPaoH3IxvZK7AUY3rYyPZB5a9uPRDCgXApJEHcKBCnvcQ/uYwUryK8lrbuNGRAAFE7UEYWAJoGY56pTRMt8m9yBQzbzsqBBt2kd0LT0UIvLd2kuTbkvPuOOF91lHBZvtjiAX6YOihofH6OISxeRYnz61gUI8etDDDC/tnCjblUVynp4R11oR0uv4mz8oTVuRiCqbEc9xJy04ib62sNsvKKkt7p1MIuKHgrrOIUp5h0zd7nUyNOrB7kGuCHdrNN2xtnEU0yKOvDe7GQ+vrpVmugwjAr+INh5VtpqgGSd8Q0oDKo7pN6CJExlBuSAFPyGbnav1SNuvw/63nX76G7PFwjHsPktyWQ6MSk4qkyMDdho9ok4uqMmayZ7y09KluYKtJhtzIe6xxcaNMO5EombuKkO1kWNJNdHU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(6133799003)(4143699003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1pGZm5pb08xNVNoWUd6QlN2K1NaVkh2Y3Q3REcxalY1UEZXVGwwQktZYkVj?=
 =?utf-8?B?M0pjdm15dndVZ2JpS21MaCtlcUVFWWcrZ1ozZno3eENRS2RMUjJkOXZGZXBt?=
 =?utf-8?B?bmZxdFBXd3duSWZLeGNpWGI4ZE9GUWl6cTUrVnRQckYxVko3bnBaM0xvTDZX?=
 =?utf-8?B?KzRlczVTMjlKK05ENHlQeUNEdmZLUkRVRnJ2SGg3M0w5UmZRRzk2UVhMeEFn?=
 =?utf-8?B?Z1JFS3Ztcm9jNkFDamJIVEVaNjVPMlNUYlVWTksxTnZVNEVDaTlEV00wL05j?=
 =?utf-8?B?dUQrYmRXSVJSd1QxcTNDK0ZLZmFVaCtMVW9zT1ZleHNSbklad21jS3NYMzZO?=
 =?utf-8?B?b0NKOWU0NUVrZjc1RVVGUnRuQlQzUFZuMkhOczBHVDNWdjYyOVBwZk5Uby9l?=
 =?utf-8?B?Y1VxeVM1R0dTM2RDQlc3VXdqSmhmN01LbFFib0xIaTV4UW1sUW1FYy9xTWR2?=
 =?utf-8?B?ZGRHRnJ0ZVo3MVR5MEppVnk4dS9uendSRThJeUZzRDh1ZXd4SEw1Z0gyS29Y?=
 =?utf-8?B?bG9Yc0gzMFNVd1ZsSVppNFBteVFWQkpoc21ZRDRCekRrT1VUNlhXSnRHV3Rr?=
 =?utf-8?B?YWlDcWV6bUVVZ2drU0RTSmlkZWhOSDJiR1dkMFhEMWlOeThuTWdlT2t6bGg5?=
 =?utf-8?B?TUtESzN0OFliL1VNN2N0b1JsNk12Yll4MEw1MXVJdU5qQzFFS01zTkhBYzAw?=
 =?utf-8?B?WnB4Q2FINDFmVTdQbjNDNXJQUkhPYUFkUDl2SUcrZWs2REhxeWhjY0FITlZz?=
 =?utf-8?B?T1phSUg0V1gwSFBUVmJRaklZc0lzTGJTdExLbGM1aGdPVUtkcmV5Z1FlY2tM?=
 =?utf-8?B?VCs5Wks0Y3NxcHlJZGVxQmF4ODhteVF2M3VTS0JJTGh3VXpmZnVqam5ycnUv?=
 =?utf-8?B?RVRiRG5qMFQvcXd3YVhlSlpPL1pKdFJxTS9ReC8zcWs4K3JMUlRsNnVqdXlU?=
 =?utf-8?B?LzVEdit6emp6NDhCQ0NRUEtTWlNCN3NBZkkxMFBaemlsZG9wK0dvUVJucTFR?=
 =?utf-8?B?S2dCQWFOYmx1SDVhaGhpTHoyOUR6U1V5RnBkaUw2SDBXazNlY2xwTXNYWlJr?=
 =?utf-8?B?NzlydmVKTUM5S3ZPeGYyZzZ2VEcyTjJhRkU2dHlGRWgyRDFYUkN0ZTAvOVFu?=
 =?utf-8?B?VDI4enlVbDlhbHNtd3JBWVNCWlRoUENROVplTDl1QXFhWVlzZ200MWZDRVN4?=
 =?utf-8?B?SHhYNVVzYnRYZHluWi93UkZGenUxQVhKaEhnS2ZELzVQei80TFE0YXI2UFpk?=
 =?utf-8?B?ZDJoZWNZWDM4aWdxVXR6YU93VStidUF1cUtHeWdNWEcva0w4MlMyRk5JZWEx?=
 =?utf-8?B?NlJCSFl3bGtPdHN0RnNKbU9sSTZ1ZnNOb3JlenBuNXJiQUkxVm1Ib2laM1pJ?=
 =?utf-8?B?MVR3ZjgwUlpNeVdLcFNtNU44OTBmbHRoempaRlpHM2dBVGkyaTEwUHZHNmRz?=
 =?utf-8?B?ZzhMejFYMDN5M05ETElwd0FLZmpFcy9GbTRjTDI0bml1ZWU3VENoekFvUk80?=
 =?utf-8?B?cVdIdTkzaVBGQ3pDV284WmttZExyeVJheENWaEFLWHBKK2lsMlNkRUFpb1VW?=
 =?utf-8?B?VzU1UVkrbUEzcko2TWdsYklYVGZZT0I1akF3N3FxaVVZazZPZFQyN0xNS1ha?=
 =?utf-8?B?RHU1Q2pTMFZwblFiRzZoc0VmSXhySFZYOGhsSGVTRW1tKzNaMDhUNTVsUnBv?=
 =?utf-8?B?TEppQmlRVmswajFCMVdHclh5U0Nrd0RNWnNPSmtJSk5Da0wwZUFhNi9vYWUz?=
 =?utf-8?B?K0plYXo0Q05xQW9abXZaZFFiRjhBczB6WlgyL0ZUeG9xZThLWHJVMDFNT1NG?=
 =?utf-8?B?ckl2UzluZ1h6a3JEaHhZTmVOUXMyODJCN3pQSU1BWThFSWV3Nk5DR250QUFG?=
 =?utf-8?B?UEpuRS90QzBJalBoODFEU1ZtOWp3cHpBTS9ubUJVcHVSRTcxNVlRQXNBTlBq?=
 =?utf-8?B?UXlqckQ5VkF2WVZwOUtrWXRzZDVCNXI4Nnh5SXprclhGZ0VUcU5zMkwrUlBY?=
 =?utf-8?B?QjA3VVNFcGY2SnM4dm53SGwzdDZ5Z09Md3lJcEZYOFV0TU5peU1JUENnM2g3?=
 =?utf-8?B?SDJEQ2NMR0xXazJDUVhOTGtIV2o4L0JPaUgxZDRRVmhkK20zS3o4WmFSN2hQ?=
 =?utf-8?B?czU5c3ZrYmlFMXNNVEx2RGVCSWR3dk0wa09tMDJzMStkNHJ4eFo5eldCZmpK?=
 =?utf-8?B?WlRKTmhuTUQ3aldyN0ZXVmpmTURFeDVWdVlncXdXbHp5ZFhYSkIwVUVvdy9R?=
 =?utf-8?B?WlVDTC9LRjlXdmF6SmdsK1V5azl1YzY3NFFGeWlpNWhEU2gyV1pGVHJMSjJt?=
 =?utf-8?B?a1ovVytVYnlQTm1VWXYzMkNNSWZJNEJ6VXZjYVA0WHl0UFRVeUhyQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91e74fd8-63d7-4bd1-ec58-08df5c30c5f7
X-MS-Exchange-CrossTenant-AuthSource: SI2PR03MB5943.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:27:46.2632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i1Aul1jBaCHMi3eAz9R1HyTz4r30bUlMcGUFN2IoFc6a5wVwWyya8B1GemmfIGrq9Vt7o9/9SVOR8/t6mPaEyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPFE0A534B0F

Hi Uffe,

Thanks for the review.

On 11/30/2026 11:53 PM, Ulf Hansson wrote:
> On Fri, Nov 20, 2026 at 6:53 AM Rong Chen via B4 Relay
> <devnull+rong.chen.amlogic.com@kernel.org> wrote:
>> From: Rong Chen <rong.chen@amlogic.com>
>>
>> For T7 and older SoC families, the RMEM has no effect. Starting from
>> the SoC family A4, RMEM acts as an interrupt mask for the device status
>> field received in R1/R1b responses.
>>
>> By setting RMEM to zero, the device status is ignored, thereby
>> preventing controller hangs caused by spurious IRQs under specific
>> device states.
> Is this a fix or just something that seems like the right thing to do?
>
> If a fix, should it be tagged for stable kernels?
>
This is a real fix, not just a defensive change. We have reproduced
the issue on A4 based platforms: under certain device states the
unmasked device status bits in R1/R1b responses trigger spurious
IRQs, which can hang the controller and prevent data from being
driven out on the data lines.

The RMEM bit is meaningless on T7 and older SoC families, but starting
with A4 it is defined as an interrupt mask for the device status
field in R1/R1b responses. The bug therefore only exists on A4 and
newer SoCs, and there is no historical kernel commit that introduced
it, so a Fixes: tag does not apply here.

I will resend a v2 with:
   - a clearer description of the reproduced failure and the root cause
   - a Cc: stable tag
> Kind regards
> Uffe
>
>> Signed-off-by: Rong Chen <rong.chen@amlogic.com>
>> ---
>>   drivers/mmc/host/meson-gx-mmc.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
>> index 49df33bbd8e5..9d9b00b199b6 100644
>> --- a/drivers/mmc/host/meson-gx-mmc.c
>> +++ b/drivers/mmc/host/meson-gx-mmc.c
>> @@ -113,6 +113,7 @@
>>   #define SD_EMMC_CMD_RSP1 0x60
>>   #define SD_EMMC_CMD_RSP2 0x64
>>   #define SD_EMMC_CMD_RSP3 0x68
>> +#define SD_EMMC_CMD_RMEM 0x150
>>
>>   #define SD_EMMC_RXD 0x94
>>   #define SD_EMMC_TXD 0x94
>> @@ -1086,6 +1087,9 @@ static void meson_mmc_cfg_init(struct meson_host *host)
>>          cfg |= CFG_ERR_ABORT;
>>
>>          writel(cfg, host->regs + SD_EMMC_CFG);
>> +
>> +       /* ignore status in response */
>> +       writel(0x0, host->regs + SD_EMMC_CMD_RMEM);
>>   }
>>
>>   static int meson_mmc_card_busy(struct mmc_host *mmc)
>>
>> ---
>> base-commit: d2616724e01132376c78872b8324f38659af9f28
>> change-id: 20261120-a4_mmc-dd4b9b36cb00
>>
>> Best regards,
>> --
>> Rong Chen <rong.chen@amlogic.com>
>>
Kind regards,
Rong Chen
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic
