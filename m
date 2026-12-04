Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349471;
	b=qT2Rci39IlooGAFqn4kmv5OY0KeYPi9ZiZNZ8BjPEtWIyeE4R/CPjGZHubW5x1gfbbRU
	 HN75Jzh07rfG9XPsevUhwT1mx0MxP5sTNRpil7l9O1gIUxyzDbnAd7xeAmptaJy/6MZrP
	 KmgCteEcUcIRnXxPNSkzMhdbmwwICkEaoU9I/LEUzkFxJponayOnW2nHM1IDaYds8TX3T
	 uKbyoqbXuqKy6t6OOV4ztp/ZsEcpUs1FSfNius0vGXcXaOrnGu2PS3gN+OK2d+yMl5sk2
	 3uz7S/849J/Ct8/JWzz8mKttu/q9tEOwODLPJw/wNTBOWvLnIfDyEqSdyf76WgHTmfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349471;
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
	bh=oYSh6uaq9nisfHMRumIvO2HyZcc85EHJfiHgiPKbTq0=;
	b=IVDzAyPqaJvpyj0bnIOV5ZhvkjcvGmCnaMMPPDME1elHrsv1vvnntGozp5jsH39cYmef
	 S8n01snJmdJkm8s3viVkeUw8pbNPeSV0wdpnKFVDlu9Qvy+akSon1H/PG+C6qf/AkmOXE
	 j8VLLtrvSr5FTlY8YAlmDzj9cHEsnKmVAJhIScxXTgTqGXHxz5yU2Wm/va+FkG9oifmb5
	 t8nBe+wnc7ImZSZ0rRSGuHrB/1XEBSA/S0ZEX/7S5VnMrSAcwspAcqOWe8ulxq13Lfvjk
	 cSJhQYli5p8dPcCi8xVGKqpWUUyef8jvHwybUDpufYZazxrqSelfP8Ge7I3og514GLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=P4rf76fi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.2
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011002.outbound.protection.outlook.com [40.93.194.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDB6606A334;
	Fri,  4 Dec 2026 01:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDB6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=P4rf76fi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qFoqYRKnqIPmi4D9zORVRQsO3lch47HasLraylBvc+5gucVAizRNq1y7/v8xUNC2/f2XHMagZx6oPtgorn8GlLrUri/9iQlbePGRwnJKAXu5Sys/ukYyv4Aj7ISyfzUnu7v7RPgBhS9AMLLpFFr+lD01iEVdc3qzqjDVmYmBgvHITBGAD2cA1K/g1uy4fk9MoTZiAigk9oi5It5ucGynXDLWCJ8QilY5Uje3PlGm/rT2Y0oWukrR4ug7XstF35a0dZ5HrCf8uXF9ktFVFcLcxVX+lfrH47+I61Ibiyc2ZfKqfWTYdyXZ9SV9gTXHukCvd5MbHK7T37kFScZChJRYhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oYSh6uaq9nisfHMRumIvO2HyZcc85EHJfiHgiPKbTq0=;
 b=e+7G4l0EcmY6CJ7aNNwtB8W2fv4/6Zd110Aa6BavIh9zDR8E8Ml/MXCEaiK0H5LcBQNhE01yiMcsI/M3J4CHKXibSugyLAaYyVn6iI/yppQGw+GTvUVxJ18OXLv2AUXLscHSsct7rjb4lHcTns+osCvSmxBYW6cXgRAZgEoJ9CUTdo7kv9EY8jds+XZkGsrwd3zCHeoBS56aF/gG18Q+rvCObWFtLcy6vqlTKcGr2qpVS1Yt2//LdFN23j8SrazimR5bHH7mXuXlFKYYgx2HnhCShOSjKD2iC/uuoKxJSJjkgtJjaTxHKSvAauvAFyqJPedvYbK1gegS4B0nDnQJjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oYSh6uaq9nisfHMRumIvO2HyZcc85EHJfiHgiPKbTq0=;
 b=P4rf76fiTS9K+vctNXzTXBblDdX4kFO1QN9Kz+WNNdVtNRAEnHLgUTd7weWu1F0XH3Lp98qmxHYO+e8kykkv+kuxxd5P7BBqBvzFZz8/R+/lh2X9GltBnBNEOyRVzunfW4KeV+GvCAYXnykrDT4BZh77OwrL1es4kk8bhifQAd0IdldXnGC2KgvoxMGbXlHgBVp5P/OZBMKqru4FuUF22UdeVOsii1m8eypxYpwzSqcvO8IkOHeu9/+a0GbpNLIOZpqYSqSg7/mdVjHQHQU6O9mZQnE0UQs0QycRxl8jnQirWXYxH5+qI6q+BVHME5hRFqayaYe1X2948oloSVAPMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by PH7PR03MB7048.namprd03.prod.outlook.com (2603:10b6:510:2b2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 01:57:47 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 01:57:47 +0000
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
Subject: [PATCH v5 3/3] mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read path
Date: Fri,  4 Dec 2026 09:57:33 +0800
Message-ID: <20261203-sd_cadence_ddr50_v3-v5-3-103e98bb8b29@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8d3ef2ea-08d0-4a05-210e-08df51a9fe75
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|261009223027099003|3023799007|22082099003|18002099003|55112099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	OpdAhiVEZ2g6vVLOPbb0U7uLC0HIOHRwFvDC7iGMLBcMmptPm9cP+iuCH9OcT/WnR+9Pv75CSp5GdB9fG2o24iMtUnoEe1go+VrL46d75cFid9sZCtD6NcXBLqrqthiYdix6msoMSxYMmcEMBvXBt5zrMQpo8SAe5wbylpOX09ceWcuoRO6hvkSO/XWhCxTYpMhlHMseGHtDCfeazU0k0ncdsHd0tHqjEHzo+u9JdR+sm/HN/l4gTbHuHv3d9KLyj6TFBu7b2wAMRiaQT1UJfBq/YdUtx5TwsY6yCQP4I9Iyohr8gApQPPnifnhu7MBK4DeV9+t+o4y+Z0ZW665AfCnjOGN/dReMiSSe606xabcmcH4/AK1hUe07+863OSktH4AVnySsmNUX43bUvSCQJzc0QbtbsBSoBA0ZhVlf67XoOe3WOSeDIIQajV0kAAJ9BlZlq7Nk1LwtoEW8qSvqBDsEeIIsFrZ37Ntbj+YE/fhDMH8z90CaUc0pra/qk6/vyzZQV6KRqL3RfOMpLkElhirB3/PmUrKTBpqFafUaYeNC4FyVqOvMOz0FnGklKcX3ORaIyIgBx6C9uABLrKpudoaUPqLpzthigwFOSVkYYaP5OFhNr1vlmDqKlWEFCrC43ZWddGWuwJ3iAiJQjUwQW7BP4jq63PNIn+8ZYOHTNVc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(55112099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SnNacUoxWUg3WnFlbGFjVWdnZjZLS1ZSV1NTaG94eFJiVjNxdnVTd1Y0N3Uy?=
 =?utf-8?B?RFFjQVIrZFNucldsMjIvUlExeGhncnQwUGRqOXoxRldFczQ5Ujg5Ly9UVEZa?=
 =?utf-8?B?RHhqUGs1UGVFVEFZNitUWWJIOUpaOFdhcm5IMU80WU1NZDNMckgzcVg5YXRB?=
 =?utf-8?B?MXd6SjNnS3M2cmF0U040eUhNbVNZci9JVWFoUXUzWXZEVXZNNk50QnAvOE9X?=
 =?utf-8?B?SC9KZEt3RUl3dnlMeHkyOHZnNjdaak9ZdW1OS3BhL0o5RGgzTlY4L2hhMXZD?=
 =?utf-8?B?VHlzVHBRdmhHM1BaZnhxK0F1U2thWUFweDZCSXZyZGRiWXJoRjBTTTdTSEpX?=
 =?utf-8?B?MWUzcGpSaE5IZm0xUzZkbzE2cVBUdkt4SDQ5TEVuUE1kOHRndjNKUk83MndQ?=
 =?utf-8?B?M0xJYmNSSzBLR2VNRzd5T2c2QXBIcjRWcjZ0YzE1bDB1ZkdteklZTDNVUUIy?=
 =?utf-8?B?WThSNzA3Vm13a0hJR2F0Wk40aUVrNTZ6QTdUWFZCbFFOZEdqZ0xtVmxRaWVO?=
 =?utf-8?B?cFZEZno1dnlxdEw4WTF3bmVTR0pHL2xPSTBYRnBzZFZHK2twTTd1SzlLQWEz?=
 =?utf-8?B?MmNtVnVFOGxCaXh6SmRVRVFEbXpRTWcrU0RDbU9oSHdxRU5ucUxIQ1VBNThG?=
 =?utf-8?B?RHdjZ0FQNDliNUV2S3B5UysydVBqWnBYbjhpUzREbnJpMGFiOTJmRUlZNjBC?=
 =?utf-8?B?dWZUcWFybGdLL0tBVDdTcnFaNHVPUExnTDM1MDJFVWIyYWhMQjFPNmkvbE9S?=
 =?utf-8?B?bHg4VjRPY054ZjVKcHQ0eWZLVDdOR2l5OFlwazVkdGtIQ2xMSGloZmNSZU9P?=
 =?utf-8?B?RGJwK25PcUtoNWNib3ROTkxWejlkSXVkeFJPTVJSS0ZaRGl3T0thTHZYcStN?=
 =?utf-8?B?aXQ0SjMvQWsyc0xsTHRhVVJheVBaeDhmelFuWlpvK0Y0bkdjOHZmMndQWGkw?=
 =?utf-8?B?SzlXazJNSlA1K1RMRGQ1SG9qdHpySm9ucDJ1MlJYenRZZjVsOGdUUVh0M2tK?=
 =?utf-8?B?MFJOVUNHQTFQWmhxVlp4WFlCdTFkZjZXRlhNbjVjanpORmI3MTNQZC9mRGRD?=
 =?utf-8?B?U1U2eVNSdlZjdUZOVTZZUWhZOFNJRDYzTGtFYVQ2TjRIS1BPNTRGY1M4Zkgz?=
 =?utf-8?B?d3FuSEF2MnFKTmE5aE9YOHNaN3EwbUpyMGVIaXV6YkJEVktYQmM4aHJCd2NY?=
 =?utf-8?B?YmVDVFFCMjZ1aXErVVd3ZHg2aHduN1EvejV0WklaVm5iSDlVeDFLK1ZzVFNj?=
 =?utf-8?B?cFBjcURMNzBzeW5SSE9qSFdwM0cwWW91U3ZQT1MrSFQyQWZNYnF2RlVuUGM0?=
 =?utf-8?B?ZUdQdW5UQTYvRE8xbnFvZWIyYXVrR012SnVhdzdWbTB4NzBkSWUvaksva2px?=
 =?utf-8?B?RGZBM3psMmJleGs3c1IzcFhHcjkvU2VOZUlHL2hYR0NNdUdkOHdoWThnNGE2?=
 =?utf-8?B?QXF3OVZUVm9YRzRUaEViUzFWL253aWFlSzJ0V3AybjVrcHZqOFk3dzhGd3pV?=
 =?utf-8?B?T1hsYWN3dUhGSTVib2t2V0psK3NBNUpBdFZuM3RFNmRhZDBjQkhpM2NDM1Z5?=
 =?utf-8?B?MWZHNlFMS3N6WlZZbGI4Wk1Za3BjVnN2S0ZJZGRCcGtaT1psRG9TMDJxWXVV?=
 =?utf-8?B?d0h0YUdxK2FGemFOSWdMVGk5UFI5bmtxd3hPemZhY1RuUllucHVMTDdhNlhN?=
 =?utf-8?B?M0N0b2V6UmV1UmF2UklZNWhGcWVHeGxlMVlrK1BrSFJQRWx4dWJLMGtwSmhX?=
 =?utf-8?B?M1pvS3JoOFB4a3FncjNsK1doNFB5VTFHRkM1c0JxamNLRTNIeUFpZXBYZ2pt?=
 =?utf-8?B?RGY5eE5EYyt6N29CMlVnaVVOVW5QVlh2cUtmSVdTL0E2RFh2bXZENnRQTjky?=
 =?utf-8?B?R3RIR1FZT1NSUG5jSDUxTGFxTENaUjFZUDBBYUVtaWhvR2RXOTBsUkF2bEZW?=
 =?utf-8?B?TTJsSHA0cnV1OVltNTZUSG8wMUpMcU9nK0ZHdG5DcDB2SHdiaE1nc3FNalZW?=
 =?utf-8?B?Z0ZwN2xxcGcrR1lZaUNJOE53Qy92UGtVeXB2UW92WEJLZUpGT3crR3dDM3V5?=
 =?utf-8?B?WHZsZ2VxcmoyaDJ3aUVTem9wSERlakszVmtTRWJRVEExaWVTUUNOc1VsYXZm?=
 =?utf-8?B?VHcrOEZRRGdEU3gyRkVWVEFJWUMzZnl5elJqM2w1V29TZHo2MUROcXR1TVhi?=
 =?utf-8?B?MDFPMXA1a09nRlpyb0FMcXdBSFpGcm1JK2h0SGd5ZHhxS3RadXM5TjZEWlJ1?=
 =?utf-8?B?dytNRDZQQnFSb092MXM5ODc4Z2JEYVIwU1F4TE12NGtVaW5OalFzU05yUjVp?=
 =?utf-8?B?SmpoUzVIN2hNVUNOQS9IRWdJb2JrYmNUMVVURlpHVHBxLzVXY3o3Zz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d3ef2ea-08d0-4a05-210e-08df51a9fe75
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:57:47.4115
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pWIABJ6qD0CqE+eTuCsDvZT+xcqnDWd4w1d+Uwlsy3eA1CysBKEjZno2xbbju9FYfIl70Msfb/CXf5sVk7hb7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7048

From: Tze Yee Ng <tze.yee.ng@altera.com>

DDR50 and DDR52 have no CMD19 tuning, so the SD6HC extended-read path
relies on static PHY settings. Two things are needed to make it work.

First, PHONY_DQS_TIMING (phy_ctrl_reg[9:4]) was left at 0 in every mode.
In extended-read mode the RE# (rebar) pulse is held high for half an
SDCLK period, so its width in clk_phy (sdmclk) cycles is the SDCLK/sdmclk
divider / 2, and the field must hold that width minus 1 (0 otherwise).
Leaving it at 0 in extended-read DDR duplicates one DDR edge and corrupts
reads. Derive the width from the clock divider so it tracks the
integration rather than a hard-coded value: e.g. 1 at divide-by-4,
confirmed on DDR50 hardware where 1 captures both beats and 0 corrupts
reads. The field only takes effect when the fabricated phony DQS is
selected, so the computed value is written in every extended-read mode
and clamped to the 6-bit field. This timing model follows the Cadence
SD6HC PHY documentation.

Second, the remaining read-path knobs need board/SoC characterisation, so
read them from device tree at PHY probe and apply them in the
extended-read DDR modes (DDR50 and DDR52):

  - cdns,ddr-read-dqs-delay: read-DQS delay as a count of DLL delay
    elements (each cdns,delay-element-ps wide), written to the 8-bit PHY
    field (0-255);
  - cdns,ddr-no-lpbk-dqs: fall back from the recommended loopback DQS to
    the fabricated phony DQS.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
---
Changes in v5:
- Added Tanmay's Reviewed-by and Adrian's Acked-by.
- Moved cp_use_lpbk_dqs (bit 21) above cp_use_phony_dqs (bit 20).
  (Tanmay Kathpalia)
- Removed an unnecessary line wrap in the PHONY_DQS_TIMING FIELD_PREP().
  (Adrian Hunter)

Changes in v4:
- Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
  device tree)
- Derive the PHONY_DQS_TIMING rebar pulse width from the
  SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to the 6-bit
  field) instead of the hard-coded 2 clk_phy cycles, and apply it in every
  extended-read mode instead of only DDR50/DDR52. 
- Dropped the cdns,ddr-phony-dqs-timing override. 
- Stored ddr_read_dqs_delay as u8.
- Dropped Adrian's Acked-by from v3 2/4 since the patch was merged and
  substantially reworked

Changes in v3:
- Read cdns,ddr-read-dqs-delay directly as the delay-element count and
  write it to the 8-bit PHY field; dropped the ps->element conversion
  (divide by cdns,delay-element-ps) and the FIELD_MAX() clamp.
  (Krzysztof Kozlowski)
- Hoisted the repeated DDR-mode test to a local bool. (Adrian Hunter)
- Removed the probe-time dev_warn() that validated the firmware value.
  (Adrian Hunter)
- Unwrapped the of_property_read_u32() call to 100 columns.
  (Adrian Hunter)

Changes in v2:
- Updated patch title to "mmc: sdhci-cadence6:" since it touches only the
  v6 PHY.
- Renamed the properties to cdns,ddr-*.
- Read cdns,ddr-read-dqs-delay-ps in ps and convert it to delay elements
  (dividing by cdns,delay-element-ps), clamping that quotient to the 8-bit
  PHY field. (Krzysztof Kozlowski)
- Read cdns,ddr-no-lpbk-dqs via of_property_read_bool().
  (Krzysztof Kozlowski)
- Dropped the v1 per-property range checks and redundant FIELD_MAX() write
  masks. (Adrian Hunter)
- Apply the overrides in both DDR50 and DDR52.
---
 drivers/mmc/host/sdhci-cadence-phy-v6.c | 51 ++++++++++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-cadence-phy-v6.c b/drivers/mmc/host/sdhci-cadence-phy-v6.c
index 22d56bb46d75..bcb4c1e45f5f 100644
--- a/drivers/mmc/host/sdhci-cadence-phy-v6.c
+++ b/drivers/mmc/host/sdhci-cadence-phy-v6.c
@@ -126,6 +126,10 @@ struct sdhci_cdns6_phy {
 	/* Active delay element (ps); doubled when one SDMCLK requires > 256 steps */
 	u32 delay_element;
 
+	/* DDR read-path overrides (SoC-specific) */
+	u8 ddr_read_dqs_delay;
+	bool ddr_no_lpbk_dqs;
+
 	/* PHY_DLL_SLAVE_CTRL register fields */
 	u8 cp_read_dqs_cmd_delay;	/* bits [31:24] */
 	u8 cp_clk_wrdqs_delay;		/* bits [23:16] */
@@ -140,9 +144,13 @@ struct sdhci_cdns6_phy {
 	u8 cp_io_mask_start;		/* bits [26:24] */
 
 	/* PHY_DQS_TIMING register fields */
+	bool cp_use_lpbk_dqs;		/* bit [21] */
 	bool cp_use_phony_dqs;		/* bit [20] */
 	bool cp_use_phony_dqs_cmd;	/* bit [19] */
 
+	/* PHY_CTRL register fields */
+	u8 cp_phony_dqs_timing;		/* bits [9:4] */
+
 	/* HRS07 register - IO delay Information */
 	u8 sdhc_rw_compensate;		/* bits [20:16] */
 	u8 sdhc_idelay_val;		/* bits [4:0] */
@@ -505,6 +513,7 @@ static void sdhci_cdns6_phy_calc_dat_in(struct sdhci_cdns6_phy *phy)
 {
 	u32 hcsdclkadj = 0;
 	bool strobe_dat = (phy->mode == MMC_TIMING_MMC_HS400);
+	bool ddr = (phy->mode == MMC_TIMING_UHS_DDR50 || phy->mode == MMC_TIMING_MMC_DDR52);
 
 	if (strobe_dat) {
 		phy->cp_use_phony_dqs = false;
@@ -517,6 +526,33 @@ static void sdhci_cdns6_phy_calc_dat_in(struct sdhci_cdns6_phy *phy)
 	if (phy->mode == MMC_TIMING_MMC_HS200)
 		phy->cp_read_dqs_delay = phy->hs200_tune_val;
 
+	if (ddr && phy->ddr_read_dqs_delay)
+		phy->cp_read_dqs_delay = phy->ddr_read_dqs_delay;
+
+	phy->cp_use_lpbk_dqs = true;
+
+	/*
+	 * In extended-read mode the RE# (rebar) pulse is held high for half an
+	 * SDCLK period, so its width in clk_phy (sdmclk) cycles equals half the
+	 * SDCLK/sdmclk divider. PHONY_DQS_TIMING holds that width minus one.
+	 */
+	if (phy->sdhc_extended_rd_mode) {
+		u32 rebar_cycles = phy->t_sdclk / (2 * phy->t_sdmclk);
+
+		phy->cp_phony_dqs_timing = rebar_cycles ?
+			min_t(u32, rebar_cycles - 1,
+			      FIELD_MAX(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING)) : 0;
+	} else {
+		phy->cp_phony_dqs_timing = 0;
+	}
+
+	/*
+	 * Loopback DQS is the recommended read-capture path; allow boards that
+	 * need the fabricated phony DQS instead to opt out in the DDR modes.
+	 */
+	if (ddr && phy->ddr_no_lpbk_dqs)
+		phy->cp_use_lpbk_dqs = false;
+
 	if (strobe_dat) {
 		/* dqs loopback input via IO cell */
 		hcsdclkadj += phy->iocell_input_delay;
@@ -680,10 +716,11 @@ int sdhci_cdns6_phy_init(struct sdhci_cdns_priv *priv)
 	sdhci_cdns6_dll_reset(priv, true);
 
 	reg = sdhci_cdns6_read_phy_reg(priv, SDHCI_CDNS6_PHY_DQS_TIMING_REG);
+	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS;
 	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS;
 	reg &= ~SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS_CMD;
 	reg |= SDHCI_CDNS6_PHY_DQS_TIMING_USE_EXT_LPBK_DQS;
-	reg |= SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS;
+	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_LPBK_DQS, phy->cp_use_lpbk_dqs);
 	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS, phy->cp_use_phony_dqs);
 	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_DQS_TIMING_USE_PHONY_DQS_CMD, phy->cp_use_phony_dqs_cmd);
 	sdhci_cdns6_write_phy_reg(priv, SDHCI_CDNS6_PHY_DQS_TIMING_REG, reg);
@@ -715,6 +752,7 @@ int sdhci_cdns6_phy_init(struct sdhci_cdns_priv *priv)
 
 	reg = sdhci_cdns6_read_phy_reg(priv, SDHCI_CDNS6_PHY_CTRL_REG);
 	reg &= ~SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING;
+	reg |= FIELD_PREP(SDHCI_CDNS6_PHY_CTRL_PHONY_DQS_TIMING, phy->cp_phony_dqs_timing);
 	sdhci_cdns6_write_phy_reg(priv, SDHCI_CDNS6_PHY_CTRL_REG, reg);
 
 	/*
@@ -863,6 +901,7 @@ int sdhci_cdns6_phy_probe(struct platform_device *pdev, struct sdhci_cdns_priv *
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
 	struct sdhci_cdns6_phy *phy;
 	unsigned long val;
+	u32 read_dqs_delay;
 	int ret;
 
 	phy = devm_kzalloc(dev, sizeof(*phy), GFP_KERNEL);
@@ -901,6 +940,16 @@ int sdhci_cdns6_phy_probe(struct platform_device *pdev, struct sdhci_cdns_priv *
 
 	phy->delay_element_org = phy->delay_element;
 
+	/*
+	 * Optional read-path tuning for the extended-read DDR modes (SD DDR50,
+	 * eMMC DDR52).
+	 */
+	phy->ddr_read_dqs_delay = 0;
+	if (!of_property_read_u32(dev->of_node, "cdns,ddr-read-dqs-delay", &read_dqs_delay))
+		phy->ddr_read_dqs_delay = read_dqs_delay;
+
+	phy->ddr_no_lpbk_dqs = of_property_read_bool(dev->of_node, "cdns,ddr-no-lpbk-dqs");
+
 	priv->phy = phy;
 
 	return 0;

-- 
2.43.7

