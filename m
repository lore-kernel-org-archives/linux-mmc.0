Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928808;
	b=LKqsWkOK+rKELqDtX4f1pveRDjO5gnL2qwTD/m5Ys88Usi5AHWTfdkGIG6FoFILO9MQB
	 SGYVbzqiyvX4bbYhQdBIZJ4dCT/DM0WhnSl+E/Pzor0vNX+H+1q5h/8X6mIGc/ac2rcts
	 bdNJxL6ORBXJSAppReqdYjNPAYounqPuC/cAhPtvx45Wt0PYln9ZfA1I6kGJiQovCjaaA
	 10eXy9KCzfMx26iqSESb1FlE9/0GZkIPo5XnCxAGlKb9M7+uozpGjbTmfmugRcxehRdPc
	 wCDjUE3xW9J9IPOGws9XH8NFQkmaoHbcDF+adHkjf+oL74/0oGECARNiq2YfW3sfw4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928808;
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
	bh=vcWYrhKzY9FqbqTjkYbBvNwJ8Piz0BZRGHurZzTvmM8=;
	b=0bLLU+Juw3yLayN2IHIjekZOsBN342QmGH6XgXh/T8OjDZMJ/p5o/vnq3WodOKDkTWag
	 WxYJOrCc1YyfjEGKKsFVpbGa0GWZC5mORcbOLmX/H2igOrXAZQLg2+yK1Ee5h+crCzAAR
	 P5+nIc1K+PTxftD6JJcrz2piMNT4dO8CdTdCk4PkybN1vXdSoGdolbzRoQrXyRzbyTOfj
	 MGR6SbfZLusSNvWjAO1YLt4JV6oK8MWw7VV+24Tpr3Kmn7poVZGWndUq54hxkSZodJXTf
	 XbyIn/UidYUtocuHxHp6gFjrVedTIHuIiVteknQYLK5+h46nvCgiRnl9ILsqDpoetiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJmq+Ovu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71807606A31A;
	Tue, 22 Dec 2026 08:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71807606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJmq+Ovu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797928808; x=1829464808;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vcWYrhKzY9FqbqTjkYbBvNwJ8Piz0BZRGHurZzTvmM8=;
  b=QJmq+OvuPBfZUdTD1/NMEXJfUiQJWD1P8eMxVXSXYtqKYi74epUrlGNT
   OMBBANNivDPl3N3gJPHurBi1J4xpWsMHDMuK98r5c6JWXZqfegcr2R+fY
   ZuWj5IvKe5+fAQde3XINsjNTGZPaWDG1WrDgd/mzm+V/9tOAkksLZxmTY
   5XcRDOHQX47cCoBN3MxhkXZLBTbLk3JQhSuNz8+LJouqP4N134MUC6Nqw
   PTVdlWpPybfd6jh6QpnHWE/pnvyIdEebxqPfE3TjP4Yro6nV5xot13VWW
   EGNWHcfeE0IORGnaVX2ZtY3C1QCoxwKMGtzvaLv5/ki1CHh5ZDVtMpEQ/
   g==;
X-CSE-ConnectionGUID: AUh72E+bRzGj950biJSYXQ==
X-CSE-MsgGUID: XpYI0efXTz+HLUZM8IV2mg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6631898"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6631898"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:40:01 -0800
X-CSE-ConnectionGUID: VgQ5zEeQRWyaffkB2rl+TA==
X-CSE-MsgGUID: 5wtamtqkRwOmqHstja5+bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19032640"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 00:40:00 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:39:59 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 00:39:59 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.58) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:39:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KPDaojR7mRGJDGa50hSRzBRYqOmMPamY0QGwZgZrfjAzH5hk87Ysq6ZRzxlJxf2XiQ+a3dJEx302B7vyCZ0OAsi/mX/Jj8BDsVTIENPZgZ4FH77oXjvQk/HrbK6f8e1Oy7hi4Y2YGYK7m4YWOY+yPQrjgkMXK7LWgkN8XspkK7kQvDy5Y7EbxpDhnIs8Dj7mZqXaH4S+Ydy9v3r+JqgFG+rxxHSjMsMwkSSX2wFtkIXgtJGtbooPm+nVJ8EoC7vFbcBOtS4hfze6HBI/FuVz2o8V0kbNOlvY0g4DqlWAPQqm+scgQyUrEm9dVSlWX7VCjp89vWGeCqHv9PpFGArmxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcWYrhKzY9FqbqTjkYbBvNwJ8Piz0BZRGHurZzTvmM8=;
 b=GuBXaFWBZWdsqpzZ9dKTxzrK+oo+BvklaDPW008resFYnS+oGfNwVjJ0L3ucEvvgLnlJkeccAdL+RQZ2ArR6RbtzvM80cSH2wFVtx18W45yCpCjSyPHVUwd8l1YH5q6qps/qoXmgJcaD/T09fpAIagMwoC4AeffnAp2c3SuMIlSz7pq+xDEhpANiH//XP0A15QL3WFHy8isQViuCN/cpyjq/JrMyjChaaoXZjfHqeH9WY7XOF/KASlYCKY52ocIlCLxy/GpybFpzPeBWO0M2gXRd5l5Cz7NR1ljoXGyRZZDtV8Vho1ZbbmcPUPMFNoegkwy0WDldtDtJFrRyDGiScQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA4PR11MB746543.namprd11.prod.outlook.com (2603:10b6:207:149::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:39:52 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:39:52 +0000
Message-ID: <fd6fd8bc-d11d-4307-9339-d88b26d3b4ed@intel.com>
Date: Tue, 22 Dec 2026 10:39:46 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-esdhc-imx: Clear eMMC boot mode on uSDHC init
To: Frieder Schrempf <frieder@fris.de>, Haibo Chen <haibo.chen@nxp.com>, "Ulf
 Hansson" <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Chris Ball <cjb@laptop.org>, Shawn Guo
	<shawn.guo@linaro.org>
CC: <linux-mmc@vger.kernel.org>, <imx@lists.linux.dev>, <s32@nxp.com>,
	<linux-arm-kernel@lists.infradead.org>, Frieder Schrempf
	<frieder.schrempf@kontron.com>, <stable@vger.kernel.org>
References: <20261222-feature-esdhc-imx-clear-mmc-boot-v1-1-518f4fde4c45@kontron.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261222-feature-esdhc-imx-clear-mmc-boot-v1-1-518f4fde4c45@kontron.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P250CA0010.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:54f::28) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA4PR11MB746543:EE_
X-MS-Office365-Filtering-Correlation-Id: ca839c11-4741-4b84-526f-08df6007256c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261009223027099003|10067099003|261022075727099003|261022115727099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261026121527099003|11063799006|22082099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info: aCmCRl275TwVg5JWr4Kgo3yL3/JkihR/UfxGtLmR0kqZ33Gxyar/OLGwtoGl5kIS9D966y33nGviv1SrBagOjd2mmSEnVvdl3idqtndrIzZA1HQjGFEnj0DZ37vA2N5Rvz56GsAkZDW0CMtriin/datebVQhP5utK1usP5LzMwcpZI0rJTURshTusTrt1j8hwDBBba2HWWcMp1id7KcsAIQamaCvNHc1+L7hqneU+1vST4OyetyGfSu4M/LFbTs0FfUdknlwImBKAIqpIW7qss+uZqKhBVpoSiku7RmxKZ/I0NOJ/RGBfNJWFnhSXP8tNOuiyWYFfN1kMJQRn2LC1FJhKJlSL5sDq182GaFH5FVAnpJ0AeOVWLxUyyg2sLxIF1c/7zexpRhrJvx+gnXVIGyUR+X2Y4MWasN2WLunrJg0CDgIvLQQJjtGo0RPzw1bomm+/kKUVisZ6HSUDhXIsS6YgXKKfX6MX06dUYeh9GftfpshJHOscmmaw4dh1Um3TMYeffw30W9duAz3CzZp87rBOmGosyJGiaDnIXej7cgV/MjPWZto6MjaKx7azxC1y5mF5IafLBYoN3OWt7VsKrINwutWu5LrNj4xFSwabSz5g6v4IkR9V1RWjhbZae4AnsuU3oxAvwb+er+jQnV6YXdJrnkmYR6E8gfoV1zu4C4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261022075727099003)(261022115727099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(11063799006)(22082099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VS8ybnN3Vy9uNmdMSDd1ei9yVXo1Nm5YdjhSV3pIOTJCdy9yblVEbEVRekxL?=
 =?utf-8?B?dTZqT0RDOEV3a2tmSVRra3lnNzZXK3Jna1hxQnNRMTA0NllPV3d6TC9VMDBl?=
 =?utf-8?B?TmsvMGdZY0RJaXpxdTQ3VVJQWnlOcFR0WDFrQWZUS2x0cWprZDlna2FRUjdY?=
 =?utf-8?B?STJiS1BTSm9mUm1hT3FCRnlKMzJYZUdod1d6dERWU2NxN3UrQlNtUThaL1Ni?=
 =?utf-8?B?R2ZwRTY4ZTVHMGFRNlBlZkdVU1NhOWJTTDNrZkpvVkQ5a2JyNmtWRmdOcWw1?=
 =?utf-8?B?RDhjNmhEOEE1dm9aa2tkbUw3N2FDMnJFeEgxV0FRcnp0eDlVUmhlZXBTU09M?=
 =?utf-8?B?OGI2ZXdqSzI3V3hCR2RtUlJFVTVoalpubTVEd0JHMXh1RVZxSGYybXV2Z3By?=
 =?utf-8?B?dnVtdXZKQllDSmFRaHBtdE03YVNUYnVTL3EvRGVwZUdCL2ZuYVBUTGk0REdE?=
 =?utf-8?B?WnFpaHpqZ01SQjRsb0pwdUtvY0RBQ3BEWDlJSkNveVJ3dTZyYlhrQ2tURnRO?=
 =?utf-8?B?azkrZ1BoUzZFR3BVZjB1K2FNd0xZK2RBM1ZjMnNoMDNuRkZzVmRKZmxFdkFK?=
 =?utf-8?B?QnpqZ3ovVG5tZTkwMHVxcXlQdUNJVzUxTm1KQ3BTRW9wVkJnbE11Y2tQTS9h?=
 =?utf-8?B?bDFEb2VsR0NOZnNPM015NjlYbWlNNzZjejYycUh1YzkxcWpIZzRVY0FPUnpC?=
 =?utf-8?B?SWttUkFubFppRjM1SkRVcllXekF0SVRscmF6b2g1dHkrTGVZTmxPdzZLNVJh?=
 =?utf-8?B?OEVod2hVamlKTnp0Um0zTEhaSmZ1ZXZaT1FHbk5iVXhKVHdzcTRVTm1DbVdL?=
 =?utf-8?B?ek1sTUpJM282Yk5EQldldGMwSkNKTHlZVlNMMlgrSVNKQW55RmdrOWM5L1po?=
 =?utf-8?B?S3pMWHJVMW55NmNMQjNuelRXT0dwN282RUNmcUl0TGk3cG11YVlTNTRKa2ha?=
 =?utf-8?B?N29XRGx0NmtVMGFGOVFjUGZYYXRyV0FEOER6K1V4NVEzYUMxSWo2WDl0Y291?=
 =?utf-8?B?WHRwUnVKVEh1c1R1TTlLSkR0Z0luYTFaa29kZ1k4bEhjMGNOK1Q2RHBLWTE5?=
 =?utf-8?B?MTUwd2RyN1g4ZWwraFBqOVVIY0ZuOEFkQmlPVjRNazVRWXh5TlU3RjJwa0lB?=
 =?utf-8?B?bWRYcTEvVHB3SlFlSTVKcVhEM25wTVdnS29aQWJrMVQxMHErR0t2ZXVjWlpx?=
 =?utf-8?B?dTBXUmxaeTczY0Q4eUV5ZldNOVBGS2dHbGswOU9nczFpd2U5ODZaakJXVjRZ?=
 =?utf-8?B?OHVQbkM4T2tsTGEreW91WDdCZDlyOUFFYmNjY0FDYUxZS1d5VmhDRmxhc3ht?=
 =?utf-8?B?V09TOHdpNldkdjE2eFBjMzdKMHZVcklydks4WHV5RCtIdEFSdGZaSkllMnFO?=
 =?utf-8?B?aTJ0NENNb1hMNUpuRlVWQlRWUVFiSDZxMUFqN0VRV2VGT3Y2TWhlSjBwUGx1?=
 =?utf-8?B?YW9vWU9kWmRQZEVyY2xtTEFPdkdaeXBsUnBad0NqMmVTTVdhU2FCVSszUVc0?=
 =?utf-8?B?dWlQVTFhc1pBeERDNm52NnFlQjBnNnlJK3RyTHY4S09TcUR2RGQvTlVVU1JB?=
 =?utf-8?B?aW9YZjBIRXdKbE5OQTcwaktvK28xN0liSFg4MndERFFrTXJiOUpOOWpxU2Q0?=
 =?utf-8?B?T3hMb29mZGdMcFJSaEFvYU5Gd3VOT2FxRzJ1bWY4ZE1vR21ONUlJTGRsWXNm?=
 =?utf-8?B?MDhQR0VmVWFzWktQb2Rwa3FWRmEySXA2eEhvRXpWWHp3eHMxSzlDNURuRG1u?=
 =?utf-8?B?M0JWSnFhNnE3WXVxMS9ETWdCWWhYRjVMWFp1djEzMmc0RzRYVUpIZXdrV0NM?=
 =?utf-8?B?NWxXSlp3SG9HWVAwMHdydUxkZGpxWWI0RlFKVXNhK1pDYkdjb2g4ZmJRMWM5?=
 =?utf-8?B?Ry9acERLcjJBZEU5ak1VaTlJS2hNMXRhUFJ3bWpialdoMHBhcjMrRUVLdDRH?=
 =?utf-8?B?NkJNWElIZnJmZXVFUE5jWjk1a3JGeEFVNW5tQVpQZ1IrZ1VrdGhhMm0wWVQz?=
 =?utf-8?B?WUFxMkoraE5XQXd3VW9PVkViK1lsUEpCVDdIcTkrcFR6K1hiQ2s4T0xoYTFI?=
 =?utf-8?B?UFZyM2dIRzZQL3BpdStocUtOek41eHNoY3dVTFBHTlIrQ2lPc3pXSjF6VG1D?=
 =?utf-8?B?OFZwbXFhNHhiZ3hMaXFoeVQxVi9ZajR4c08vb01JVUhXMkxGYUp5b0JwWXpW?=
 =?utf-8?B?b2xqYXFhd2l3T2w3SzBGNjQ4NUxocjNhSisxTVE0N3krbFA1ZHFNNldQQjdM?=
 =?utf-8?B?bU9hNkRydVZ3ZmRadGZvd0ZBWFNLUGVFNmU0ZjRqbUFKeCsvZG02T0JSU1Bu?=
 =?utf-8?B?VmE5eUZhOHp0cHlEQUhIWWU5N2Z2bDVrUHNhTW9FTTd5TUZxQzBGa1g5bUVE?=
 =?utf-8?Q?KVVyPqvvh/QmUzdw=3D?=
X-Exchange-RoutingPolicyChecked: Ke2Rrpo9pGxDV8q7EPRyHd9Oj4amr7T9fTaw2uqQRhQiB6QW8QtBnBqnUQ10hoqi5Y6RqC7aVIBa20qpCQB9LxsYMT7ZwEMecfA/P1oPMrLuMyjTolNIz5mL8S2riwv0ENEy7Om16lg5ksUdM6aU8d86K6nN7fZfDFTe/zKTYQGxaba5//t1woNfsjoJIJv5lPHzMLTgX5fMDCM09mL6PdK1JpD36jtxEcUPdEFEokKeetJJo03qF2qZPj2vWINPBdOuC3r27wCF38GUQ/PvqvSnIavPM5/g0KkHR1P2/hs+iClyedaO0w0XSeHvQJetmneUM+ebNC5vbarseh/5ag==
X-MS-Exchange-CrossTenant-Network-Message-Id: ca839c11-4741-4b84-526f-08df6007256c
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:39:52.1250
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 31wJYff0jqjJ/XRa5KHudNZedOK8mG8dWsH3THA1VycAPMZxhQESAJ7VxmvTeuBifYALFrhKnert7LH/wH8dPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB746543
X-OriginatorOrg: intel.com

On 22/12/2026 10:20, Frieder Schrempf wrote:
> From: Frieder Schrempf <frieder.schrempf@kontron.com>
> 
> When the i.MX boot ROM tries an eMMC fast boot on a uSDHC and then falls
> back to another boot device, it leaves the eMMC boot mode enabled in the
> MMC_BOOT register. In boot mode the controller does not complete any
> command, so every command ends with "Timeout waiting for hardware cmd
> interrupt" and the eMMC is never detected. The software reset does not
> clear MMC_BOOT.
> 
> This happens for example on i.MX8MM boards with these boot fuses:
> 
>   BT_FUSE_SEL        = 1    boot configuration from fuses
>   BOOT_CFG[14:12]    = 010  boot from MMC/eMMC
>   BOOT_CFG[11:10]    = 00   USDHC1
>   BOOT_CFG[7]        = 1    fast boot
> 
> If the eMMC contains no valid boot image, the primary boot fails and the
> ROM falls back to the SD/MMC manufacture mode, which boots from the SD
> card on USDHC2. USDHC1 stays in boot mode, and unless the bootloader
> initializes the eMMC controller, Linux cannot use the eMMC. U-Boot
> clears MMC_BOOT in its uSDHC init since U-Boot commit f53225cce406
> ("mmc: fsl: reset to normal boot mode when eMMC fast boot").
> 
> Clear MMC_BOOT in sdhci_esdhc_imx_hwinit() together with the other
> register settings the ROM code leaves behind.
> 
> Fixes: 95a2482a9baa ("mmc: sdhci-esdhc-imx: add basic imx6q usdhc support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-esdhc-imx.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/mmc/host/sdhci-esdhc-imx.c b/drivers/mmc/host/sdhci-esdhc-imx.c
> index e972de42b4447..83f2e0b702b8a 100644
> --- a/drivers/mmc/host/sdhci-esdhc-imx.c
> +++ b/drivers/mmc/host/sdhci-esdhc-imx.c
> @@ -51,6 +51,7 @@
>  #define ESDHC_DEBUG_SEL_ADMA_STATE		5
>  #define ESDHC_DEBUG_SEL_FIFO_STATE		6
>  #define ESDHC_DEBUG_SEL_ASYNC_FIFO_STATE	7
> +#define ESDHC_MMC_BOOT			0xc4
>  #define ESDHC_WTMK_LVL			0x44
>  #define  ESDHC_WTMK_DEFAULT_VAL		0x10401040
>  #define  ESDHC_WTMK_LVL_RD_WML_MASK	0x000000FF
> @@ -1612,6 +1613,15 @@ static void sdhci_esdhc_imx_hwinit(struct sdhci_host *host)
>  		/* disable DLL_CTRL delay line settings */
>  		writel(0x0, host->ioaddr + ESDHC_DLL_CTRL);
>  
> +		/*
> +		 * ROM code leaves the eMMC boot mode enabled after an eMMC
> +		 * fast boot attempt, e.g. when it falls back to another boot
> +		 * device. In boot mode the controller does not complete any
> +		 * command. The software reset does not clear this register,
> +		 * so clear it here.
> +		 */
> +		writel(0x0, host->ioaddr + ESDHC_MMC_BOOT);
> +
>  		/*
>  		 * For the case of command with busy, if set the bit
>  		 * ESDHC_VEND_SPEC2_EN_BUSY_IRQ, USDHC will generate a
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261222-feature-esdhc-imx-clear-mmc-boot-77336fa34e05
> 
> Best regards,
> --  
> Frieder Schrempf <frieder.schrempf@kontron.com>
> 

