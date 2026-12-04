Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349464;
	b=FitENZb82xLku5VEcUaYmHaUMpkwG1Isqe+UofH1NiaxVf4mJxsDLuXDp2Q/c1Bg2FkZ
	 T0/UIiq1VpGSHDDQzGw3Zn+uRvACdzAxHGWwfJMSFCAh+cj909IKChcuqcGdIqlIhUNXi
	 LaGJt8iy/VIMGQMaWza9r7V44hCXJm0XPCgkEKi1rQrU/CN/eSD2farY7N1Y6nyWnHXcd
	 BSz4TrNv9inGlDBT/n7D1BkGX6uF/KVbwKWn2DZ3joiE1hPSDH37R7eM0I3oqNU7tLnl9
	 N9LOHgEUbwTnUK54BzM5NJ1wEUXRRYBsVhNoZojjN42j8QwOcKoVfH5/mGZnnbZNV/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349464;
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
	bh=5pOsdlKYZ8l3AFCR+nwaP1kJTA09l1/KvZOqCWiABXE=;
	b=wIYgqBpTNXSFnyYoZXPE2dalJLxRf45ygZ73SZV9tZun7vUJU4MHBWHU4YlQd33VrT06
	 2+PI+DqMSr/rn9GY+KDsqeuvhM500yGuuqqDeFywsRse4ckLzMecbxxTuWFN8Am6nT7yn
	 oawoQMMK5X3Jf1cDyT79pTryp+eGyDWgpqdLxL4oouks1d9/SNE7GnJExgk9Wy73LoHZC
	 l+XAVEGi72n9zoEjIHDNN7Q7F0VSdM2h3KL76HaCLGwkEUsgHQHMibMuRbis0X2dM/7at
	 Zov8Ee25on72vZrep5y5XWigxv9io/TKDoZeDvX0d6ewWTHzDQ7+MPi1cPTdGlv3Jkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=VvRerXih;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011013.outbound.protection.outlook.com [40.93.194.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA9A606A339;
	Fri,  4 Dec 2026 01:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA9A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=VvRerXih
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y1Jgbgg98QbxGLp380UXfcbolC24TC+OUYLc06+BXARPoexWiTcuiBhCz2Hphbk/O2/tlbGJl1KmQiuol63/mCPfK1SFJvrDRhqBmy9TAAYXJQT8KQsozOTfWcBh2z/dAEzyMK3aLo3LZbPjcru+kdrt16cStcb/ZZQlSO8AInTSBqk5c8FKEAxjSE8DpyHDqjjEXnn+T67Egq7oMvkhyuNTSTKkNijW1tvHySsYmiFyLxF6LUxwMIZvPAifT7n3rns6pY5BH4i9Xm5ku2sT1yJZCnRHGTkmYx6NyRVGTOzr1AwAG5mbwGhulvb5F0Qm9Zp+eENWTqzaxjU/XkULWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5pOsdlKYZ8l3AFCR+nwaP1kJTA09l1/KvZOqCWiABXE=;
 b=dqzUalTqkJO+COur5tzDrYJFQrLpTqsEGJ2oNcuANLJVpJRN3JE1DFn4jmoxKgR6F6O+9rqEcAEb/VbT2d3wYKE5ZQBhn9CMQ6wBfZJPtuiP+02BfM6Z3rLsKIJiVQ2RUNoG3NrPS7Y+/xwaAgl2qJGbfjQ+PlHiMXftJav62VGG8lo22BuyZU0fRdqU4l38TZ8R2pTzaDyWV9jhjaTOp3agURw4iLX0zt9HiXrvphBdqA3Dq5Q0SHjoBRhISejGDD7wMJg1HjUOLF+n53A2FCE5fjWWdD7ufpZHd9FhF5LKdhGSTcTTkXv5uZT5TC+ZR76HSe8gvc7OrNwWcXy/LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5pOsdlKYZ8l3AFCR+nwaP1kJTA09l1/KvZOqCWiABXE=;
 b=VvRerXihNoESlx3LaCh/Cjh9rJfEo1D8xPlo1JO46znU6SjFSEmgG2s2YGQu7lNLJfn0gwbnqBQHcBHm1arXYZduS38/GFqyAHRQ3qQRroim9njCf+tQiVTH8VmXtfIyOyWb5wiHshsu9n4fVbYC4fnqQbpIx/tC2hyh1DRHG8gHsXLoLFF35LIEtwjDj8V9xuvskagox4tEu9OM/NgjT8bJirZfAcZG7flXakqTEdSfNX9499K0lZc1E9BwgVjsrhxHNymh/3qDPuRuh7wRwXEqRrym1cCQUb/x2ijxvuOTnIAHyTbX82tY55qCxd7KAJFKS0o1tUnrTAXjrSSGDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by PH7PR03MB7048.namprd03.prod.outlook.com (2603:10b6:510:2b2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 01:57:41 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 01:57:41 +0000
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
Subject: [PATCH v5 1/3] mmc: sdhci-cadence: abort failed tuning command on SD6HC
Date: Fri,  4 Dec 2026 09:57:31 +0800
Message-ID: <20261203-sd_cadence_ddr50_v3-v5-1-103e98bb8b29@altera.com>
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
X-MS-Office365-Filtering-Correlation-Id: 246fe808-c6f3-46c0-0c0d-08df51a9fb29
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|55112099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261022113327099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	EWk7robu3fVarzvFUfdF/yctqpXuXQrg5XZv8TDUVt5Zm5mtTDwxm7Uv4VpdN6NNEM1S56+kEzyD3Y9bOqJtw6iEhR8FabgRP/0DEj/QXfc6LlI+pqkQQGme/4313HqEI1yc9wl6Kl4cRyrMxTyiPNFV+JubSyA0nYxL4+E/mazEHIbiO1gmbHeLGkXEmv+II6coNwUmOFuzH1xkKalQ0axWz9K3tWZaIwu3DyefV3tDvqO+Dqj0C54csHjTt43Jlm9WluFbAgUCbXsVKDotGJZ3A8wv8nUYia6hC/SUp4jyGOTARLbNDSUh2eZ7WRduoewO/jFS2cgrKGOIPp9Zw3qSXDYOQS6E6RTGNIg1VAiI8zUIY7OFXMD0WtGLYDG5PNC65CRXotQaVTQAQxA0Bonp+19pJlNQfOI0L7nV5q752CTSLim31SKQOZMZiHd67hQ/mI2ynHWyXGeiseklJo4sg+OSXGs/IPqisHqZuAUINtrS2eVESAAsH7/RN9q7Eagmb/Ldop5fIR47GX3ZUpZ1yqW1oQSvFF4f+h9eBCa9PMUCAI5TBzJtdSaw02G6flY4dO09fTo9uGsy37DguwTMmJJ68Zf5dBIqcy9rfSSzPudGFX2FphWIZPjmpmHPQAKakjb9URY8AezTl+G1BGtF6+XFgAhR5Exh0+hOVVI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(55112099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261022113327099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dFNlMnF2ZjlqM2xqQVRwK2U2NzJlTHJoNHlqRlN1aTdEUkxWdGVLUGh1MitL?=
 =?utf-8?B?YUxDc2lDRXhqUVVGWE1HdjA2aTRud0NRbExFak8vVm9uS3M5RHcycjlpcDJT?=
 =?utf-8?B?a1hBN0JXWndRVDhkcnpTRVZ2aXRVVDQwa29Xa09aMlFYVHpnaXNvelI2QVk1?=
 =?utf-8?B?Y054TG01U0pWWklhZ1ViVnliOUtXcFFMdnI2ZTJ1bDUxN3duWE02dWMya05q?=
 =?utf-8?B?ZFhxdzhOSUZjcTNFZzdtQmk4WkxpcU44QWh2K1NUcHhSbGhLS1FWSktMQmNM?=
 =?utf-8?B?UGtvZUhadDNnNjUrbDJtWVBKbGU0N0grTmpoUzYzaFg5VzBWbzdMZ2xMVmZY?=
 =?utf-8?B?R0FQV0QwZ1ZJVHgrekN5SDJmeWN4VTBnNGx1cmRXbG9sdWRnaStxcWNlelZm?=
 =?utf-8?B?dFdwcGpQVFhySGx3RDNBQlQ0YThFb2tKYmZXZ25QQ0srUURoUlV2NEExbStU?=
 =?utf-8?B?aHRaL2lFZ1JZc2szdDlPYWJkNS91TWxRY3p4VTBVU0J1eXFiQXBBTmR6SHRI?=
 =?utf-8?B?UXZrYzhyUERXWDdxc2piS1RIeW13NlF5alJMbmJqeWplOGh0SlJqb1IrQzdJ?=
 =?utf-8?B?MWJxcXZsbitEdDE5RnNjS2huMkRUWkh5dG5sVFlKNllwQTRXUlpmQWtURTM4?=
 =?utf-8?B?WGluYkNYQjNwZ0dqVVp5b3NXbUtHNjkrOVkzVGpIRlByQkp6Q3BEd0VNbHA3?=
 =?utf-8?B?V3M3Z1RPN3JtYVpPMTBVc3RCcGlCTDhzMitNVkNwdEhVaDQvS0dVdlFnTjRE?=
 =?utf-8?B?NjByNUxrbmZDMFVQWU9qcXFJTWV4SHZWQnhLMTZuTEI0TXhYdlArOVYwQ1Rk?=
 =?utf-8?B?amNGd2I1MW1Rd2RZWlJFK3RMbGlWdzJsSHp5VURBWmFZSVp6UFdLcytVWEcz?=
 =?utf-8?B?WFFTcVRDVHNNU1FUbUZTcm5jaldkTUd0TnNxbUFzZlNNYzFyZm9BZlZ1NlJn?=
 =?utf-8?B?ZDRBV0hPckljUlVDQnpyQ2ZrU0NYUmYvNnBUQXRTQnJCcWpZNThqQW5MKzdD?=
 =?utf-8?B?M0NqM3F1WkwzNjFscDVIdHQ1S05ibEkzM0M3Q0NOaU1xb1lTaXBNZUQwZzRT?=
 =?utf-8?B?MzQvYzlyZE4rMlFhbkUzNVpHZlRaV2JuZWJhRlJJL2pNUlJZS042UVdjdGJV?=
 =?utf-8?B?c2s5OGFiZVpiVWVKbmlTczIreHFFSFlPVDRhL21NZWdKWVlCWWhxZzV0Ly9C?=
 =?utf-8?B?NS9Oejl3QThwS3V1T0FzaUVZNis0MTFBRUxYdkVHWWVMK051TFNTeGFFU3lw?=
 =?utf-8?B?cHdIa0hBb2duT0k5M2lOTzBJajFKenNKK0xVVWZiN29TY0pwVm10bHVSc1U3?=
 =?utf-8?B?ZVRoZWZxdXV5YnJPTm43a3lCMVBWbDZRREFmVmNsaElENW1Ed2dCWXY0UkNO?=
 =?utf-8?B?RWF3ai9KOURuNXlkc1lYNUM4dFZ1bys4UjdSU0taV1NFRFNMUG9MN0I4N0g4?=
 =?utf-8?B?MVN3ZVlVL0hNL1NyUnRLeGtyZEo1VTlmbVM3QlFzWjBTRVZ5RkNLaWc0aEVq?=
 =?utf-8?B?MzVnRCtlN1llMm1OSmxSN2RaREhmRWhxUGVpLzJ0MVBBNU9lQklYUjcvTXpZ?=
 =?utf-8?B?VG04U2t4SWN1ZzkxaU50dnlYR0M1anhLOWgySWxjeUw1QTk4L252VG1KbXVq?=
 =?utf-8?B?ekJDeGtoUTdldlhZWlJ5ZUZmV1lUeVpSNzRxNWg1TU5jaFN0UEJNWUdsMEw4?=
 =?utf-8?B?WTNrdEtOS1dGOUlBOFdONXJHQlRFYzBBZGNvNjJnM2hRM0tFRWRBSWxSY3lU?=
 =?utf-8?B?ZDY5emRMN0FzK3J5TStOWXUvQVRYNkl5S21KVXJZWWNRSEg5d09FMWREczlJ?=
 =?utf-8?B?NUFVaUtvZjhEdlkvZy9XNHE0aXdNRU5PeWxLR3QyMldUb1lLcml0TTc1Rk5W?=
 =?utf-8?B?WlMvWUJoQVJJTWJLaG52R3dlUlF0U0NRYndkNDVLTUlvWEdWMlgxd3dpRjNW?=
 =?utf-8?B?bjEzWFc0Smc4Q1ZkT1JhKzV0eUZTc3VUUDZnSWwzZ2ZvZTI1cUZJTzd3alVQ?=
 =?utf-8?B?MG9WaUNTUHBmVFRWODZBa1EyckwySnFST3d0L3lDdDUrVEpJcWZ6K3I2eWcw?=
 =?utf-8?B?dmx5VE5ldHlGMm5FRmxGdEdDd0dscFFaL2xzN1FTWU4rUkZQRUxkbkJSV1NF?=
 =?utf-8?B?enNRSTRiWjZZNC9zMHBGeVMvRGFuMDFqNGVqRDZ1NzdmUlNkeTFsaWk5K3ZK?=
 =?utf-8?B?Rll5OTFMSEIxaERFVmZQRHdNWjJYWVA2R1EvKy9SOXVmZEI2eG41UU5FRmdq?=
 =?utf-8?B?QmMwSWtIQlg2bGVGMjRTMU1nbzIzRkRhbGN4cWtDVlhDMXVUWnZqQmEvalpI?=
 =?utf-8?B?Nkh5SGpVNHVmTEs4TzJYYUxEOThUbko1aEhkanVmcERxSjJPWUwzdz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 246fe808-c6f3-46c0-0c0d-08df51a9fb29
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:57:41.8193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AUXTdkgY0us0wK0/YBQe7kZ/T7kcUfocXxVx8FGgRiv4IObIETF48TW04XOibf0pDeK4GkoBEb9nDaC8NBLGAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7048

From: Tze Yee Ng <tze.yee.ng@altera.com>

SD6HC uses a software tuning loop that calls mmc_send_tuning() for every
tap but never aborts a command that fails. When a CMD21 fails with a
command error the eMMC can remain in the Data state and reject the next
command, so the CMD6 that mmc_select_hs400() issues right after tuning
times out.

Request the command error from mmc_send_tuning() and, on a command
error, abort the tuning command with mmc_send_abort_tuning(). This
matches the generic sdhci tuning path. SD is unaffected because
mmc_send_abort_tuning() only acts on the CMD21 tuning command and is a
no-op for the SD CMD19 one.

sdhci_cdns_execute_tuning() is shared with SD4HC, so limit the abort to
SD6HC (SDHCI_SPEC_420 and later); only SD6HC has been tested and SD4HC
can opt in once validated.

Suggested-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
Reviewed-by: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
---
Changes in v5:
- Added Adrian's Acked-by.
- Reworded the comment on the SD6HC-only abort. (Adrian Hunter)

Changes in v4:
- Limited the abort to SD6HC (host->version >= SDHCI_SPEC_420)
  because sdhci_cdns_execute_tuning() is shared with SD4HC, which has
  not been tested; reworded the commit message accordingly. 
- Added Tanmay's Reviewed-by.

Changes in v3:
- New patch replacing the v2 1/4 PHY settle: abort the failed tuning
  command (mmc_send_abort_tuning(), a no-op for SD) instead of masking
  the post-tuning command timeout with a settle delay. (Tanmay Kathpalia)
---
 drivers/mmc/host/sdhci-cadence-core.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-cadence-core.c b/drivers/mmc/host/sdhci-cadence-core.c
index 745455743b01..61bbd057b4d9 100644
--- a/drivers/mmc/host/sdhci-cadence-core.c
+++ b/drivers/mmc/host/sdhci-cadence-core.c
@@ -330,9 +330,18 @@ static int sdhci_cdns_execute_tuning(struct sdhci_host *host, u32 opcode)
 	}
 
 	for (i = 0; i < SDHCI_CDNS_MAX_TUNING_LOOP; i++) {
+		int cmd_error = 0;
+
 		if (sdhci_cdns_set_tune_val(host, i) ||
-		    mmc_send_tuning(host->mmc, opcode, NULL)) { /* bad */
+		    mmc_send_tuning(host->mmc, opcode, &cmd_error)) { /* bad */
 			cur_streak = 0;
+			/*
+			 * Abort a failed tuning command so an eMMC does not stay
+			 * in the Data state and reject the next command. Restrict
+			 * to SD6HC for now because it is untested with SD4HC.
+			 */
+			if (cmd_error && host->version >= SDHCI_SPEC_420)
+				mmc_send_abort_tuning(host->mmc, opcode);
 		} else { /* good */
 			cur_streak++;
 			if (cur_streak > max_streak) {

-- 
2.43.7

