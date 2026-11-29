Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795948672;
	b=sP7hZ5zPIgdjd3+n0slcMihZjhK4wjhZjYe/BHqI7PgIjW+RQdgI1T1owlAAZA88vcqR
	 BPvZi4hzHBaCc3nCfqxquXRqtRxaPOLDb1XcmGJBn63CMU0gIh1r4FTr7+X2q3Qc3d8Hj
	 xHUWYPcDD3/rlY6r3ivPQf+TIYRZIMdXBrm6gP6twtNv7U23mb5ZlMMQyJ/bCJ1TB0DYC
	 QBp/HLR00TxqqtC+Ysk2YLm4qCxbWqYKNBGtXH2P22603GpeEUZoP4nhB1rRvaNZlZEMe
	 B7Q+lGi3YWSf/qSEwAM4KO+6MYteQJoislXDIdunbwLYwez0PYvifGYMlxT80RtP89g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948672;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
	 CC:References:Content-Language:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=EumhD85rPVKf/RzmF8ezBLdrLRIz74nI+NQb3hmvqag=;
	b=07vZ50ZvEcE6WfaU0gsu1U9813X7rZrLEQP8wxJ9XY8aVEXPklsHVpAO2U7XsgBQydWE
	 TZUDZLvAlNecjaBvxe0EJ863hQ8d6wQ61/vTZdAkYkrCtcX38I3JOqdKtcv8bFp0w+SmN
	 4U3X4z9lrNQh6vJUCrwHeftcDriCV17wvcuT685LPEN01c9bmbQVlcu2cEjRYBabKPYom
	 61dwhfnP6JB3ICMgGTZjVmm/lZxCYrGiY99Gu9FvDVgN2VDqbvGe5d5AjwCpqhlx+/YDm
	 6cGF9//isAew27ENhx+EjHQokpSPRDgHlEjzBv3dugjBfl6GlsKfxHcGWF8ww9o6clA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsRwdPxh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3028606A31C;
	Sun, 29 Nov 2026 10:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3028606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsRwdPxh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795948671; x=1827484671;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=U92pCpDxHsJMK+ZqncN72GRZoAve43Bj5NB6yI6rz/E=;
  b=bsRwdPxhgip6RtjmrYz1HdC6455PGuAxweGDlmMwobNa6cLV8sqPtHJs
   fs5oFB1RQAWxZL/km7sdfxU+8aHm5Our8Gz63P3D3HDZoKqyeR+x4AI6U
   NYSZW3fh14OTb25oEIP4b9mfgwDmk1TUWHWpXw/K00S/qj07Z3wcx/cYE
   OzGh+YtNXChxpeSZGd8I4WkZOa3/R1XS4CAxEh36tu18IvzvNIUDkVZ44
   PE2SFg2umUJKGjlVALSK3RJPYXhv+PGtLfwZTq0jp9ML9ET/XdDrsnLXM
   bPrZSlKSdwA9qJdGaAt61GRE8Vz3Lb4Mcrm8k5HpTBYv5o+GMjsQsTaHK
   g==;
X-CSE-ConnectionGUID: r7TG4gdNQKeiPTKToJbRrA==
X-CSE-MsgGUID: tfW5zV24QPyaZagJUc+mDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4699768"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4699768"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 02:37:50 -0800
X-CSE-ConnectionGUID: Dz1dsaoeQsqFRU4svBl2nw==
X-CSE-MsgGUID: 1Yn8EzljRdOeDdtgvJ/SnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12954475"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 02:37:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 02:37:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 02:37:46 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 02:37:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sumnsoV/579zgpJvE0QlioQb4HMT3zp7WcAjMquU0RMZ7X3UQUy/aJikwegYc54rAGN1SGpbGRx650jm8d4RHcuGw3pNZXJVab7TtVk1Wk88FBjA4jlbQK5ekLe/MrAfJjel+j+ggD109cUBO8G7WCWDFAmKG0/jHDRBoNvjavggunAMH3JqUsjbi8E9n6edfz4xpTJDDKUVRdlP8I50FsNLC/XiD4g22iPkYzTuetBZrSoa5T9DJTkcuLK60Ak63Cw1fEgHGKxh+B9liuJ/T7xEOO8U81MN+p3dz7VQu9Xi9ef46099REp0iyxvXhS4Wazn4oCwXKZUKM1QZTzmeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EumhD85rPVKf/RzmF8ezBLdrLRIz74nI+NQb3hmvqag=;
 b=YTOlIPGto2a76ak8CHaDdJwNrfY4O/W1SfOG+z4QfQq11Eh6aagFxo9YziTH4E7mjcOs/Q+DjTajzCI4Hs0ZW9u7HhROJVkFs+laD58NSXGrEf38l4DZo28pSAIc7CRF8VUYhME6BZYxOiwsppT8OYFLpLlZ1Sf6RORcnutRMyHIFkhDRRUPwI/PNywg8CqkG0aJqC6lgTSojJFsnqH4kGPWI5GKKicNJI4pyKgLOf0RP2j8/VD+YUfSvipFhyOWLSikuTexOGXHe8djOxX10VDxR0oSxF3RbrI355PrnAqfc1b0EtRN4q6/1KfW4034kXLkgKezLXX8QFHGfCPYaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MW5PR11MB5786.namprd11.prod.outlook.com (2603:10b6:303:191::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sun, 29 Nov
 2026 10:37:43 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 10:37:43 +0000
Message-ID: <f1972993-78f2-4bdf-a5eb-9cf288887eb8@intel.com>
Date: Sun, 29 Nov 2026 12:37:33 +0200
User-Agent: Mozilla Thunderbird
From: Adrian Hunter <adrian.hunter@intel.com>
Subject: Re: [PATCH 20/25] mmc: sdhci-of-dwcmshc: add MT2824 support
To: =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>, Paul Walmsley
	<pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
	<aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Philipp Zabel
	<p.zabel@pengutronix.de>, Sebastian Reichel <sre@kernel.org>, Vinod Koul
	<vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, Conor Dooley <conor@kernel.org>, "Jonathan
 Cameron" <jic23@kernel.org>, Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>, Samuel Holland <samuel.holland@sifive.com>,
	Ben Zong-You Xie <ben717@andestech.com>, Daniel Lezcano
	<daniel.lezcano@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Jisheng Zhang
	<jszhang@kernel.org>, CL Wang <cl634@andestech.com>, Mark Brown
	<broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Wim
 Van Sebroeck" <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
	Minas Harutyunyan <hminas@synopsys.com>
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?B?UmFuZG9scGggU2hlbmctS2FpIExpbijmnpfogZblh7Ep?=
	<randolph@andestech.com>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
	<linux-pm@vger.kernel.org>, <linux-phy@lists.infradead.org>, Paul Walmsley
	<paul.walmsley@sifive.com>, <linux-mmc@vger.kernel.org>,
	<linux-spi@vger.kernel.org>, <linux-usb@vger.kernel.org>,
	<linux-watchdog@vger.kernel.org>
References: <20261106-mt2824-v1-0-86087eaf5af4@bootlin.com>
 <20261106-mt2824-v1-20-86087eaf5af4@bootlin.com>
Content-Language: en-US
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261106-mt2824-v1-20-86087eaf5af4@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7P195CA0025.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:54d::30) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MW5PR11MB5786:EE_
X-MS-Office365-Filtering-Correlation-Id: 38934182-3f42-4156-25d6-08df4e04ccaf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|366016|921020|56012099006|11063799006|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|10067099003|261009220027099003|261009221227099003|261009223327099003|18002099003|261009221727099003|22082099003|6133799003|4143699003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: 7kkdWkCDGHTy0VV2MuWsjEZhtpEohdZiQU8hmWLxoAsqsgPYlcBKQKOQ0//mbBHodY6tbKJPQyaCn1OFcCQkmY6bOcUgdCKLAY6nQFh+6RZ+M2AV4VL9Pb/OaK58+ks5mwI6r533v4q3dgkUlXeNITuzG16YKJifwhWoHvjCR5CJn1KqPWtKRBNYUEQ3TgD4FBxo5wUiEcha3W4P0OjRwFxfolUS4jLPTqHakFTxUJ8PH76biLJSmYoZFO7qIxCxX5aq9XYyFZ+DG48yZKiqdFOx5gmteicCfWQmamiK51R+mGz7JBur59WW+e+y0Ybqc/FmMJqeCcdBeApKKiN0LXAFtTB8xFv5ebNzHHqnrpmrAtJQviVmgCIqIHC8+dUCrCiQVb4GUE9kFbYcwCf6cV/w7k14HH45rFuTe1Sagj5Ey80KnwQ19VKryeJcvDD0gxIC1VDhu1wr2gx5vuFGhux013peKCPV9FCPX0PLmvwByMwfnJddhvYFMDU0o9raHMLHogBPHOEAezS5u7GxgTFw3QYMW7hp5JuvEa2otw1dE36Wn2luET0tCQKVpb2pDq5vj0FW/mTcnDmBB/5CJKc9PKh0k/wQbG/8AbPEiOgeF8Huxx501oTrVezRSBIdUikMBJs/HRMNNdgCjQcaQwG4/ov+K2LP6azT/x6IrxyIBdvhMqWRTEQJesUncgNNvPMW5aT7XHttlG5ZMgqN/g==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(366016)(921020)(56012099006)(11063799006)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(10067099003)(261009220027099003)(261009221227099003)(261009223327099003)(18002099003)(261009221727099003)(22082099003)(6133799003)(4143699003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUpNQnUxZWl0QzZoL0Q5ZWZpM2syMk9iWlNTTVpEbDZYeWVwejBPRXZrMUtC?=
 =?utf-8?B?Y1BKKzgxMGhiakkxT3hvdGtWRUZ0d2xtQ0Vqd1FkT0M2ak81dVAxdU5GN3Bn?=
 =?utf-8?B?U0E4SnA4aHR5bzUzR053M0VoSmZXK3Z4WXlNM3BWYTZCcmZ1R014K0FrUHRx?=
 =?utf-8?B?SHdCMkpFeVdrclVncjh4dTFXdUNJaFdORitDTzc4eDhQMkV3T0NNdUIzYzVy?=
 =?utf-8?B?dTY5NGFlTy9Qdm9HL080K3JFbkZnQlVPRE01cDZoa3VtYTA3MmJYbzd5cGVD?=
 =?utf-8?B?bVVOVHdXelEwUVd4MWNWeSt5THh0RDNPSkZqbVlkbW9wWElFUVBxbWZhdVpt?=
 =?utf-8?B?eGdvU1M1OUM0UCthR3dLZ1NRejN4MUk2NCszQTVXWFpUdXhhbDlZVHVrQTR1?=
 =?utf-8?B?SWU4WW5ydkVDYVNFWlZoalZVUWExbUpKRVh6Qzk5VERBWC9iallMTnFiL1p3?=
 =?utf-8?B?VDF6S2FQc2xZTS9Qd0lHSmpQdlVyeU5IRVNoUnBJQzVCRkJDc0haZnRoaFhU?=
 =?utf-8?B?QWhXSDRLdEdSeXFSMDJCZ3RTR0hDZjk1SUpnTzErTDdadlZYbUJ3SVg1cUtK?=
 =?utf-8?B?Y3A3MTB0blFRRFBpUUQzMUhjUkNxTUVBbitRekNkVmxHcW51ZzFFZC9QTWl1?=
 =?utf-8?B?WVBVejJQUW05YlduRi9wUlU4aDBSaGp1SC9CenVwb2pxMEZ6cEtRZWdQVE91?=
 =?utf-8?B?QzFuN01WN3dVV0N2c3dpRzUyU0EvbXlJZFd5QXpBelhTZWU3eWgxeUgyMnRr?=
 =?utf-8?B?T085akg4TkRCbDVjRTh5aW5XSjlGSGV4ZXZQdXZncEtUcEpWZnY5YkY1R0t6?=
 =?utf-8?B?dlI0Y2hIZXdRM1greXBWZ1RFK3JqdFZPWEZORDZZbjRoeUQ1RnpWMmZUdjhk?=
 =?utf-8?B?Mm83RTBHYnYxdzlQQ3VEbjJWbXRJbHkwajA3b1ZUZm10WnRqUzVseDUrVVV0?=
 =?utf-8?B?Wno2d3hvRjJwbXQ4NUxOOCsyYTdJVDBBbFpJa2s0ZHNXWHdjZ0NYeUZjR0d0?=
 =?utf-8?B?azF0WlZ1am1kTmNzcW12dWNmVVVZaFM3eUthb0h4U0x2ZkFESmFULytPamVy?=
 =?utf-8?B?MlVRdjF2VWpTZW5MNk1icWV0K3IrN3JRZkNDVVNwNTlzUkdDSTZJa2kxY3g1?=
 =?utf-8?B?UEo3amxJWkkzWlpEZGFSb3FSQThyN0U4SFdBb3dUcjhiM05GTnJaVCsxUEE5?=
 =?utf-8?B?b0Nkb0Q0ZjBVZWhKQ1FWeGM3amZiRnByT3lBNTlZTSswZVVFeUMwVHFiZkFU?=
 =?utf-8?B?Q3hOTXVRd1VMOGxOcWxFeU5YMDU3Z0xDVGpXcmYyblFsdFBYd0lGWkttZW51?=
 =?utf-8?B?U2ZTV1VaaldpUlVlUDVpT1ZaVHMwSDJmRTlKZmtmYnorMm5INnVra2NWOXhM?=
 =?utf-8?B?d2lIaW8rVVgrbGxkblY0d1BhQ3ZhTG1zTGMvZ1pibEJrdFhzK2F3UTFXSVZR?=
 =?utf-8?B?dFlwa2dlRlIvWmZyaVJuRzJzdXpnRWkxaDBhRHhvcWYrNHoyejJhZVorbU9G?=
 =?utf-8?B?bVJsVURBZ2kvNHh4clVmL0s2SE5MRUMvNmhqTzV4cS8wUEtLRXNDT2hJVWtE?=
 =?utf-8?B?RzE0d2t0MTg0ais4Z3RDSjM0TC8yc05LVEZ4NFJCOHVFanBzSWN3amx3UVRQ?=
 =?utf-8?B?ZzB0cnJvd0xZTGVSQjJhTmxaNnNLTkR4c1BuUVpiRDdaM2NiWDgrRTdjVGxs?=
 =?utf-8?B?Z3BZM3hNTlhBd0xFT0xiMXJNV0p1ZG0yRGhGeFhJNndiOWo0N0ZZeHpXRG9h?=
 =?utf-8?B?OWU0aFUxK0gvVHlaenJhMDMyN2JPLy9mcWRiY0VMa1JuZktTT25XeTVOY1dZ?=
 =?utf-8?B?a3psL1BIVkhjY1FScHBwYmkyb3BzOEhiUkhvRzUxa3NVbTNndUlZWWM1SGZB?=
 =?utf-8?B?UUtmTmx0RXNlbWt1eEZ6NkxjMFp3K0JMRFpNNVFkcm8rQ2x4MzZYV2M0clVz?=
 =?utf-8?B?c1l5bEt4eWVnbmhyT0g5NVUxSGdIRkp4eklMU2FYMTBTa1JWM3kwWUxmQnJ2?=
 =?utf-8?B?b2EwVm5PU0xnQi83NnJCKzJEK0ZCa0l5TTEwVmdNWmphQXlZUEdOWHBFQ1NU?=
 =?utf-8?B?YXlHQzBmME1oUGxrSStSbFpnUVpNbkp5bUQ0U1ZrcHZsakpkVVF1TzR0Mkhv?=
 =?utf-8?B?MWFXZTZBSExWdzNIUFdydXZsamt4bWt5R2RvNzkySlQrd0kxdmxQL0IrUHZo?=
 =?utf-8?B?c1FyRHBVUWdXL3dlcVd2K0hwQWo2bnFDU3J3bU1JUWc5TlVlb01xNE53ZGhw?=
 =?utf-8?B?cUg3TkN4TTZ4b2RGR1dZUlVZN09MOWR0ZTFNZytXbStCYUcwUXJ5czJqczcr?=
 =?utf-8?B?NlFqaEp0UEowN1VYTHErbllFT3dhVlRTa0hlN1NxVGxIK3ZYQjJZRXJ5dTFt?=
 =?utf-8?Q?AFt13nTBflGXBH+M=3D?=
X-Exchange-RoutingPolicyChecked: l8DYXgHXT4pkS149KHsl9/oPJEbz9cInGi3XjZcHg03sBKEh/hrffSEsuQrlLu3vwWC6ga8bniFFcSsGpg9J2tscvoihXYMeFG87LWFLThUXluQ3lpp9ws3Ui9h9G/Z9cutC0kwpGTVboanHKa8xN//rqlhFocestF2hTRX1joYz0OKNK4qN8UcgBEg3c8UU4JZuGk1OVOZMDHUYiQ8vGoXIPzt0HDZExDlJeA4SLcUw3RAi00QZNEj0VmnlngGJ7jHS02+SBJBUmjBkymRaVC2CyXoiRExVdXP0+6uo4LqnV6ZU9Tp2roAxgRBhz13eb38wDWMD4GVKZ5q6ve7IvA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 38934182-3f42-4156-25d6-08df4e04ccaf
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 10:37:43.2606
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LsPed9q+rWEyzCGLruJJhnbVu8MX7j3DIdBGjsl5FwnASa+2/t77y7dGgHF37pOJ7oFaQiZmyiQtgYAmC5Erhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5786
X-OriginatorOrg: intel.com

On 06/11/2026 11:30, Benoît Monin wrote:
> The Metanoia MT2824 has a DWC MSHC 2.00a controller with the DWC eMMC/SD
> PHY. The evaluation board has a switch that allows connecting the
> controller to either an SD card slot or an eMMC; the switch is only
> changed between boots.
> 
> Add the "metanoia,mt2824-dwcmshc" compatible string and the special
> handling needed by the controller and PHY.
> 
> Writing to the low byte of the HOST_CONTROL2 register breaks the response
> of the next command, even if the value is unchanged. Add a .write_w()
> callback to skip the HOST_CONTROL2 register write if its value is
> unchanged, and reset the CMD and DATA lines after every change to the
> register.
> 
> The transmit clock is not stable when CLOCK_CONTROL reports Internal
> Clock Stable. Add a 1 ms delay before SD Clock Enable, and clear the
> HOST_CTRL3 command conflict check, which breaks tuning at 200 MHz.
> 
> The card type on the evaluation board cannot be determined because the
> DIP switch that selects it cannot be read by the SoC. Implement card
> probing by starting with the eMMC at 1.8 V. Fall back to the SD slot at
> 3.3 V after a few attempts.

Seems a bit messy.  Let's have a different DT for different configurations
i.e. driver assumes DT correctly identifies SD vs eMMC.

You also need to separate out anything board-specific and use DT for
that.  Please be clear about which is which in the commit message.

> 
> The SD Bus Voltage Select of POWER_CONTROL also drives the EMMC_VSEL
> pull-up rail. Ask for 1.8 V whenever the pads run at 1.8 V: for an eMMC,
> and for a UHS SD card at 1.8 V signaling. On the evaluation board the SD

Board-specific behaviour must depend on DT, not be hard coded.

> VDD rail remains at 3.3 V, so only the pull-up rail changes. Ignore
> ios.signal_voltage until the card is powered on because the core powers
> up with the value left over from the previous session. Program the rail
> before the core enables the new signaling, reconfigure the PHY pads after
> each switch, and set the 1.8 V Signal Enable bit on a reset of all when
> the pads are at 1.8 V.
> 
> Originally-by: Jun Chang <jun.chang@metanoia-comm.com>

Either use "Co-developed-by" or just acknowledge Jun Chang in the
commit message.

> Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
> ---
>  drivers/mmc/host/Kconfig            |   1 +
>  drivers/mmc/host/sdhci-of-dwcmshc.c | 505 ++++++++++++++++++++++++++++++++++++
>  2 files changed, 506 insertions(+)
> 
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc425e7c7..6237d8c352cd 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -244,6 +244,7 @@ config MMC_SDHCI_OF_DWCMSHC
>  	depends on OF
>  	depends on COMMON_CLK
>  	select MMC_CQHCI
> +	select MMC_SDHCI_IO_ACCESSORS
>  	help
>  	  This selects Synopsys DesignWare Cores Mobile Storage Controller
>  	  support.
> diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
> index 09702022e708..cb248fc572e2 100644
> --- a/drivers/mmc/host/sdhci-of-dwcmshc.c
> +++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
> @@ -45,6 +45,7 @@
>  /* HPE GSC SoC MSHCCS register */
>  #define HPE_GSC_MSHCCS_SCGSYNCDIS	BIT(18)
>  #define DWCMSHC_CARD_IS_EMMC		BIT(0)
> +#define DWCMSHC_EMMC_RST_N		BIT(2)
>  #define DWCMSHC_ENHANCED_STROBE		BIT(8)
>  #define DWCMSHC_EMMC_ATCTRL		0x40
>  #define DWCMSHC_AT_STAT			0x44
> @@ -85,6 +86,19 @@
>  #define CV18XX_TUNE_STEP			1
>  #define CV18XX_RETRY_TUNING_MAX			50
>  
> +/* Metanoia MT2824: HOST_CTRL3 sampling edge and PHY pad settings */
> +#define MT2824_HOST_CTRL3_NEGEDGE_DATAOUT	BIT(1)
> +/* 1.8 V eMMC probe attempts before falling back to the SD slot */
> +#define MT2824_PROBE_ATTEMPTS			2
> +/* PHY pad settings of the MT2824 pad ring */
> +#define MT2824_PHY_PAD_SP_3V3			0x9
> +#define MT2824_PHY_PAD_SP_1V8			0x8
> +#define MT2824_PHY_PAD_SN			0x8
> +#define MT2824_PHY_TXSLEW			0x1
> +#define MT2824_PHY_TXSLEW_P_STROBE		0x3
> +#define MT2824_PHY_SMPLDL_CNFG			0x0c
> +#define MT2824_PHY_ATDL_CNFG			0x0c
> +
>  /* Rockchip specific Registers */
>  #define DWCMSHC_EMMC_DLL_CTRL		0x800
>  #define DWCMSHC_EMMC_DLL_RXCLK		0x804
> @@ -2108,6 +2122,470 @@ static const struct sdhci_ops sdhci_dwcmshc_k230_ops = {
>  	.adma_write_desc = dwcmshc_adma_write_desc,
>  };
>  
> +/* Metanoia MT2824 */
> +
> +enum mt2824_card_type {
> +	MT2824_CARD_UNKNOWN,	/* eMMC-first probe in progress */
> +	MT2824_CARD_EMMC,
> +	MT2824_CARD_SD,
> +};
> +
> +struct mt2824_priv {
> +	enum mt2824_card_type card_type;
> +	unsigned int probe_attempts;
> +};
> +
> +static struct mt2824_priv *mt2824_get_priv(struct sdhci_host *host)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +
> +	return dwc_priv->priv;
> +}
> +
> +/*
> + * The board jumper selects the SD slot or the eMMC and is only changed
> + * between boots. Until the type is known, probe the eMMC at 1.8 V first.
> + */
> +static bool mt2824_card_is_emmc(struct sdhci_host *host)
> +{
> +	struct mt2824_priv *priv = mt2824_get_priv(host);
> +
> +	if (priv) {

priv cannot be NULL

> +		if (priv->card_type == MT2824_CARD_EMMC)
> +			return true;
> +		if (priv->card_type == MT2824_CARD_SD)
> +			return false;
> +
> +		/* eMMC-first probe; an SD card does not answer CMD1 */
> +		return true;
> +	}
> +
> +	return (host->mmc->caps2 & MMC_CAP2_NO_SD) ||
> +	       (host->mmc->card && mmc_card_mmc(host->mmc->card));
> +}
> +
> +/* The pads follow the signal voltage, and an eMMC is always at 1.8 V */
> +static bool mt2824_pads_1v8(struct sdhci_host *host)
> +{
> +	return mt2824_card_is_emmc(host) ||
> +	       (host->mmc->ios.power_mode == MMC_POWER_ON &&
> +		host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_180);
> +}
> +
> +/*
> + * On this controller, a write of the HOST_CONTROL2 low byte breaks the
> + * response of the command that follows, even when the value does not
> + * change. Drop the writes that do not change the register.
> + */
> +static void mt2824_write_w(struct sdhci_host *host, u16 val, int reg)
> +{
> +	if (reg == SDHCI_HOST_CONTROL2 && sdhci_readw(host, reg) == val)
> +		return;
> +
> +	writew(val, host->ioaddr + reg);
> +}
> +
> +/*
> + * A timing change must write the new bus speed mode to HOST_CONTROL2.
> + * Reset the CMD and DATA lines after the write, while the card clock is
> + * off, so that the next command gets a good response.
> + */
> +static void mt2824_set_uhs_signaling(struct sdhci_host *host,
> +				     unsigned int timing)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +	u32 reg = dwc_priv->vendor_specific_area1 + DWCMSHC_HOST_CTRL3;
> +	u16 ctrl2 = sdhci_readw(host, SDHCI_HOST_CONTROL2);
> +	u8 ctrl;
> +
> +	ctrl = sdhci_readb(host, reg);
> +	ctrl &= ~MT2824_HOST_CTRL3_NEGEDGE_DATAOUT;
> +	if (timing == MMC_TIMING_MMC_DDR52 ||
> +	    timing == MMC_TIMING_UHS_DDR50)
> +		ctrl |= MT2824_HOST_CTRL3_NEGEDGE_DATAOUT;
> +	sdhci_writeb(host, ctrl, reg);
> +
> +	dwcmshc_set_uhs_signaling(host, timing);
> +	if (sdhci_readw(host, SDHCI_HOST_CONTROL2) != ctrl2)
> +		dwcmshc_reset(host, SDHCI_RESET_CMD | SDHCI_RESET_DATA);
> +}
> +
> +/* PHY pads and delay lines of the MT2824 pad ring, then release the PHY */
> +static int mt2824_phy_init(struct sdhci_host *host, bool v1v8)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +	u32 rxsel = v1v8 ? PHY_PAD_RXSEL_1V8 : PHY_PAD_RXSEL_3V3;
> +	u32 val;
> +	int ret;
> +
> +	val = rxsel;
> +	val |= FIELD_PREP(PHY_PAD_WEAKPULL_MASK, PHY_PAD_WEAKPULL_PULLUP);
> +	val |= FIELD_PREP(PHY_PAD_TXSLEW_CTRL_P_MASK, MT2824_PHY_TXSLEW);
> +	val |= FIELD_PREP(PHY_PAD_TXSLEW_CTRL_N_MASK, MT2824_PHY_TXSLEW);
> +	sdhci_writew(host, val, PHY_CMDPAD_CNFG_R);
> +	sdhci_writew(host, val, PHY_DATAPAD_CNFG_R);
> +	sdhci_writew(host, val, PHY_RSTNPAD_CNFG_R);
> +
> +	val = FIELD_PREP(PHY_PAD_TXSLEW_CTRL_P_MASK, MT2824_PHY_TXSLEW);
> +	val |= FIELD_PREP(PHY_PAD_TXSLEW_CTRL_N_MASK, MT2824_PHY_TXSLEW);
> +	sdhci_writew(host, val, PHY_CLKPAD_CNFG_R);
> +
> +	val = PHY_PAD_RXSEL_1V8;
> +	val |= FIELD_PREP(PHY_PAD_WEAKPULL_MASK, PHY_PAD_WEAKPULL_PULLDOWN);
> +	val |= FIELD_PREP(PHY_PAD_TXSLEW_CTRL_P_MASK, MT2824_PHY_TXSLEW_P_STROBE);
> +	val |= FIELD_PREP(PHY_PAD_TXSLEW_CTRL_N_MASK, MT2824_PHY_TXSLEW);
> +	sdhci_writew(host, val, PHY_STBPAD_CNFG_R);
> +
> +	sdhci_writeb(host, MT2824_PHY_SMPLDL_CNFG, PHY_SMPLDL_CNFG_R);
> +	sdhci_writeb(host, MT2824_PHY_ATDL_CNFG, PHY_ATDL_CNFG_R);
> +
> +	val = sdhci_readl(host, PHY_CNFG_R);
> +	val &= ~(PHY_CNFG_PAD_SP_MASK | PHY_CNFG_PAD_SN_MASK);
> +	val |= FIELD_PREP(PHY_CNFG_PAD_SP_MASK,
> +			  v1v8 ? MT2824_PHY_PAD_SP_1V8 : MT2824_PHY_PAD_SP_3V3);
> +	val |= FIELD_PREP(PHY_CNFG_PAD_SN_MASK, MT2824_PHY_PAD_SN);
> +	sdhci_writel(host, val, PHY_CNFG_R);
> +
> +	ret = read_poll_timeout(sdhci_readl, val, val & PHY_CNFG_PHY_PWRGOOD_MASK,
> +				1000, 20000, false, host, PHY_CNFG_R);
> +	if (ret) {
> +		dev_err(mmc_dev(host->mmc), "PHY power never became good\n");
> +		return ret;
> +	}
> +
> +	sdhci_writel(host, val | PHY_CNFG_RSTN_DEASSERT, PHY_CNFG_R);
> +
> +	/*
> +	 * Stop the clocks while a tuning phase changes, avoids a glitch. Only
> +	 * a reset clears the bit, and AT_CTRL_R must not be written while
> +	 * SAMPLE_CLK_SEL is set, so write it only when it is missing.
> +	 */
> +	val = sdhci_readl(host, dwc_priv->vendor_specific_area1 + DWCMSHC_EMMC_ATCTRL);
> +	if (!(val & AT_CTRL_TUNE_CLK_STOP_EN))
> +		sdhci_writel(host, val | AT_CTRL_TUNE_CLK_STOP_EN,
> +			     dwc_priv->vendor_specific_area1 + DWCMSHC_EMMC_ATCTRL);
> +
> +	return 0;
> +}
> +
> +static bool mt2824_wait_clk_stable(struct sdhci_host *host, u16 *clk,
> +				   const char *what)
> +{
> +	u16 val;
> +
> +	if (read_poll_timeout_atomic(sdhci_readw, val,
> +				     val & SDHCI_CLOCK_INT_STABLE, 10, 150000,
> +				     false, host, SDHCI_CLOCK_CONTROL)) {
> +		dev_err(mmc_dev(host->mmc), "%s never stabilised\n", what);
> +		sdhci_err_stats_inc(host, CTRL_TIMEOUT);
> +		sdhci_dumpregs(host);
> +		return false;
> +	}
> +
> +	*clk = val;
> +	return true;
> +}
> +
> +/*
> + * sdhci_enable_clk() with a settle time: the transmit clock is not stable
> + * yet when CLOCK_CONTROL reports the internal clock stable, and the first
> + * command after the SD Clock Enable then gets a bad response.
> + */
> +static void mt2824_enable_clk(struct sdhci_host *host, u16 clk)
> +{
> +	clk |= SDHCI_CLOCK_INT_EN;
> +	sdhci_writew(host, clk, SDHCI_CLOCK_CONTROL);
> +	if (!mt2824_wait_clk_stable(host, &clk, "internal clock"))
> +		return;
> +
> +	if (host->version >= SDHCI_SPEC_410 && host->v4_mode) {
> +		clk |= SDHCI_CLOCK_PLL_EN;
> +		clk &= ~SDHCI_CLOCK_INT_STABLE;
> +		sdhci_writew(host, clk, SDHCI_CLOCK_CONTROL);
> +		if (!mt2824_wait_clk_stable(host, &clk, "PLL clock"))
> +			return;
> +	}
> +
> +	mdelay(1);
> +	sdhci_writew(host, clk | SDHCI_CLOCK_CARD_EN, SDHCI_CLOCK_CONTROL);
> +}
> +
> +static void mt2824_set_clock(struct sdhci_host *host, unsigned int clock)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +	struct mmc_host *mmc = host->mmc;
> +	u32 reg = dwc_priv->vendor_specific_area1 + DWCMSHC_HOST_CTRL3;
> +	u8 ctrl;
> +
> +	/* The conflict check breaks tuning at 200 MHz */
> +	ctrl = sdhci_readb(host, reg);
> +	ctrl &= ~DWCMSHC_HOST_CTRL3_CMD_CONFLICT;
> +	sdhci_writeb(host, ctrl, reg);
> +
> +	/* sdhci_set_clock() with mt2824_enable_clk() */
> +	mmc->actual_clock = 0;
> +	sdhci_writew(host, 0, SDHCI_CLOCK_CONTROL);
> +	if (clock)
> +		mt2824_enable_clk(host, sdhci_calc_clk(host, clock,
> +						       &mmc->actual_clock));
> +}
> +
> +/* The controller must know that the card is an eMMC (EMMC_CTRL_R, 16 bit) */
> +static void mt2824_update_card_is_emmc(struct sdhci_host *host, bool is_emmc)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +	u32 reg = dwc_priv->vendor_specific_area1 + DWCMSHC_EMMC_CONTROL;
> +	u16 ctrl = sdhci_readw(host, reg);
> +
> +	if (is_emmc)
> +		ctrl |= DWCMSHC_CARD_IS_EMMC;
> +	else
> +		ctrl &= ~DWCMSHC_CARD_IS_EMMC;
> +	sdhci_writew(host, ctrl, reg);
> +}
> +
> +/*
> + * The SD Bus Voltage Select of POWER_CONTROL also sets the EMMC_VSEL output,
> + * which picks the board rail of the card signal pull-ups: 3.3 V for an SD
> + * card, 1.8 V for an eMMC or a UHS SD card. The core asks for the VDD voltage
> + * (3.3 V), so ask for 1.8 V when the pads use 1.8 V. On an SD card this only
> + * moves the pull-ups: the SD VDD rail stays at 3.3 V on this board.

The driver drives the IP.  The board must be represented by DT, so this
kind of thing cannot be hard coded.

> + */
> +static void mt2824_set_power(struct sdhci_host *host, unsigned char mode,
> +			     unsigned short vdd)
> +{
> +	if (mode != MMC_POWER_OFF && mt2824_pads_1v8(host))
> +		vdd = ilog2(MMC_VDD_165_195);
> +
> +	sdhci_set_power(host, mode, vdd);
> +}
> +
> +/*
> + * The PHY pads follow every signal voltage change, in both directions:
> + * the core switches back to 3.3 V on each power up.
> + */
> +static int mt2824_start_signal_voltage_switch(struct mmc_host *mmc,
> +					      struct mmc_ios *ios)
> +{
> +	struct sdhci_host *host = mmc_priv(mmc);
> +	u16 ctrl2 = sdhci_readw(host, SDHCI_HOST_CONTROL2);
> +	int ret;
> +
> +	/*
> +	 * The pull-up rail must change before the generic switch enables the
> +	 * new signaling otherwise the lines see an invalid voltage.
> +	 */
> +	mt2824_set_power(host, ios->power_mode, ios->vdd);
> +
> +	ret = sdhci_start_signal_voltage_switch(mmc, ios);
> +	if (ret)
> +		return ret;
> +
> +	/* a changed 1.8V Signal Enable breaks the next response */
> +	if (sdhci_readw(host, SDHCI_HOST_CONTROL2) != ctrl2)
> +		dwcmshc_reset(host, SDHCI_RESET_CMD | SDHCI_RESET_DATA);
> +
> +	ret = mt2824_phy_init(host, mt2824_pads_1v8(host));
> +	if (!ret)
> +		mt2824_update_card_is_emmc(host, mt2824_card_is_emmc(host));
> +
> +	return ret;
> +}
> +
> +static void mt2824_reset(struct sdhci_host *host, u8 mask)
> +{
> +	dwcmshc_reset(host, mask);
> +
> +	if (mask & SDHCI_RESET_ALL) {
> +		u16 old = sdhci_readw(host, SDHCI_HOST_CONTROL2);
> +		u16 ctrl2 = old;
> +
> +		mt2824_phy_init(host, mt2824_pads_1v8(host));
> +
> +		/*
> +		 * A reset clears HOST_CONTROL2. Write the bits that the core
> +		 * would set later now, in one write followed by a reset of the
> +		 * CMD and DATA lines: the core writes them in the request path,
> +		 * right before a command. The core sets Host Version 4 Enable
> +		 * after each reset of all, and 64-bit Addressing before the
> +		 * first DMA request. CMD23 Enable has no effect until a request
> +		 * uses CMD23. 1.8 V pads need 1.8V Signal Enable.
> +		 */
> +		if (host->v4_mode)
> +			ctrl2 |= SDHCI_CTRL_V4_MODE;
> +		if (host->flags & SDHCI_USE_64_BIT_DMA)
> +			ctrl2 |= SDHCI_CTRL_64BIT_ADDR;
> +		ctrl2 |= SDHCI_CMD23_ENABLE;
> +		if (mt2824_pads_1v8(host))
> +			ctrl2 |= SDHCI_CTRL_VDD_180;
> +		if (ctrl2 != old) {
> +			sdhci_writew(host, ctrl2, SDHCI_HOST_CONTROL2);
> +			dwcmshc_reset(host, SDHCI_RESET_CMD | SDHCI_RESET_DATA);
> +		}

Looks fragile.  I'd suggest setting a flag in mt2824_write_w()
and then doing the CMD/DATA reset in dwcmshc_request() if the flag is set.

> +
> +		/* the reset also cleared CARD_IS_EMMC */
> +		mt2824_update_card_is_emmc(host, mt2824_card_is_emmc(host));
> +	}
> +}
> +
> +static void mt2824_hw_reset(struct sdhci_host *host)
> +{
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +	u32 reg = dwc_priv->vendor_specific_area1 + DWCMSHC_EMMC_CONTROL;
> +	u16 ctrl, clk;
> +
> +	/* only an eMMC has RST_n: known from the DT, or from the card */
> +	if (!(host->mmc->caps2 & MMC_CAP2_NO_SD) &&
> +	    (!host->mmc->card || !mmc_card_mmc(host->mmc->card)))
> +		return;

Not necessary.  We assume "cap-mmc-hw-reset" in DT is correct.

> +
> +	clk = sdhci_readw(host, SDHCI_CLOCK_CONTROL);
> +	clk &= ~SDHCI_CLOCK_CARD_EN;
> +	sdhci_writew(host, clk, SDHCI_CLOCK_CONTROL);
> +
> +	/* EMMC_CTRL_R is a 16 bit register */
> +	ctrl = sdhci_readw(host, reg);
> +	sdhci_writew(host, ctrl & ~DWCMSHC_EMMC_RST_N, reg);
> +	usleep_range(10000, 11000);

Consider using fsleep()

> +	sdhci_writew(host, ctrl | DWCMSHC_EMMC_RST_N, reg);
> +	/* tRSCA: the device needs 200 us after RST_n before a command */
> +	usleep_range(300, 1000);

Consider using fsleep()

> +
> +	sdhci_enable_clk(host, clk);
> +}
> +
> +/*
> + * With no card type from the DT, look for an eMMC only, at 1.8 V: an eMMC
> + * answers CMD1, an SD card does not, so no 3.3 V signal reaches an eMMC.
> + * The board jumper is only changed between boots. After a few power cycles
> + * without a card, switch to the SD slot at 3.3 V and latch that type for the
> + * rest of the boot. An empty slot goes to the SD search at once.
> + */
> +static void mt2824_set_ios(struct mmc_host *mmc, struct mmc_ios *ios)
> +{
> +	struct sdhci_host *host = mmc_priv(mmc);
> +	struct mt2824_priv *priv = mt2824_get_priv(host);
> +	bool no_card;
> +
> +	if (ios->power_mode != MMC_POWER_OFF || mmc->card ||
> +	    priv->card_type != MT2824_CARD_UNKNOWN) {
> +		sdhci_set_ios(mmc, ios);
> +		return;
> +	}
> +
> +	no_card = mmc->ops->get_cd && !mmc->ops->get_cd(mmc);
> +	if (no_card || ++priv->probe_attempts >= MT2824_PROBE_ATTEMPTS) {
> +		priv->card_type = MT2824_CARD_SD;
> +		host->mmc_host_ops.set_ios = sdhci_set_ios;
> +		mmc->caps2 &= ~MMC_CAP2_NO_SD;
> +		mmc->caps2 |= MMC_CAP2_NO_MMC;
> +		host->flags |= SDHCI_SIGNALING_330;
> +		dev_dbg(mmc_dev(mmc), "no eMMC at 1.8 V, looking for an SD card\n");
> +	}
> +
> +	sdhci_set_ios(mmc, ios);
> +}
> +
> +/*
> + * The device tree did not name the card, and the core identified one
> + * (mmc.c and sd.c call init_card after CMD2). Latch the type for the rest of
> + * the boot and set the pads and CARD_IS_EMMC for it.
> + */
> +static void mt2824_init_card(struct mmc_host *mmc, struct mmc_card *card)
> +{
> +	struct sdhci_host *host = mmc_priv(mmc);
> +	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
> +	struct dwcmshc_priv *dwc_priv = sdhci_pltfm_priv(pltfm_host);
> +	struct mt2824_priv *priv = dwc_priv->priv;
> +	bool is_emmc = mmc_card_mmc(card);
> +
> +	/* mmc->card is still NULL on the first init of this card */
> +	if (!mmc->card)
> +		dev_info(mmc_dev(mmc), "%s found\n", is_emmc ? "eMMC" : "SD card");
> +
> +	priv->card_type = is_emmc ? MT2824_CARD_EMMC : MT2824_CARD_SD;
> +	priv->probe_attempts = 0;
> +	host->mmc_host_ops.set_ios = sdhci_set_ios;
> +
> +	if (is_emmc) {
> +		dwc_priv->flags |= FLAG_IO_FIXED_1V8;
> +		mmc->caps |= MMC_CAP_NONREMOVABLE;
> +		mmc->caps2 |= MMC_CAP2_NO_SD;
> +		mmc->caps2 &= ~MMC_CAP2_NO_MMC;
> +		host->flags &= ~SDHCI_SIGNALING_330;
> +		host->flags |= SDHCI_SIGNALING_180;
> +		mt2824_phy_init(host, true);
> +	} else {
> +		dwc_priv->flags &= ~FLAG_IO_FIXED_1V8;
> +		mmc->caps &= ~MMC_CAP_NONREMOVABLE;
> +		mmc->caps2 &= ~MMC_CAP2_NO_SD;
> +		mmc->caps2 |= MMC_CAP2_NO_MMC;
> +		host->flags |= SDHCI_SIGNALING_330;
> +		mt2824_phy_init(host, mt2824_pads_1v8(host));
> +	}
> +
> +	mt2824_update_card_is_emmc(host, is_emmc);
> +}
> +
> +/*
> + * The controller can drive an SD card slot or an eMMC. A board jumper
> + * selects one; it is only changed between boots. "no-sd" (eMMC) or
> + * "no-mmc" (SD card) in the device tree fixes the card type. Without them,
> + * probe the eMMC at 1.8 V first, then fall back to the SD slot at 3.3 V.
> + */
> +static int mt2824_init(struct device *dev, struct sdhci_host *host,
> +		       struct dwcmshc_priv *dwc_priv)
> +{
> +	struct mmc_host *mmc = host->mmc;
> +	struct mt2824_priv *priv;
> +	bool is_emmc;
> +
> +	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> +	if (!priv)
> +		return -ENOMEM;
> +	dwc_priv->priv = priv;
> +
> +	mmc->caps2 |= MMC_CAP2_NO_SDIO;
> +	host->mmc_host_ops.start_signal_voltage_switch =
> +		mt2824_start_signal_voltage_switch;
> +
> +	if (mmc->caps2 & MMC_CAP2_NO_SD) {
> +		priv->card_type = MT2824_CARD_EMMC;
> +		is_emmc = true;
> +	} else if (mmc->caps2 & MMC_CAP2_NO_MMC) {
> +		priv->card_type = MT2824_CARD_SD;
> +		is_emmc = false;
> +	} else {
> +		/* look for an eMMC first, with no 3.3 V signaling */
> +		dev_info(dev, "card type detection, eMMC first at 1.8 V\n");
> +		priv->card_type = MT2824_CARD_UNKNOWN;
> +		mmc->caps2 |= MMC_CAP2_NO_SD;
> +		host->flags &= ~SDHCI_SIGNALING_330;
> +		host->mmc_host_ops.init_card = mt2824_init_card;
> +		host->mmc_host_ops.set_ios = mt2824_set_ios;
> +		return 0;
> +	}
> +
> +	dev_info(dev, "%s interface from the device tree\n",
> +		 is_emmc ? "eMMC" : "SD");
> +	if (is_emmc) {
> +		/* an eMMC is soldered to a fixed 1.8 V rail */
> +		dwc_priv->flags |= FLAG_IO_FIXED_1V8;
> +		mmc->caps |= MMC_CAP_NONREMOVABLE;
> +		mmc->caps2 &= ~MMC_CAP2_NO_MMC;
> +		host->flags &= ~SDHCI_SIGNALING_330;
> +		host->flags |= SDHCI_SIGNALING_180;
> +	}
> +
> +	return 0;
> +}
> +
>  static const struct dwcmshc_pltfm_data sdhci_dwcmshc_pdata = {
>  	.pdata = {
>  		.ops = &sdhci_dwcmshc_ops,
> @@ -2184,6 +2662,29 @@ static const struct rockchip_pltfm_data sdhci_dwcmshc_rk3588_pdata = {
>  	.revision = 1,
>  };
>  
> +static const struct sdhci_ops sdhci_dwcmshc_mt2824_ops = {
> +	.write_w		= mt2824_write_w,
> +	.set_clock		= mt2824_set_clock,
> +	.set_power		= mt2824_set_power,
> +	.set_bus_width		= sdhci_set_bus_width,
> +	.set_uhs_signaling	= mt2824_set_uhs_signaling,
> +	.get_max_clock		= dwcmshc_get_max_clock,
> +	.reset			= mt2824_reset,
> +	.hw_reset		= mt2824_hw_reset,
> +	.adma_write_desc	= dwcmshc_adma_write_desc,

adma_write_desc will never be used because of SDHCI_QUIRK_BROKEN_ADMA

> +};
> +
> +static const struct dwcmshc_pltfm_data sdhci_dwcmshc_mt2824_pdata = {
> +	.pdata = {
> +		.ops = &sdhci_dwcmshc_mt2824_ops,
> +		.quirks = SDHCI_QUIRK_CAP_CLOCK_BASE_BROKEN |
> +			  SDHCI_QUIRK_BROKEN_DMA |
> +			  SDHCI_QUIRK_BROKEN_ADMA,
> +		.quirks2 = SDHCI_QUIRK2_PRESET_VALUE_BROKEN,
> +	},
> +	.init = mt2824_init,
> +};
> +
>  static const struct dwcmshc_pltfm_data sdhci_dwcmshc_th1520_pdata = {
>  	.pdata = {
>  		.ops = &sdhci_dwcmshc_th1520_ops,
> @@ -2350,6 +2851,10 @@ static const struct of_device_id sdhci_dwcmshc_dt_ids[] = {
>  		.compatible = "canaan,k230-sdio",
>  		.data = &k230_sdio_data.dwcmshc_pdata,
>  	},
> +	{
> +		.compatible = "metanoia,mt2824-dwcmshc",
> +		.data = &sdhci_dwcmshc_mt2824_pdata,
> +	},
>  	{
>  		.compatible = "rockchip,rk3588-dwcmshc",
>  		.data = &sdhci_dwcmshc_rk3588_pdata,
> 

