Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796349463;
	b=TCL3ctcvC0dOSL0X2SzCVd05+dw0v8fX/pXCfmFaeLZgej9eL4z0uKzqaQsiSXELk7s+
	 3y/aP9yyZy4k5NgkZ+nnLMIVkv/oQK2/2X4xzRfX2zxubz9yeZ9LbxG59iYM3UDlINGxM
	 9r47zkrAUvZTH+pfNDbPi/4y0OkxmI3e/z6TlLval9R714tmAscdqNyS1YDnZYi3AwCM7
	 EXgvyo48oWk1tiS3SNF60wHcdJ5cxcAJ2Yg7cKrTr/u8ruZgAirUPd9msKHaU9nmle6Iw
	 0rqMuBLQGtwhyn4JugVyz8Dr6O27Y0x/uQFJ0QbJN65x3jnVVTg98GUPTZ9jYtQTmBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349463;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:X-Change-ID:X-Mailer:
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
	bh=g+ZYkzKsebACVS66R0J8lDXiVo9cttx1npCvlVcvj9Q=;
	b=yLPpbVAK67ziLCppA8kjjGa8NYNnl1l4zMQqyV6PUNUkCt1LCMacWSI4WhyYmRIYd56E
	 dowIY/IBGV+oXLrWPaOnUOrtZ53yiZa0hPuI4FviQd30XuiZ/xc5DuPRlsb367rd+OMbO
	 MfbhRPQ+b+E0VRfcWPIfxu4O7BSL1A3f1dsXXJIk4R8REHXluGY3mM9aTQI4rRUzoZExM
	 dudTcwxZBL59m8DOVA88bwV3O+uE+KAEttFHL+VFplBfBWuCUm9FDOfHdEt6Wom1Z14SL
	 gjLy9x3bgGi6pp6HiIH5wvlJcqt2LAfNwgEAzInLqMQDNBpIJLu1ojODWeN8a3JUvgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=BGOH4wGF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011038.outbound.protection.outlook.com [40.93.194.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4507606A322;
	Fri,  4 Dec 2026 01:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4507606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=BGOH4wGF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UbuKXeQzaapgsU6ijm0gp1lHnB+PBTn1thBQJ19VLKRrFxFf3vXGNp8LxD/M/E5kKrnh/rY8994fY7ejBIc+IiwcJGbGQXnLyMtZ/CS1Qx6dnYfSuVXVjYq5GtTV1PKLhSfxlHSEMmfy2zusipnLyDYxidIqbqY/ofQZmLexwpNSQ2DWT4jCk3toXkq2QdrIhJjwX19oem0vi9tVVnIpawYHSZ4hMkcqe8k+MpBMfIqV32/TOyDJfZezH2eF7RIviKBTKetC+Db3+qigJeJbrFKuaQpCd5MT+U3Gxg6j4aAq4Tu6gJ432Z9Ve7myDon1WHBl4DrZr4yHOm7LfMANsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g+ZYkzKsebACVS66R0J8lDXiVo9cttx1npCvlVcvj9Q=;
 b=ZzAlr21DuTpdR4KueuimGAayaLI9U2SnR/EluzRGUEMB3nq+ZoJb6G367/i+5eGe/IzfnfTMGAJugKNIYbAiTHW53eGKNW8yk+Kg+Ekd68yrThQXd/GZDDnwygp9ceEh5cS93dbd2k2iuUf8WiMaLqDrRJ6hh0OYeXM/5qwYEdb50ID7U7GJT6F4IL3c4gEeqbx+kCoC5ZN/aqWdLJj9yDME51fSKhdwp1l17S7KzQiCmfBlxQTCcP8hUIxJJaUJ6rrGxteh+iyWWA/tcThw/gCE1La69cx7w9Zonf/WNG0TXenyC2CcaATECcgbv8Yg7fPzuf3xGmRaNH/gVvkyDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g+ZYkzKsebACVS66R0J8lDXiVo9cttx1npCvlVcvj9Q=;
 b=BGOH4wGFiSdFsegmrswQzR4Q/sLNy1R/Yp0QlHbVf9OSc9DDp9YAwbcpdpOvdhDZg8K7GiOo69NgyQJk4wK7JOj+vfsFJDq4oOxA9nGwh9rx5buDeZcpEjiQJrOVf8QvUFFy1Brnyh/xyBTBXZmeQ9ZefoyeMKfYjD/VCcrz+tU+ePErjprXnV3+kVgkSEMZztJ3vVqvPkeeAZAjmOekgxKike+NQJjzCFgo2JqRVLorDhc1gHq/X2VGJNpbdgzy4/LgXhAZ2tHTdcmQRq3VQQXNemR35aeOX4DHEVzlH5p9Htt88/uGuUn/YadvkwYEDUFVNmd9mML/p0AUxH+mvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by PH7PR03MB7048.namprd03.prod.outlook.com (2603:10b6:510:2b2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 01:57:39 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 01:57:38 +0000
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
Subject: [PATCH v5 0/3] mmc: sdhci-cadence: SD6HC DDR50/DDR52 read-path tuning and fixes
Date: Fri,  4 Dec 2026 09:57:30 +0800
Message-ID: <20261203-sd_cadence_ddr50_v3-v5-0-103e98bb8b29@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261106-sd_cadence_ddr50_v3-35f970f31364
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
X-MS-Office365-Filtering-Correlation-Id: b933c0aa-64b2-468b-2e77-08df51a9f962
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|261009223027099003|3023799007|18002099003|55112099003|260925021911599003|260925021311599003|260925022911599003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261022113327099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	wP/XnRmYHk9YV1R18rI3/g3vJcTznOKiEGRBQUk9o3vNY/3+imlkLFG6ztnhsIRbPB04z3t0azQRSZTxGu1x+lqgDkFPM+19Mp9KxwaU/SL0Ef4IWe9Dnb4cfbWU3PYOIjtn7F16QKLanPiDzb5j99fBnbK6W2UN9Ib5JAWJ/KbEUI1qFBLC9fRh2Am5MywFy1a7ei/mlrsZxoxCvuS8zZ3/0Qf9k1KLut2vyxY+lFxULcYydZ2JrM2zCuGp4sRwTiGCyr2ZJPdxEKJevq57yDHt8l9easGoPv8EmVLuCbtCWeQKPyifK8FizYgDjNdlayJHxP7NTCVzzCwGSxficKI8PEZAjx1CiI08nf8KcvZP7G7ONQrh+WTiOOxdYNabDjlrkW/E9ncQPdn4JoZY1/Kw218WWPF4vbDwqwidP13ZA89CELUmaJsAyGuJMYDY01eanKY5ATBDti4ZzFYpANOQ1mRc4x/hCGxt/GdtkDzeTetz3pECqLq20bfhwZnfXila4Sy2z7a8C2TTHZ4xpbrIouGFxWtjNcaXTC7Jj1DY54J15qPhU5C97UKGOVduHWlHbmwfmCKbMslVYc32/Eewd2VL+K3/NBCGG8VkF5CA1d0uy4Td15rJIq/bZ+AA
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(55112099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261022113327099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VTNHM01Qdy9nZE1yQWVUVU9aWHBUeWI5UnlkcFhOUDA3WTIzVkFxTjIyZnRD?=
 =?utf-8?B?bTl3dXkxeVRiYk9PVlIvOFZCb3I5VXR1VStPc1VVcG4yeTE1OGpqbU85MHFi?=
 =?utf-8?B?dU40K0JieE1vaSsvZmlFUkFwc2hXbE9RUnNWUEt2LzdLdElTNjlIWHpQRWJG?=
 =?utf-8?B?aWZncXNlWkpZMThsRXFsV3VxckhEMU4zTVF3bVNmUEJBSGJWazBJd2xGcWFR?=
 =?utf-8?B?L3dlaXF1Ty9tWTdZa25reDJMK3h6QkpBb0Y2ckRqTmVPc0R6NlRjZHZ0Y05t?=
 =?utf-8?B?TGVpTHNsSm1Ra0ZnN0NCSXZ6azk2Y2lQTG5WcnZVUURoQ0NRMEFDNm11YWV6?=
 =?utf-8?B?QUpzNVIwTThuRXBFQVhaaC93V3J5ZjdsUjAvY2VoVm5ZSHZiOEM3MUdwN1Iy?=
 =?utf-8?B?WGVZQWFBYm5Ib0x4T0Z2MzcveGVXRWl0VmIwZ2RHS0ZWN2ZmcU0rSjMxWFF0?=
 =?utf-8?B?c0xQT3FLZ0ZuZ2VPMUtCdzd6ZlpNV0I3OTZiT0kzUWx2UjErVklyOXNZVlp2?=
 =?utf-8?B?OExFMUExVnAxUmtIRUhuK0ZwaTRCbGJjb2xlNFAzbGpNNWRLeHRPTkxCa0hD?=
 =?utf-8?B?MTV0UkxmRWRkZ0JuTEpWRWYyREkyVmVzYUdPZHV1MjFBam8vYm1rNStjbHZL?=
 =?utf-8?B?UXY2WTBjS0tOZ2NjZndQcWJPUXp6UUhuWW5hYzdUL3BXNURnNVBNWEtCV1Jz?=
 =?utf-8?B?RmlBUXAxMURNM1FWdmRJUkxTRmFxZFJkQmIyMVByQ0tiZ0FuK0k5SEpFeVcx?=
 =?utf-8?B?YldCVW9HTVg1eVVBVXgwbjZRUDRxNW5aSTJlK1VaUUsrTkI0aFl0ci9GdzdZ?=
 =?utf-8?B?OVdMRjJiYXZ0c1kyNkJqYzVBWnFWYjZOMUpzV1VFa2VaWUNaMzJoczhNMS9K?=
 =?utf-8?B?ZmtuRVdRZEVEbU9ubXMzdUpVR2xObk9XdS9JekhZakN0U2ZZS3BVK1pwMTQ2?=
 =?utf-8?B?NndUZTNzMUNSRzcyZEFwV3RXaVlhZ0lZaHdUQ1hFVFJXY3VQU2orY2VaVWpZ?=
 =?utf-8?B?T0UvNUF3ZnNvQ09RNnBzS09YT21NTUk3eG8xbEpaUHRTRExXREdvQU10ekky?=
 =?utf-8?B?b2VrZk9OZFBvckhNeEpxdTgyNkdzTXJpYmI1TnJIZzhIZVNKNy9LM2REVXFR?=
 =?utf-8?B?MnpJdUNWVXQ4dkg4RkREVVBFMUxIN2tyVXVBMEoyYVNDcTJSUXdoMllkaVFP?=
 =?utf-8?B?SjltUW1CTDUyZjNlb3BZWTVhTVYxd21QMUJxSEh1Zkpxa2F2VWc3Z0RHR1oy?=
 =?utf-8?B?VENkRzF1TDlVSTh3aFZVV0lXTE1RcDBneklNbENPanFnWTJPcHhqVVU1RS9m?=
 =?utf-8?B?cmxQZmt6Qmpzb0d1cnVtZFBpS0k1eXp6T0JQNXRoMWQvWFZDNkdySXF4OC9Z?=
 =?utf-8?B?UkZVaXpVMlBWbzZUN1JPNC9PMW5PUlpuam5Fa3RQdFNoa0ZZVkl1cVhlSEdU?=
 =?utf-8?B?TVRtN0xMOUlQT1VHbm85R2xwYS9lLzNJbnZueWFtcG1weWtyYjZJY3ZCbEth?=
 =?utf-8?B?dTVNM0xXYTVBdjdhVTlPNzJwNGRXeUNsNll6QjRIMUJDdHdiMWU3dUdmYzFI?=
 =?utf-8?B?aFBHTXZVUmxSaW1sY1E1N211WDltVkxFYzRsUVFXSm5ZSFZoakZsbElMZHpR?=
 =?utf-8?B?aE50VE52SHk0UHJDdURaU3pKcFdRam9Gc2tIbXlXRnYyM2d1R3pTdUovZGtv?=
 =?utf-8?B?RmJENkE1UmZxaENNb0tvOGRCQ2s4L0ZxWm9SRFNDclhLKzZ6aGxpbERZZWd1?=
 =?utf-8?B?VlJZTHEwYkpuTklZY1E3aFNLa0t2NUxBS2hoc0pIM1hUdU50ZHIwa1lZUndS?=
 =?utf-8?B?VE95QkNZK3E3ekxYRXZWbHc2T2Vnc1h5VGdhamt0cjdIYWhNS2JWU0tBNDUx?=
 =?utf-8?B?NFgxbUFlNFl5dDhrd01oRWZkUTNYanVtemt0T0VoQm83STAzZGRRelVSd1Jr?=
 =?utf-8?B?U3BjOFRka29xRndXRU52b1BoWExqOWg1eUhNRUdZOVppL2JrdnRmeDhaQjNL?=
 =?utf-8?B?YXpqc3NTMndObCtjdmUybFhIUHU1VmRHelhnb2J6QWpBWUQwU3BtbG1sSHpT?=
 =?utf-8?B?czg4em5XK2RlS1p0SmxkcTlZNmtmbThScTl3d2s1MXdYVXlHU1RFZXRrT1Er?=
 =?utf-8?B?QVBSYnAzUmRFVFhteDUxa2tCMmtxRFl4OGtYZjRvVHVka2pid1d1cGRPTGZO?=
 =?utf-8?B?ejExckdsY1Jhb29UYU5yRWxEUTR0MG02Y3h5aGpIV3g3djFPSUlYT2VnQjJQ?=
 =?utf-8?B?MllFaG5TV0JFaEM5bEduUklxcFYzWVpaNCt6N2hZbUVHeGNFN3JzYjcwYlVz?=
 =?utf-8?B?TVovTVlOVUVuajVYa0hsMGZpYU5Mdk1FUjJ0aWxuRlNIdmN4c3Q4dz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b933c0aa-64b2-468b-2e77-08df51a9f962
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:57:38.8147
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MD3TmXFZ1IoioRXlDXETFsFli4N2ANcnkxW1HG5mH2O+vcW29vmnpIjMfDJ9KIivvtcqYcERexSGbCxgawR1sg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7048

From: Tze Yee Ng <tze.yee.ng@altera.com>

This series enables the extended-read DDR modes - SD DDR50 and eMMC
DDR52 - on the Cadence SD6HC (SD/eMMC v6) PHY. Neither mode runs a host
tuning sequence (CMD19/CMD21), so the read path must be centred by
static, board/SoC-characterised PHY settings. Bringing it up on Agilex5
also exposed PHY issues affecting the existing tuned modes.

  - Patch 1: abort a failed tuning command on SD6HC. The software tuning
    loop never aborted a command that errored, so after a CMD21 command
    error the eMMC could stay in the Data state and time out the CMD6
    that HS400 selection issues next; mmc_send_abort_tuning() clears it
    (a no-op for SD). Limited to SD6HC since the path is shared with the
    untested SD4HC.
  - Patch 2: document two optional SD6HC read-path properties for the
    extended-read DDR modes (SD DDR50, eMMC DDR52).
  - Patch 3: program PHONY_DQS_TIMING, which was left 0 in all modes; in
    extended-read mode it must be the rebar pulse width in clk_phy
    cycles minus 1, else one DDR beat is duplicated. The width is now
    derived from the SDCLK/sdmclk divider rather than hard-coded. The
    same patch reads the new properties at probe and applies them in
    DDR50 and DDR52, and makes the DQS_TIMING update clear USE_LPBK_DQS
    before reprogramming it so the loopback/phony selection takes
    effect.

The new cdns,ddr-* properties are unused in this series; they will be
consumed by the socfpga_agilex5_socdk and socfpga_agilex5_socdk_emmc
device trees, submitted as a separate series.

Tested on Agilex5 SoCDK: SD DDR50, eMMC DDR52 and eMMC HS400.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v5:
- Patch 1: added Adrian's Acked-by.
- Patch 1: reworded the code comment above the mmc_send_abort_tuning()
  call to say it is restricted to SD6HC for now because it is untested
  with SD4HC. (Adrian Hunter)
- Patch 2: added Krzysztof's and Tanmay's Reviewed-by. The binding is
  unchanged from v4.
- Patch 3: moved cp_use_lpbk_dqs (bit 21) above cp_use_phony_dqs (bit 20)
  so the PHY_DQS_TIMING fields follow the bit order. (Tanmay Kathpalia)
- Patch 3: removed an unnecessary line wrap in the PHONY_DQS_TIMING
  FIELD_PREP(). (Adrian Hunter)
- Patch 3: added Tanmay's Reviewed-by and Adrian's Acked-by.

Changes in v4:
- Merged v3 2/4 (PHONY_DQS_TIMING) and v3 4/4 (read DDR tuning from
  device tree) into a single driver patch, now 3/3, and moved it after
  the binding patch. The series is now 3 patches. (Tanmay Kathpalia)
- Patch 1: limited the abort to SD6HC (host->version >= SDHCI_SPEC_420)
  because sdhci_cdns_execute_tuning() is shared with SD4HC, which has
  not been tested; reworded the commit message accordingly. Added Tanmay's
  Reviewed-by.
- Patch 2: dropped the cdns,ddr-phony-dqs-timing property; the phony DQS
  timing is always derived by the driver. (Tanmay Kathpalia)
- Patch 2: dropped Krzysztof's Reviewed-by since property set changed. The
  two remaining properties are unchanged from v3; Krzysztof, happy to 
  carry your tag again if the reduced binding looks fine.
- Patch 3: derive the PHONY_DQS_TIMING rebar pulse width from the
  SDCLK/sdmclk divider (t_sdclk / (2 * t_sdmclk) - 1, clamped to the 6-bit
  field) instead of the hard-coded 2 clk_phy cycles, and apply it in every
  extended-read mode instead of only DDR50/DDR52. Dropped the
  cdns,ddr-phony-dqs-timing override. Stored ddr_read_dqs_delay as u8.
- Patch 3: dropped Adrian's Acked-by from v3 2/4 since the patch was
  merged and substantially reworked; Adrian, please re-review.

Changes in v3:
- Patch 1: replaced the post-tuning PHY settle (v2 1/4) with aborting
  the failed tuning command. Added Suggested-by. (Tanmay Kathpalia)
- Patch 2: unchanged; retains Adrian's Acked-by.
- Patch 3: re-expressed cdns,ddr-read-dqs-delay-ps as
  cdns,ddr-read-dqs-delay - a count of DLL delay elements (0-255, each
  cdns,delay-element-ps wide) that maps 1:1 to the 8-bit PHY field -
  instead of a picosecond value; added $ref uint32 and maximum: 255,
  dropped the redundant minimum: 0, and used plain description: text.
  (Krzysztof Kozlowski)
- Patch 4: read cdns,ddr-read-dqs-delay directly as the delay-element
  count and write it to the 8-bit field, dropping the v2 ps->element
  conversion (divide by cdns,delay-element-ps) and the FIELD_MAX()
  clamp. Hoisted the repeated DDR-mode test to a local, removed the
  probe-time firmware-value warning, and unwrapped lines to 100 cols.
  (Adrian Hunter, Krzysztof Kozlowski)

- Link to v4: https://lore.kernel.org/all/20261119-sd_cadence_ddr50_v3-v4-0-95a94a0aaaf3@altera.com/
- Link to v3: https://lore.kernel.org/all/20261106-sd_cadence_ddr50_v3-v3-0-cb50afece614@altera.com/
- Link to v2: https://lore.kernel.org/all/cover.1791459448.git.tze.yee.ng@altera.com/
- Link to v1: https://lore.kernel.org/all/cover.1790074790.git.tze.yee.ng@altera.com/
---
To: Adrian Hunter <adrian.hunter@intel.com>
To: Tanmay Kathpalia <tanmay.kathpalia@altera.com>
To: Ulf Hansson <ulfh@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-mmc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Tze Yee Ng (3):
      mmc: sdhci-cadence: abort failed tuning command on SD6HC
      dt-bindings: mmc: cdns,sd6hc: add SD6HC DDR50 read-path tuning
      mmc: sdhci-cadence6: tune SD6HC DDR50/DDR52 read path

 .../devicetree/bindings/mmc/cdns,sd6hc.yaml        | 19 ++++++++
 drivers/mmc/host/sdhci-cadence-core.c              | 11 ++++-
 drivers/mmc/host/sdhci-cadence-phy-v6.c            | 51 +++++++++++++++++++++-
 3 files changed, 79 insertions(+), 2 deletions(-)
---
base-commit: 2febfc8acbf712439b6d30c99b108641d881fd75
change-id: 20261106-sd_cadence_ddr50_v3-35f970f31364

Best regards,
--  
Tze Yee Ng <tze.yee.ng@altera.com>

