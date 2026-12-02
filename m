Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199779;
	b=c4i+4dIDEwHar7T5nU+WhyK0STMO9OwuJiWpT7RR7HyFZPqPekNrxEsWF5d6PGrk5t4Y
	 po+yqnpaK4EoUoZ6PyVyYpeY9JRF+h9kC4VTW23GAUZJIoZtdddM3jy+RzeqcnIMzpvnm
	 Xe88HMD89eFUpwOTc16XKsF0hAx/IToWANfnbvuO/gpy21cf+P1N9s5dPcsUGqh1t9d7t
	 VG0aoNCJYNaC2K2qjYyUZoe3X16SNO0hhR63GvIpIo6XYf5jDG1Bi1VmID926WQUkG0vL
	 h5Pd1Ux+YgzDC9yk/374JUcL+XyKLEzR4Ka8TSWs/BIOmw7vREiP0srORZ04F9Cxl4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199779;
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
	bh=PrUrork6ELzhfnGGvszHjNNWW7FrwTWY9TMZPdkFrpk=;
	b=UfVmRmMT88Q/FeCMd9bNfWUxBm2MVH4PApW3TClirCAlAxfPI3PcV6DvS0dQmX8g4Upk
	 gbM8/Kg7UKmRPp7Y8JkIKU+/CBcLawnrmq/IsBNozx4dAZI9CMzJFPBAwrEL6B3n3Y9sJ
	 tL11kT06DKLYWub5UXkOreGqRHuFGLZfhHQ8rP9EoeGkmDXbfsnZiHmrbIDYg822sjvon
	 hIOKGKjwW0oTa/9iygTiRflvTNviOf7ag70DxZTbfnUJl3RUzCAjP4ceIoCtx374El+8E
	 2bnhg4gJpYbcmL1R0cz56D2x6pLzJ9rmPufq1EsdChRf2Z7IiiD0sRA208Th1nbLq1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=iPNO64t4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.2
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012002.outbound.protection.outlook.com [40.93.195.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5672606A33C;
	Wed,  2 Dec 2026 08:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5672606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=iPNO64t4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kjTUvVfg8cOEuYgwZRQO98vxUkOZTHIlp10x3gLJEGfgyxF/O4ogex7G+zB2XNZdgoJ4RIDjaPIQ8KHgxEgb31lDhyt+Yd9UcrlQvUpIT9uY++opWddieb/u2NSqz20hsxC0zOG+r/M/lCY9NlO4DtRjdkRNGk3NpB6v9LjCwvmt/qNCb+TECAAwLxNiP39k4tjJIlkKVr9TDOBIVy3VoditE6GNKrpmDIgWZmkQWAbx2Y9GLHqWP1vefrOsmeFthKIaNHT4ea4412RiIWXtYOrOTQfKAllvBnznvumtonwaudhjY4ggOvzH4nuFmQB6CHTyr7Uig46SeURoEs8kcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PrUrork6ELzhfnGGvszHjNNWW7FrwTWY9TMZPdkFrpk=;
 b=B/4V5DCPaeQ2UXt5usokXpziYsxoAdKG70ibBubHOWMVObGdHiLJ1HDiVl7lm5RucTu5SuPsRFnV9+g0YNGrb357gpucwq0GC3dSrRMAClZYtZ9v5P98u/HHx56uPq75jwSu1S4PeXRzDo9lKihE6VtxQRYdFvAiLlyqoaSGuJfM3L7eRSdmPaJVl3jtaVuod4aiRN/VH6+CZwEcSuiHk+iUKP0Q6IpOHiZi2sz/wFpckFU+SkNfT9gtNsgryf4m61Hbq0e3e4ypennNdLNUavtPDWeu4Zzy8sB+a/VluGsMP1F34KOn+r41HRRVUpGx7Tz749s3zq+pQpaVIgCqMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PrUrork6ELzhfnGGvszHjNNWW7FrwTWY9TMZPdkFrpk=;
 b=iPNO64t4p965+LP4la26iN4OKqlbM+JHvVJ5rOn672+h1LaWmXebCUnev2uTPHSBzH4ytg005UsfWfRgkJDS0KcArWM5dXyP1Iju0ZaAvbHKj+2wEn/TtZqkrmOBV60jeJT4bSJurzxMVsjh0Wa3rjEVR66swof3vSJvhkeenduk2Yqvrqk7gCpiTmrj4cc9kjTPh8c56XWy0WvKSxbtI/BZLgv5gLRlhl06HqdT6C4Ib8F3aKuUVJrGIZVCqyYW3VvCshFes2G5tSavvYLIUN129WMaRHS+ajtl+XSkK+nr7nNyd7pDZut5IhG1+nJwF0jDU+OfMMD/J8Li/vF8CA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DM4PR03MB6208.namprd03.prod.outlook.com (2603:10b6:5:39c::19)
 by MW4PR03MB6649.namprd03.prod.outlook.com (2603:10b6:303:12c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:22:53 +0000
Received: from DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04]) by DM4PR03MB6208.namprd03.prod.outlook.com
 ([fe80::2216:93ef:67b:9e04%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:22:53 +0000
Message-ID: <4b3bfdc1-2eae-496d-9a1d-38b1f34fbb67@altera.com>
Date: Wed, 2 Dec 2026 13:52:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] dt-bindings: mmc: cdns,sd6hc: add SD6HC DDR50
 read-path tuning
To: "NG, TZE YEE" <tze.yee.ng@altera.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
References: <20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com>
 <20261119-sd_cadence_ddr50_v3-v4-2-95a94a0aaaf3@altera.com>
 <5de1ad0d-ef89-49e4-9195-195be48d57bf@altera.com>
 <8bf3eddc-305b-4538-a49a-60e2da2f9b8e@altera.com>
Content-Language: en-US
From: "Kathpalia, Tanmay" <tanmay.kathpalia@altera.com>
In-Reply-To: <8bf3eddc-305b-4538-a49a-60e2da2f9b8e@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0076.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26b::7) To DM4PR03MB6208.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR03MB6208:EE_|MW4PR03MB6649:EE_
X-MS-Office365-Filtering-Correlation-Id: 2739d73b-2d07-4209-a615-08df504d7648
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|4143699003|55112099003|921020|22082099003|10067099003|56012099006|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	7ct158b8FJcxWo1WIoGuKLpeBZ7CoZq9QqoNVGQ9M9BLfRjI/P9jAuIyUkU5X3JzHKNVg6DcM6anq5OUaaMSBlsFugG7DFYSolqdp9+I0JeD2wOHzqN8n5owp62SJspEj7AjpZwFVKMjIH7Iq8GQlexiCTBTJ2S9FR5boWu0r4mC+QsxL2V8ofY4z1XojEV0Ua97x266pslTJrA6dJRwdM9AT8o2jk7h8oJPEvnJKnzLVx6sSlJgBwfF+yFFNtnHqkGqUL517SRO4H++9QUp+hgplE78wWCWTEpLh7oVXiP4ApNPVqinlK9XOuAcblvON26uIUTG+/yrGoOhGKhwiBOdrqEU7Y2OOzBgjEYNWU/xmyMbZMx18zCVFF1UI1jNiPDI0uNCq6pe2UZjOHS9igYin8LTScxe8GL9eEaPVI6eajzQG1jsGp+FuE3WW19OZGlNcoNSDdTi6LARdl6qjIvstYGIqMkCFiN38ASRZ94hexLo6EK3YlWIxIUGRyAHyovSpkEc6MteSWpS/aWnn+2j23wAKvzQ2Yg3cH22WK/fu/UW7yCNTuwpBDoXPpZjHiHhSFijRCA/0E0GgT8+ySN1XWAJRhAGtc9GA31JoogxAUhRN+qx5ad0yxuZke4cYM0WWCCHRzE0r38J1xWkAuUqjh5cFq/ZArWMhkTitcWXgYPq5x8QuHL2Y4KS2FNBORJjBp0tz6ZXt0bZyC8Ppg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR03MB6208.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(4143699003)(55112099003)(921020)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b2pnVERQTEd0aTV0ZXpFcG5YbEE1UTZGcDRMa3c3djBTMEdZRmx1S0QxQ1N2?=
 =?utf-8?B?QXcxNEJWcllSNjVrWEhDOGYrZ21MSVNoa3BiTTZPd3JUeldOV2E0NnhIYk9K?=
 =?utf-8?B?cGhFdU01ZEh0aFJCOElnTlZneGdOV2N2a01FaEhLSFl5TG5zSHlVNVFCWk1M?=
 =?utf-8?B?YTlMczlyNVB3UUd1M1NZQjBQNW9mclRzRVk0U25LKys2eVRXUGVKSEcrbU1C?=
 =?utf-8?B?cTRuSGhzMGJQL2hmckpaRERDRWdON0V0S2wyaEJNVm9QM3lMOXNiUzUrcGh3?=
 =?utf-8?B?ODZrTVZtQjhObEhmS3pQN3BwRklsUEZCRXg5aGpkQjI3SjVsekNoOU95aVFl?=
 =?utf-8?B?dTIyREM4aWRiQUZzS3JJS0ZnUmFKenhFOVU2SWVkallGeTB0T29MWDFQdE9a?=
 =?utf-8?B?Um1iY3ExbzFSWHNLM0tIT1graUk4Qk1KVGJMZ2VDVG5STmV2K1pWMG1adFZU?=
 =?utf-8?B?RHpvVFpUTUtWa3cvcVBCeHUrRTJONFZiK091YXZSSEE2L2xtdzZRa2RmSHJQ?=
 =?utf-8?B?MEFMbHpUU0M3cXIwRWowYmxWWW9EeDdSWHlmaWFneWh5Ni8xTDFKOUtKWUZr?=
 =?utf-8?B?N1NIalMrbGhic2gvMVhvY1o1UDkycmh1ODJtWkZtelo3OGlsSXRQU0RlWk1Z?=
 =?utf-8?B?Qys0Nm1Yd2ZORS9aczF3NUh0K3paajFKQk5sa3NLaDNuaEs3WURFZVB6KzFJ?=
 =?utf-8?B?SXV1ektSdnh3U1krdjJiemk5S1FTYVZqZVdnei9zTXhnOUs2U0pQQTk5bk1l?=
 =?utf-8?B?T2VMSVJUNnpSbFNhL0VmTU03Ym4yRVo5NjRkOFhSdEhiNlo2dC9rejJmSFBK?=
 =?utf-8?B?WjRtN3g0Y2Q2OUZ4eDErcUtjYzZocmp6ek1YYXJZRVFlL1hoUmlCSGxNY0Fi?=
 =?utf-8?B?VlJDeE9kbkhRNGw3V2J0N3o1K1E0dnBTSHN6YVEwalU3VVU0WVpTekkrdDlW?=
 =?utf-8?B?Y3JoS2ROS1NFa0dVNFhPeGZod1lpM2NxeXZ6bk82MzNlYXZDVTlKcy9DYm1x?=
 =?utf-8?B?aXh6Wm9xT014T2t6dlNmRTRFM0trVVd5SisyZ3g4R2RzVU1mL1lGVjdnTmh0?=
 =?utf-8?B?akd4ZWV1emhhNlFHVWllSFZ0TkhpNEEySWdrNW0wQS8ybVVUekZrNk4wZVEy?=
 =?utf-8?B?OHFiQkZjaW4wQnlTbXNhSElqL1hlL3BQbDlOQ2xzWHlOQS8xWi9aM294dmpQ?=
 =?utf-8?B?MHpVencyTXMxZGRDbmVEOWdEdFdmb21LR2ZSK0ZlZEpiSjZ3Q2J2VktiTkhR?=
 =?utf-8?B?MDVneVovU3R6M000Q3FYMmZmQmdlbk0xTWZHeHgvT0FZeTlENWJDeTRjNUJk?=
 =?utf-8?B?bE1SV0NUbmdZYkRJQUVPZTlab2E3OEw5Y0VvVXM4L0F6a05nYnVvUmJSYW1r?=
 =?utf-8?B?ZUw4MUZhV2hRWndkeS91aVRwbktTQXI2S3dabE1BZHQ2djIybHc4MVBocUpN?=
 =?utf-8?B?UTRnbzh4RVFoYzZSWHBEU3NpRUg1WFI5RDFjUERlT1N2d0l1NkJyaTJaOUxG?=
 =?utf-8?B?bUNtWWdGMFd1TWNkUjN6R2hyRzY5dWhTTFpmem16cjJYS0xWR1FXbkJIYlMz?=
 =?utf-8?B?eHoxQ2pxdjVJQjB4dE9ySGpuU3RpWWRydlVrR1VQQWxKRE5CME5Ra2ZhNVRj?=
 =?utf-8?B?czJaYzZOK1Fmb3E2SlU2c2RzYU16VU1JZzZQNjNML2NUMTlmalY0eGpGcnI4?=
 =?utf-8?B?ejl3YW9yc0RlSnRDdnRIdU8rZktMNzdZZEh0YWpiNTRyOE1pekx5Y0RVcGls?=
 =?utf-8?B?UnExY0ZZQXhiOWdHOE5rV0RqZU9LcE1tb0QzVHJpWHFlS1NNOE9lNi9aWW5R?=
 =?utf-8?B?TlU5UFh4YmFBa0cyVEsxTVpCQWNtZTRsN01MRnR3MGw5aDA1dmtBRE5sd3p1?=
 =?utf-8?B?c1hBSWFBVE1BNXlxUmFvcWo5SC9aSzRDRTV4NnVPS2xsYUJ2RG1vMGF1WnFk?=
 =?utf-8?B?SHI2TXVOazZwODBGeWdxWnhpc05pOGZXVzgrdW0wRWY2V3ZrRDh0OUEyZjIy?=
 =?utf-8?B?WVBzVWRoQ205SG1aY09WUUhoUmNlTFVsQTVaT2V5RFNzOXpuUFl1bCtyN0I1?=
 =?utf-8?B?U0pyeHVPOCt1NGpjOGFnSEZscWVralVMeGdabE1RSlNCWnc2MERZZjJWekxp?=
 =?utf-8?B?aXl1QWs2aldlU0VMdUp6eU5VQm5ueVVLZDJwMHVFM3Z0QjZuVnlNbkRuMVQ2?=
 =?utf-8?B?V0MzR2hPVmsrVzY4d2JxR3d1SXpxbVhmSjl3MTdtZzRZb0JrbUhWRTBJVlJ2?=
 =?utf-8?B?cE9LMm5JaThaTlc3OEF1V3FNUTYycUowbW9zek15S25GcHRnMEUxRHJkYkQ2?=
 =?utf-8?B?MitmWkozcEtrOVhQUEtzZ3BncjNlZExhYjBBZktCZ0t5TFZhaEhqcWRKMUsz?=
 =?utf-8?Q?bmcyRBTkAlOE1Llk=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2739d73b-2d07-4209-a615-08df504d7648
X-MS-Exchange-CrossTenant-AuthSource: DM4PR03MB6208.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:22:53.8837
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1CEwOBs9x86LFTxaefoMJfRyDOb3ya3mMtA2bmlSsHVgsK6AdlW5971426fho/HJh0rEgSzsgA1DxL9rMCH0xwbmzDhcPyf3K24lzZkZqvQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR03MB6649


On 25-11-2026 12:56, NG, TZE YEE wrote:
>
>
> On 23/11/2026 3:05 am, Kathpalia, Tanmay wrote:
>>
>> On 19-11-2026 15:15, tze.yee.ng@altera.com wrote:
>>> From: Tze Yee Ng <tze.yee.ng@altera.com>
>>>
>>> DDR50 has no CMD19 tuning, so the SD6HC read path must be centred by
>>> static, board/SoC-characterised PHY settings. Add two optional SD6HC
>>> properties for the extended-read DDR modes (SD DDR50 and eMMC DDR52):
>>>
>>
>> I went through the Cadence SD/eMMC DLL PHY IP user guide (IP6185,
>> rev 1.03) to understand how the delay applies to each of the read
>> strobes, so that is why this comes up on v4.
>>
>> The guide marks phony DQS "not used for SD/eMMC" (Fig 2.1), lists
>> use_lpbk_dqs and use_ext_lpbk_dqs as "Mandatory setting for SD/eMMC",
>> and says external loopback needs no 1/4 cycle delay on the slave DLL.
>>
>> Either strobe can capture a DDR read if its edge lands inside the
>> card's valid data window, but the delay has to be chosen for that
>> strobe. The delay is what moves the edge into the window, and the two
>> strobes should not take the same value.
>>
>> External loopback goes out through the pads and the board and comes
>> back, so most of the round-trip delay is already in the strobe. It
>> should need little or no extra delay.
>>
>> Phony DQS is generated inside the PHY, so none of that round trip is
>> in it. It likely needs a larger delay to meet data that did travel
>> through the pads, the board and the card.
>>
>> Questions:
>> 1. Do DDR50 and DDR52 work with the defaults (loopback DQS, read
>>     delay 0)? If not, what fails?
>> 2. Did you sweep the read DQS delay with loopback selected?
>
> Hi Tanmay,
>
> Your model of the two strobes is right and matches what we measured: the
> delay has to be chosen per strobe, and the two strobes don't share a
> value. Loopback carries most of the round-trip, so its eye sits high in
> the delay range; the fabricated phony strobe carries none of it and
> centres much lower. So I'm not disputing the guide, which loopback 
> stays the driver default, and cdns,ddr-no-lpbk-dqs is only a per-board 
> opt-out for boards where loopback isn't usable. To your two questions:
>
> 1) Defaults (loopback, read delay 0): no, DDR50/DDR52 don't work on the
>    Agilex5 SoCDK. Uncentred, the strobe times out on reads, and the
>    write CRC-status token (sampled on the same read strobe) mis-samples
>    too. Centring via cdns,ddr-read-dqs-delay is mandatory regardless of
>    source.
>
> 2) Yes, I swept read_dqs_delay with loopback selected before choosing
>    phony:
>
>    - Soldered-down (013b/b0): loopback passes only in a narrow window at
>      the top of the delay line (~[208,255], ceiling-clipped) and hangs
>      below it. Phony passes across a wide mid-range window (~[64,128])
>      and fails gracefully. Loopback works but has no margin, so phony
>      was chosen for robustness.
>
>    - Modular SoM (longer SD flight time): with loopback, reads time out
>      across the whole sweep - the strobe never gates, so more delay
>      can't fix it. Only phony, with its assertion timing re-centred for
>      the SoM flight time, passes cleanly and survives a cold power
>      cycle.
>
> So loopback isn't broken in general and I'm keeping it as the default;
> the DT properties exist because these boards' IO either gives loopback
> no margin (soldered) or can't gate it at all (modular), so they select
> the phony read path and centre it with read_dqs_delay.
>

Thanks for the sweeps.

Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>

