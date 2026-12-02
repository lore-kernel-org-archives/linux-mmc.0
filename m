Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796215214;
	b=40lXrpAFeZ1dTnmOaCJz9tw8P/hXW54szCN+AAJH5rDujoG4vA4hJliiNvrfXRxNR64J
	 TuFZ6cN3F/zlmy38+C1Sly8TFKUnJ40i+N3GOj+c2M243AopIeTHMFvXTT863/B9PlM60
	 ZEdLaEw9SmSEaiB97MfW5IMI5RMUFhWikiad4z58FjtedmGaOY7aLdtRLljIK6fC8H35l
	 0uiBY1No8Sc4R8Np5WZApTW4g6G2zm3dwOLsTVJj1MA2ooyrNSEQXeoqCUo4LtRBrovAz
	 uCRxU7nQ0BsOK32hF15mjfrLxLXX5nPz/rZQ++8pUgOQvW76cUmXFm9P/Grov4mIVhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215214;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=6+dXYeuF1PL69qVnlMU3L8wiNavMnwNCJqsIWAuXxKQ=;
	b=NysX2uhiVSWdYcICx9fKSp3esvYol+ItzFHxLz8WN5WwVyCv5YBXHa1r/v9eQLLJjI5l
	 GJracOjqhyNFrYTXXQ7LIQZTt1Rb6ordbrODXPe/Yw2k4eTtYxbngjE/GiO9QT1Y5yvfR
	 nLKZgi+r2VjhXK+RC0PW6EjdiFIPFf9RKqRoSq4uB5YWNaRimSOBaX9xkizJKiyirA9vc
	 iDmwMDVlG0PqSW0HYi63CIYAv+W6oD7zsdxFjeX170SOTlWkhgy4HcUaO836+98S01Gtw
	 iV8FaAwnBKqL0ArKCZFyKtWx8npiWTZcf0tS0uugZasZ9FGcqkb0uF6C4Lc0yyaaOiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MrViAZV9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A08606A323
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 12:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A08606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MrViAZV9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796215213; x=1827751213;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6+dXYeuF1PL69qVnlMU3L8wiNavMnwNCJqsIWAuXxKQ=;
  b=MrViAZV9OlFK66RsTkfB/Inzdfy/w2jZzG5h/BDVU0ykRCxQpMhJSMdN
   mMGXU401I0pLt1ehLzW7G8CLW2TMEYJb2CefUH7XJuHJycbaR2u+grAEp
   bZP1azmJ5eUT/Zu8Cs8TQOAOxvhP2Oxv/xvR6FekTV7Dy/htQps8qEBSL
   QwP2ucQL9H8klH80phEe6p68/mJj3pkDXsQyhJ375jj6/bduPYU/4XF/+
   mDtfOVV8ol6b1IZHzj4gHpQ4Z/Zjflp8jdPj3c1qYPPRvxxGTR1VXWWwR
   ekHzadU5yc25yhTF0OsCACp5mN7Whr5Upg7YUPW3Xuy/Wu+eC6xpCeMlb
   w==;
X-CSE-ConnectionGUID: N2pR2uHBQmS1Cb7s986dgQ==
X-CSE-MsgGUID: Hy+TsYYWRCWNSoPFMG66pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5208926"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5208926"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:40:12 -0800
X-CSE-ConnectionGUID: JfFYUXuzTkCww1A04Ic89Q==
X-CSE-MsgGUID: aEqaLIZ3RZaRsOz2HL/SlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="14035562"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:40:12 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 04:40:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 04:40:11 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 04:40:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eck3l4SvWvwzxzHk3PQQWS3MYgZHnc3+B+mYbg40KvR6XI6AEugIZ1eiCgR7JC8rIADxGO4Q3KsPiYbKgQQ0xXSa26QkaN/t4/GAzbFfVDA3NulX3b8sJNoVe80oMnFVQBcCnGdfkaw3KNrRI8pb94QRJpCJenBG8MLkHVi9lrd1jg9qKshzi64ogrgcL7/dD5mF1HfXGJtj2qwznT0Ngk2oj1thZ3s+esg3CGQHoBSfgcXk02pt0MBdXSlQkz2K/BzhUC438unqNafn0U4HmYJBea0r8oVh1mTGSO49X0s4NKXjkzY4sK76kWQIBzVtzRfsi/93UkVuJeaLpqghsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6+dXYeuF1PL69qVnlMU3L8wiNavMnwNCJqsIWAuXxKQ=;
 b=KVM4SRNr3QVrmFtGMRLHlIB5wcXFwSHQ+4Ktj+pBv6IRfjcYd4oKHA9V30QXCiJ4unjojuFiDe2pp5g+/Nvdm6tt1GD7KyZ0ijgWZa2CdSn2T/lBWO6kuu8J3yucZ01J4HMeRtLBeyVo2+BxENZkpLxY4QCB5MZm0JA4xF7PMAr92RjxUPz816fWh7PpVkKNUynYm2+FBO1gyFiUYYUtyZpePLxlPxbUwXxKIrNSossDXDaCxMf7pHz8Wgv3W5Bikn7vClUBF7jCwlZMV4XeeHvtBhIF9pH9Kzy9GVOn2i8gw6KtWBr/7HirWrC9E/Rbo1m9sdSHceMJc8+QgbUyEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM4PR11MB8091.namprd11.prod.outlook.com (2603:10b6:8:182::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:40:09 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 12:40:09 +0000
Message-ID: <4d527a75-0809-4d41-a26b-086a6343a3e7@intel.com>
Date: Wed, 2 Dec 2026 14:40:03 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] mmc: sdhci-s3c: runtime-resume host before system
 suspend
To: Samuel Wu <wusamuel@google.com>, Ulf Hansson <ulfh@kernel.org>, "Jaehoon
 Chung" <jh80.chung@samsung.com>, Shawn Lin <shawn.lin@rock-chips.com>, "Ben
 Dooks" <ben-linux@fluff.org>
CC: <kernel-team@android.com>, <linux-mmc@vger.kernel.org>
References: <20261124182911.3886897-5-wusamuel@google.com>
 <20261124182911.3886897-6-wusamuel@google.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261124182911.3886897-6-wusamuel@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0180.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::35) To DS0PR11MB7215.namprd11.prod.outlook.com
 (2603:10b6:8:13a::13)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM4PR11MB8091:EE_
X-MS-Office365-Filtering-Correlation-Id: de51e346-130d-4ef0-f410-08df50716640
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1aMYjQOnKVgPg94Bm7OPeVUvo0aYQWIbc+Ulh8VqgYUPZAB6sQi1o57rTg8/79v0hDeMojxa/I78PHM5T4+16YK3aLEttp12BTiL7MZaG52CnHiUeqUkSVPowXJQOQBlHjIT830GBBmjr6/2g414aY4ERSUOMsDHHX1no+HwExGSaLteq1FwaPbcN+/MhBgLhZV1binDRy7I6mg3igG/4pQWCVd2FYmGW23t8/To0F1eENlXgagEtNtyw1kFnFA0ENGDPK4ODW3RnhRvULoMZql1WKn9CG3ENZw4QsHbpjlPFWy5Jx+U7alCERu/xdBdKLunWiN2trhwfhtwKwAMyaiWN/PoE692HWWoSkrC1yfNMfraBmbA5A+4oV1nNw3jccbROt7FMbliMUpVvUE4iwoRePMm6wUacTYSFDVzXeoNFq81BSmXgs77lR/WHt63wzv3XtJrBskIo/S1K3FZ+cBH4l/AFS5IeRVR/JqREpNwZ1e5+A/WLBodtCP14Gk3+DQ/pIJdgZr9Ev6yqrd2/eQcltTDProZq5uOysNXgyz3Eb1aavY4DeKOmJrcdkDu4ZzJt+41ctf6dLrkpcThUWnms7hHzw9bcVGtMJuFKJHSuuwWIgOleXpII3DRIUfXPcAkKFM+fleQ/OeNrl9zMO5BF5xbdsPh83Sa1wCugQs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2RPbzRnTy84ckRmdmNJb3VJTlRRV3pwL2t5QjBoRi90YXVDZ0tFb3pSQlY0?=
 =?utf-8?B?aVhqZXk1bGViSlY1WVRGdE1KNTB6eklUeVNoQU50dFN5bzhUWnJkb2ZBZkVM?=
 =?utf-8?B?ZTBLRFB5M21OOUlSV1NkU1VxMHJBaFR0Um4vTEJPSDJadG5ueU8zeXMxMGhH?=
 =?utf-8?B?Y0NLb3p4MGpYRUlvUmVFRlJOR2FVRmx0MDgyb2FsSzZnNTVaMmU2ZFByb0JS?=
 =?utf-8?B?ZjMyMHpIaVhINTllQ3EvR2lSMnN4K0Q3RDB4aHVHZjB6NmVBL3NQV2xYWXgx?=
 =?utf-8?B?bXk3cCs0ek9NNkJ4OGRRNExEQ2JoNEs0MVhuVXdQSnB2ZzZaREdFeElXTCtQ?=
 =?utf-8?B?R2VUNGlmTklIMlJLcVpoRjRJQjM5YXl6Y2p3NHlKbDlTeVlmRjVWWnJBMFp2?=
 =?utf-8?B?TnU5S0tXQ1crNGFLVlM5SHNSVzRWN3ZvcTZMVVNGV2I5VHNsbWQ2MENTY0pI?=
 =?utf-8?B?L3lEc3VsK2JhUU1DR2ZQbVRjZ0ZoYnVnbGpULzRYR1BFaWRYYzJ5TUsvT29U?=
 =?utf-8?B?ams2cHlrVjlvQVpHbk9paWd5MzlocmpuaXBKYlRGZmJ1cGRTNWw4U1BuU3Z2?=
 =?utf-8?B?dUJrWGVtWXg0anFyVVJ1TWJxZHI0U1Z1TkFHTVd4ZVp4QTFac0dZZ2NrcHZK?=
 =?utf-8?B?azBpYXF5Vy93OFhwK2FZTTJNMGJwNTA1Q0grYjY0OTRta25NQUkyMUVzcGhh?=
 =?utf-8?B?ZWZ2YmtHTnpMZ3dEeG03ZE1VNG02ZzlIMksxZlRJUzhDeG5YMThOMVgyYy9I?=
 =?utf-8?B?bjlra3A3VnNVaU8yTU1LSjdPU3FNTHRoYVNJME9ibFNDRDNXaGRocDVDU25J?=
 =?utf-8?B?dVBRMTZYWWwrbFdHT21yUDZaUUthVXRIKzhWbGpTMDdLZXdXbHJhd09FY1k0?=
 =?utf-8?B?TVJTYXlKbWd0NHdNZUlUU3JnT3hvTFV0UC9qYXdnTm1yclpQYkx1SEpPUE1P?=
 =?utf-8?B?SEN0M1FmUGNkMXVwbStOWVR6Um45Y09aK0gyQmZ0djJsdGFBZklkOStwSVZP?=
 =?utf-8?B?SU5ONC9pTXV6MnBmbmZ5bFBkdWtRSFJUN2xocEVYT0tFUElSMUwxK3lVSHND?=
 =?utf-8?B?MFdlRGdTQ0NraWJKQWNodDZKYWV5cllBVkV1TmxPanZiS3A3ZUR5b1hDYmRm?=
 =?utf-8?B?UWJzNmZDWmFpWk9od0VmZGdEZk9POE9SN0RTcHVPUVJDQkRmVDlJNVV1ZnhB?=
 =?utf-8?B?WHF1OFoydE1WZmdUK2U3eXlISWpLa0I2Ri9jUzdOS3FEY3pqN24zbkhmSzA0?=
 =?utf-8?B?K2I0ZVlXQ2tQc1hyYXBqcXpZSHhLeW9WckNMNmRuRGxPMUhlSnYwQlMwUEFD?=
 =?utf-8?B?Nk5SRnJpV0pEWmgrRkE5bWQxYk5WdFZoUTljS3FQVkZHU2VrS0FTR3ZSeGZw?=
 =?utf-8?B?OGxDakxMWVVlV1lsYXcxQk5Jc0Z0OWNrUHpnTzN0a3JaVEFTdWM4RFZoVlFy?=
 =?utf-8?B?NjViSGRjeUxpa21lZWxGMldrVGJQYzlqWmw2Q2I4eGE5N1JHNUdTM3RzNldG?=
 =?utf-8?B?WE9qY3hpcy9zUVJHL0lnTy9JNUtNd0FqejNCbXhQVmFHVzNFNGtNL1ZLNUxM?=
 =?utf-8?B?VGxEUGhDTy9OYW1ZTDA1MW1LeWlDWGh0YXVPVEV6QktKZHIwYWRRZkhnNmRZ?=
 =?utf-8?B?UkpJYXh3YVIyYTNGWnVLc0lodFpHSUZ0RVR3anRXdXJyajFYNVMvanQ3UnQ2?=
 =?utf-8?B?V2hRN1NUbXJQV3Bhbko5Q3VGckJhZzIrdThWZEFUZDVja1ZGTlYraXlySEJa?=
 =?utf-8?B?eFR1VWVVb0J0b0lpLzBiSVZtQU4xOTZTWU5YTlhBU3RYZ1o1RlZ3R1pnT1Zh?=
 =?utf-8?B?Um11eEVlTytLNnA5clMwOGRzQ2RaQlFyMldmNjNIZ3pHM0xIdDAvWmlCYU1L?=
 =?utf-8?B?cm43SWpIbytXR2tYdnhiYWNVc3BFTWpwSW5OLzZ6UUJWN1RzVDJFenZWdFd0?=
 =?utf-8?B?NGdTN0JndTZmK2hQMTZvVUlNK0ZVcHB0TytyRnd0Sms4L01xWHEwd05BamVI?=
 =?utf-8?B?VWhmMC9EYmdQTWJuK21HQ3c5UGh2clhPVnFHSTE5Q3NNWEZiTCs4ZkxONTJK?=
 =?utf-8?B?bU42WjBocmFUZVhQTE1ETGs1dTNZUS9SRjg2bGVMNHVaNnRzb2RyQ0hKTith?=
 =?utf-8?B?TWYxbDErOWlkUlA3ZmI1UmprcjltbXlyQmxCcnZLTXdhbmN6cWxYV0FLRUtJ?=
 =?utf-8?B?cTcyajRIdWdHU09zZ0xnTU1wL1NHVXBsSVlQYjQyb1ovYTljRlVSelZZaGhy?=
 =?utf-8?B?THVWTVNSdms5N0tlNWMzK2FkUjVPM3U4VUhWeGNnMVVqekpBdjBWSEVNYUZW?=
 =?utf-8?B?VjdIL0VpM0d1dFJ0VWlHNEN0VnMrQUtuSUdQYnFDWTZEKzBvZUtrUnd0RFR3?=
 =?utf-8?Q?3SGqicn8vlfiHGYw=3D?=
X-Exchange-RoutingPolicyChecked: HCHiar2nsrKH9NCA0n99ilfr7CURQXp+EeOcHQvlC3ocXvaIvoWU598BoDRxdGWp3tDGYF3qIfuGFKXlVnvT0DUDwejH3vMidFcVkUMHBF4tDO5MQAF1EkgndIy1g/8rXz3iKpZZHs0O3P2NP/HkQd8icqaHd9ui30EOBzSRmMreVAnpdkcyLE11Tl2dhlGTGuZnO/L7VbyIJw9BWsCYNAPbJ9t9oOUBK/M/nS6kfodblxvCAS89n5BIyeyp7m/EWwJRenj74VJ1apiT0WbF45bxPkzrtz16fTkTRtEiklFNVrJFwDXovIvzzl2cd0EiRVkzsCW66ywwseDZaaL+sg==
X-MS-Exchange-CrossTenant-Network-Message-Id: de51e346-130d-4ef0-f410-08df50716640
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7215.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:40:09.7092
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QMEfq+X5bZdqO4rYYWBvIzMKftPO62zFqEDWzGobv8qls+hQqCAJbuneheJ1z3QcOw2GsknoEyoEbaGFTC5uXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8091
X-OriginatorOrg: intel.com

On 24/11/2026 20:29, Samuel Wu wrote:
> sdhci_s3c_suspend() calls sdhci_suspend_host() directly without ensuring
> the controller is runtime-resumed. If the host is already
> runtime-suspended, SDHCI registers are accessed with clocks off.
> 
> Call pm_runtime_resume() prior to accessing host registers.
> 
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Should really have a fixes tag.  Otherwise:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-s3c.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/mmc/host/sdhci-s3c.c b/drivers/mmc/host/sdhci-s3c.c
> index ca6120adb21e..379961c62917 100644
> --- a/drivers/mmc/host/sdhci-s3c.c
> +++ b/drivers/mmc/host/sdhci-s3c.c
> @@ -685,6 +685,8 @@ static int sdhci_s3c_suspend(struct device *dev)
>  {
>  	struct sdhci_host *host = dev_get_drvdata(dev);
>  
> +	pm_runtime_resume(dev);
> +
>  	if (host->tuning_mode != SDHCI_TUNING_MODE_3)
>  		mmc_retune_needed(host->mmc);
>  

