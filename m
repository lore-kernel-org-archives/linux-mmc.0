Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282321;
	b=PBVDVKy3YURejAveCzr7M/7e1WxO96newSNvzx+po8u3cJOFr+WxBzlzggw5P0PYa4Vt
	 iPMdQLxS7m3IaCYm5J24Zum3Z4z6my5A/ZVGIXfmO6aYSV3a2iVWGfwHUVp0wgbtApMfN
	 2JOuzSFDtLUxKSZ35ZIek/ZUt7XFc6YoGGzw4bU23R0XRIJs3/aQpmSYrRDhDZOU0QVkc
	 /D43I+wGdjF7HfZjqH8EL3UuN+VszwXweb/V8hfqkxqOreAOd9CXlIaiN6DjfMM7ylo8G
	 /5ut29UzNx+fONDL/j5R1TlR12rzguzeAV4C0P1011IBYdNltx0/+E3xzaGXSo54mSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282321;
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
	bh=XDrjbDm5sr3BPoQVUes54jVre4c4QClOFEFrWd/y0sY=;
	b=MHn2EuSY9pZGUWEHuOj/6MISsFWUk+inF/Lmthdw7ruqM81i8h55h3vV6FyVRiyxvH5A
	 yF8kXJK3UGs0iuRkPNw9XFv7mCEatAFFNwDIsgrAah3okgS9Mvo0cNeTNX+qNsdZqgmuq
	 7RncFCPAmj1ASn48g/A7utPSCwSTKuLVptsIO6AH8btzktmjAqjGguUSlD6TbRcB46zmB
	 7OOU8sFP2QXc5cP+ixrvQVonN4f/BpOq1IwLNPXgkxfibjfWEAeOjxTuOxyG13qniMJvs
	 UnNKw2Hd3OAvG2V2E6BTGUK1U1IBo58ZkWdRm/A4xwwZrMCcspGtVC5IBm2ojZEt/Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ffCysXlv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6BC606A322;
	Thu,  3 Dec 2026 07:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA6BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ffCysXlv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796282320; x=1827818320;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=XDrjbDm5sr3BPoQVUes54jVre4c4QClOFEFrWd/y0sY=;
  b=ffCysXlvrayyh7eZGL9hqfuLjiMyneV2Y46HbqRBNq1hiN4eLUEYA8OI
   y8kP0FRG4Qgq0n/IE5e4f7XtnND7mEfNoRQaEVOzS9bdyhLJoTG0TrRvX
   B1bZPtys7Jd0s8HnbrWN85i5H4rtnCto/RlQeZy/kEDsIPlkM4bknhzef
   lUs9IzQ1quGJek6eVKw98DAlFlA0XSpItQaJFC5tgN+4ifegWyI1x63OP
   8s3uScxV0WLKxI90Gp4pW9W8tMbz+xO61dLCJookgormx8oZ0IT9MPqdD
   V7TXjeYn8waeVhtsG/6mnZ3B6x7Jnt8FQZdbGOBy3OL9820EBWG8qb3U2
   Q==;
X-CSE-ConnectionGUID: eBEa6LAhTGGWIUmCty690A==
X-CSE-MsgGUID: uxPfv1f0QCyk+AllGD3JNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5137109"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5137109"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:18:39 -0800
X-CSE-ConnectionGUID: Xtb6fqagTY+1Grw9r4rDaA==
X-CSE-MsgGUID: MaIRLs6oT1KJ7ghJH5LrZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14133238"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:18:36 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:18:33 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:18:33 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.15) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:18:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SB9WRnL6EtWbHVmkLQRD4cHEVnClACf2kNyQjIB1aBQjzflJpkFhsr8hiqO05XufBABIgR54R93xUMZK5jCumYcN2n5RXu5Pz1wTslekPIfMsXlAM8dJVom/I9R3Te7d6LNEqbLj1WPq4Aq/x0M8H2vD1Ju5KUI3bswvdNsmPG0z7Lrb/609hlTqp6ERbpyuFc2DPJBj5Pj4560U1WJjE9ojNL6o6bMfKrYfnO0BIWsesMCkjuHNnYQTA3fxrGVAsXAnZkbNLgDNUGNp6KKOTEfOX8LyJZ5MQHozFoxbVQXUxKWJMxTSwI/byQn+Nwz+NoSwUxKA2HZIaeM5MY5D5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XDrjbDm5sr3BPoQVUes54jVre4c4QClOFEFrWd/y0sY=;
 b=dWvAD62EhxlJi8l5dHZbm3BDMHKQC6JUckKa4ey7qgvr4PkqOIm0KlscO6AJQsZGSist+GpqzDrN5LxJPlNYAgWAMmksYegLwDCOATXlpwKj/h1R5+w9knj8hKQX2tCNDRcvTpFBkO9GgXlkhydO2ep9ylXsWLO1+fGVY+m6ytl5Ozm3zDYiwv7kB1Vt5B3NOIxFDTFWtanzOmzLQWpBUOuuq1DsPqI7Zr6qrENEJbXGCg3lqALUhc+MJ7hlBRgYHHu0HOZydFrgdN2TfX+bskBiNSIcxhyo9SmvNzW4Cv1OYq0odi4jfZS5mkj2YjFPUxWabCQvLaIo9GzGykwcpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by PH7PR11MB5958.namprd11.prod.outlook.com (2603:10b6:510:1e1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:18:25 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 07:18:25 +0000
Message-ID: <57ab3186-9886-485d-b742-b459f64d26d8@intel.com>
Date: Thu, 3 Dec 2026 09:18:20 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Suyuan Wang <shyckless@gmail.com>, <ulfh@kernel.org>
CC: <konrad.dybcio@oss.qualcomm.com>, <linux-arm-msm@vger.kernel.org>,
	<linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261127163447.238-1-shyckless@gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0043.eurprd04.prod.outlook.com
 (2603:10a6:10:234::18) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|PH7PR11MB5958:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ac5f1e3-1735-4bbd-2830-08df510d9ec2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|5023799004|22082099003|18002099003|261009223027099003|10067099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Rtb9p+X4ix9p3t7gNU42naEHqnHbQ/nYK+DXkTK8us0nMFVUMdh4pBvLfNTTsydNjNwEiwdE6jDY4cGxNig40KPmoKYxkVlTPuDxJ1mOLgXfTBPc7t7KIMYxDe9L2CjSvocCaq/oPquGehmEIbBvAAbFgf1lRrs321+v7w73ozCHeBxTn4nEcu1LnRbXHHysnofPLIyJdK/93K/sY9uN9iwo3POt8gnsUuiR2EMOlHJXQAp7evfQZaUAJS3M8aYBre3AfWDHcQaaiIWHvXsir0K6B4gMyI6f7bTqUWNyAXs8Gf21G9cJ1jFg27mpF0H/bA3T1GnSY3QubC+wqNvFg3v3DdOiSkBcq29ltggbPxCUEKHDNnq/vNUhSuijX+k9LDp/pByEvYOxdqo6zZA/U63VShExoqSsMLHHQr+okXQ1l79/WG/IQYHPxj4ekeTfwQ6C5r3QHxhTGVrPF2e0IqVMe+rW0tcojvzXZSuJvX3X2BC1iVTnDa+415hy6BLaQGIlvvntvSsMzFLNOIiujWlvpjyr4Neo4BVuKS1G0vdaqeBtN3tLQJF+8gycyQ9kdls+GclyZsINW//7yc9+jOo6R2xhdGbcACVZsIiGq1mAoHSSvhE8cOULZMzvIKPJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(5023799004)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDYxWlU2TDJac3pmZ0grL2puWXkwZU5kaHFadHNVTjVoYklIa3hDSmlEeUpz?=
 =?utf-8?B?aiszRVgwd09GbEpUaHg2dDN4cjRJYmpHZkdsNWN0MUM3em9FYlJuTEE3TzZM?=
 =?utf-8?B?bnp4T0lKdzNhL0VKWDRqWjZ5QWpUcDBmVHRFOXBhbmlDSGNrWDFkUzRqakNt?=
 =?utf-8?B?eXJ6NU1vMEl0WWtOVVFxQ3Fqdk42NnVTZGMzMTZPQVBkQ2ZNS1JCRDkwRUZz?=
 =?utf-8?B?U2dKTkxJOWNZbmJTd0VxRzdta1JQRHNKeUZEcHlWNExVcklDdGM0YjNWdmdm?=
 =?utf-8?B?MXM3OE5xWW5yOElTRlZWNzhrQ0krZ3ZxYlBaY3FpcW5ZN1djQStvd3pyZk52?=
 =?utf-8?B?UU05TDhKdWFSczlxakdNaVFwcVdLUjBMYkU0ZklIMm4vSmdZbWdGQ2dwU2s5?=
 =?utf-8?B?U1hzZXI0SlYydW85NW9JK2Q0T24rVytDRGF3ZnpaUGduOFBDK1FzOXFoeG5L?=
 =?utf-8?B?QkN3SXNqNFJEQmhBVG4zMEZRd1BGS3dDTnFwcnA1WHVUYk51Um5sUWpNbDAv?=
 =?utf-8?B?RU1qTjAzeXU1UmsrZ0JyenRqSlFJUDJabXRBNkxobEJlQUQ5Z2xpQjFMQytx?=
 =?utf-8?B?NW5nNHdHSkx6SEFRbnprZ1dWQkt5UFZMcDFNR2JxdVkzbzZocFZod2d0bHlx?=
 =?utf-8?B?ZFo5Yk5MQlVRSWJLRE1hUkEyNmNJdURBd2RoU29FWHRycnBtSzFXb1p0d1NL?=
 =?utf-8?B?UU1xOGdIbmVCbkkrV2UvVXpTdTROcDVHTTF2bmQzUnFxZ0xncFJCNEc5QWlv?=
 =?utf-8?B?R0k5N2RPcVhRcmFSM0kxMHYzUDY4c2FqRHNWamFCNUkya2llN3JHSUYxeGt4?=
 =?utf-8?B?MWdva3JYNmZQV1ZkSlMydVNOcGdYUXh6Z2NxWXdCbkw2VCtaUnZPanRVeXQ2?=
 =?utf-8?B?Zm1GcWRoSXNWL2ZCK0c0ZGpmaW1YaEJZeXFqa0toKzQ3c1Fxajh0dkxhVkR6?=
 =?utf-8?B?bG45Yjg5WHdqandZM3hVMm0rMWM0SDl4SWVJMnFJdmVKR203ZHdMWm5nMzgv?=
 =?utf-8?B?S09GZU9Tck5vUWEvdmJjcXdHc0t0bFR6NVN5azZvM0hKaFpsZTllUjQyQitT?=
 =?utf-8?B?NzRBbTZDT1owVjNIRTlWZVptNEQwUEEwell4dENRaHMxVitTSDV0bHNtZ013?=
 =?utf-8?B?K0FuU1FnSUJNVlU4Nnd5akRpYk9zdFkzbDhZbW42RHNmd0dudUcyLzJxOFFF?=
 =?utf-8?B?MW5RU3VuRXowc0VQdnBmanNOS0xDaG53bzVzYmFGNjJRR0FxZCtRWFZhTlFL?=
 =?utf-8?B?NDBoVU1VYjc4MEpvRXFDUk1rMXRLN044Nkg0RVJ5S2RLSDE5ZzNDanJ3TFI2?=
 =?utf-8?B?SVhBZ3h4L0ZOdzJ1a3dISWEwMlZHUkVKUCtVemJBamJJM1NzQVFIZXdUbisy?=
 =?utf-8?B?dzZXbGFiaUwvYmtFaEczdWs1ZUYweXFwYmRtQTFiTHFsd3FmRHVQVzdiaXQx?=
 =?utf-8?B?TUZWMTZ6L3F6cENzdW92ODN3SHRHc2xzR0FFVUpOM1NlZHcxM1c2TXcya3NI?=
 =?utf-8?B?K051MUpnQ1hrLzYreW1kM1RGeU5QTFVnazJYL3prYlcrdVJPaDdHK3ExSzhm?=
 =?utf-8?B?dklvR1dvajNLSzM2UEtxZyt6TVFhaStrQnZBYmNBVy9jWHA0dmMvMXpzMnFl?=
 =?utf-8?B?MnA1ZmUvdU5EQVdSZEVqM01QemFZbE10U0laM1Q4K3Q1akdJRm9LMXRxdDVu?=
 =?utf-8?B?ZzJMVWFscFRtb3k4QUs1ZnFGU1A0am9TeDZrQXlQNTRScmFYTDk5aE44YS9q?=
 =?utf-8?B?UzdtbEJxdE15R2RXM0drU1l1d1JLck9kcGxreHBtWXJjTWRjTitBODNvdnhS?=
 =?utf-8?B?b2RHenlDWnVSWXpqbkdiL0hvK1NSNkY0ZFJDdHBzMGMvNnZRRUFYUm5VT1Bp?=
 =?utf-8?B?bkhxdVF1TDk4Qy9JRUlHdExpVHhHVHRUdnJIOHV4MlgzdG5IZlNvRlJJWWVl?=
 =?utf-8?B?a0FNZVU0UWxMVnB3Y2hUR3pkZmJ3MERZOEh2S1k5R29VZC82dDdkcU8rNk5T?=
 =?utf-8?B?bFhnRGFZSFNPOEx0M284NUFaRFh0QmFYL2VEWGtldUNvaGdKNG96dHpheURD?=
 =?utf-8?B?YnpKbGZJa2FEOXNvM3IrSXRPdTJuazgwQzdOUzY4b0w2SXVFMUxCUkszWXJn?=
 =?utf-8?B?aEkvY0kzZEVwQWxVWm4vVnNtUEJwbVV6enE5c3EvRGtrc0JXTzhONHAzVlk0?=
 =?utf-8?B?cWVkYlg3OEo4cnp4ZDg5TjFwWG41YzVoM0xkdkY2ZGZlV2t6cmdoeGdObTZQ?=
 =?utf-8?B?ZUpBVW4yMUthVlVqb0pXdUlyNlVtYmdkblNnNzU4MjBrb2NhZTRsR0V3LzVC?=
 =?utf-8?B?UzFDMEREbWhiWU1vZkJHNUxxV3J1S3lPVVE1VVFuTlpkRFVPMjBNL3A5NEFp?=
 =?utf-8?Q?vXcgD9uPrZ69fAwg=3D?=
X-Exchange-RoutingPolicyChecked: ARO+HN5jelNCfb05c097Y1U1oCpD/4wukCrUPCXa5dbppt3OvRo20RO65sVW0MHs8utbhbWgx54MxMg3Oj2QpVkKm7jzJhR/cPg0gTYzqZPSQ/+65luVUUaeLmDnJgMNk1zUVW8XKPlI9V2+sGa95kO4QuBXRYzKs1mfXENAZrU+y5QJ4M0rHXGAp2ryIUlxpo7AyAzY0NzkOteTqODXgNO73hlnm9Pbq+Qm3I1d8vNhHoo4lBaIL0XJW9jzxeALJs2tLcviyv/wN3YKZJMW9ndZENoReTFlRKefvCIBKC3AzP6vE1rMun6DeQId5itq2s/tU0h4d5OIdpRiAPo55g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ac5f1e3-1735-4bbd-2830-08df510d9ec2
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:18:25.3571
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DJ1K6i0qFxkKbulvHdlq5+699cEgoMwHyPAzjxhwCzzjPrCjOSmOXJxZF4FO3w1jApYjAWrCA7I377tSNyDNoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5958
X-OriginatorOrg: intel.com

On 27/11/2026 18:34, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
> 
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
> 
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
> Compile tested on arm64 (W=1, sparse). I don't have the hardware.
> 
> sdhci_msm_runtime_suspend() also drops the vote before disabling the
> clocks. I left it alone to keep this fix small, and can send a separate
> patch for it if you want.
> 
> Changes in v2:
> - Disable the clocks before dropping the OPP vote, and drop it with
>   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
>   touch the clock, and calling it first left the clock running without
>   the vote (Konrad)
> - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed6569f@gmail.com
> ---
>  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba4..967843a30 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct device *dev)
>  	if (msm_host->restore_dll_config && msm_host->clk_rate) {
>  		ret = sdhci_msm_restore_sdr_dll_config(host);
>  		if (ret)
> -			return ret;
> +			goto err_disable_clks;
>  	}
>  
>  	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
>  
>  	ret = sdhci_msm_ice_resume(msm_host);
>  	if (ret)
> -		return ret;
> +		goto err_disable_clks;
>  
>  	spin_lock_irqsave(&host->lock, flags);
>  	host->runtime_suspended = false;
>  	spin_unlock_irqrestore(&host->lock, flags);
>  
>  	return ret;
> +
> +err_disable_clks:
> +	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> +				   msm_host->bulk_clks);
> +	/* Only drop the performance vote once the clocks are off. */
> +	dev_pm_opp_set_opp(dev, NULL);
> +	return ret;
>  }
>  
>  static int sdhci_msm_restore(struct device *dev)

