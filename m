Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031066;
	b=w5kXO7SYOLUebm7mHd9isNHgij1uGuMUE+c1b59xmvQlxyQ9HhC7pjtMtur4zgl+/+VC
	 mckqjaLNK0HJiwX9ymx4o5N2zCyDfutkEzTvy82AfJhUDsI+xzdCyzgX2D2yUvbCWtjFu
	 fB4HDG1QtTKsUK0n9zlTfRe1o0TcymV3EO479Hhu9scCSF9ZsOKM9kRwYdATw8A4+HYGi
	 hVQVNtnQSYzIpsQVJo0rSfPRfdjL0GVB54VmDS3NT6cYflQDwY5NFFxBUZuRUO15lk6wd
	 kxIhoDPDrWSdJbuc+00SN/NmjIzvmVrdgFgKv4x8UksY9pysbVE5jt2nNKHlNfqUieA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=WQZHOOUvO+U+8EGM3KicuH+CAYeyV7jd2+VoPpe+6Xw=;
	b=bU+OstWZRyC6kcwsXmMiqCTwNBdNMPbpmdY9HqHCFpMweMhzsLOz1DQcIzsp1Fei9yBJ
	 T1tZOlLH/2h5VCJztxrwRiCh+Io1gi7o2ZPgaaVAxw7b/cQgn6Urzu0f3c4Rltt/Ku7+F
	 82L2yLkIZQUf1WM8DbCe6idwGZUaQ5ISbf1eMhtizKpw+B1HV7PuECeoX/EXq4AD6xpxz
	 mNG6pKeD98V6/ylTD+hrLP52rzJGY3JIXxni1eOiO0HXgBePLfCm4L/JyLeFbDsljzJKx
	 ZKU3h1JQnuwctp+ssttOMr0K6D5ykBHOc+qwYQIuoDbngIvOx0m0USsFSGl1uw4j9xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNd49qmM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DE1606A68B;
	Mon, 30 Nov 2026 09:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DE1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNd49qmM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796031065; x=1827567065;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WQZHOOUvO+U+8EGM3KicuH+CAYeyV7jd2+VoPpe+6Xw=;
  b=mNd49qmM0kH/560im30SB7q7gZeEw6JM91gzNk2grhgzBIVxjma5I7DZ
   z7TQFDKCUWFykasJp/3Gdhy0rhrlXpS6EOJQnXv5B+0Xt2Y6rIA8n0xn3
   XvPEsKQjFTZyrLmNiwTthi1FWx8Uy3+7uJFq4uIyHGAbQ2XaGez77vTt6
   s3eezJFT15WOkhbf1FqYGclZMoKnyI9aDuS156q8f6+h+FlKxBjo++yAJ
   QJL49GRxCqs2gN8zVF32r7uaYFyG/nIeieuaYjV0pyRzwc39j1nluDquC
   ZDq/nN9L0FMsaYITv+Dx5zZvTnaQjmE5kFF6YvyWUmLBsd1T3/uKHX05Z
   Q==;
X-CSE-ConnectionGUID: ZLnAY0IsRLmFSxnzMPpjUA==
X-CSE-MsgGUID: 0FnV3ssJQxqASZcoAociwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4851982"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4851982"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:31:04 -0800
X-CSE-ConnectionGUID: KxqpryGXRv6M91vQrKGJ9w==
X-CSE-MsgGUID: s4hLF8BORiCLMS+6oDloGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14643108"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:31:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:31:04 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:31:04 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.50)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:31:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YMULjsURgOWxhNZfQI2qQBPM88al9Es/FPpsFegmMo+VIDSu+5bwv11eAqZR3fdWAcU+lou0VnehGy20KLasoZx4B+p2QxxUAUruBEhnMFTKdiuEZsUPWtOYr8WqyfzP6J28sVE/8vM4dBKbtensPBRnzamaNHKM2hyW6e0oX2Prq1WNBvU0EwECJl/EUJmULn1NM3rN/pCt/G0CiZdb1I0MRGeWIoVABvE+knUkJXE+l6Vyg40QGzZTEfZp1ZtngvPUX/3stHutfTlAKe+v5Zd/kdT+P5GJMQ4QK4c5rdwe45FW61KuYYCZ/uwL39keZ4tvotCNM4URT3UrioE+KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WQZHOOUvO+U+8EGM3KicuH+CAYeyV7jd2+VoPpe+6Xw=;
 b=t2PHJDzu3y92LJtDEQiyALr54yovbW9XwlaKxE9gk+ZS+njMdURqp92W1i79VtZFyV3JDG26yYRpQusjVt7ho3U/m67oKl3vHa0kwwJzPED+BE3ZItQfA9xbbO3Vx/0FoPrM3q6fc2W8vPLHY3lt8pvCSUx+LafYu7bEZSbiCLFaILx1+AeIplI7LCGDHFrSSRAJ5U4lg3c27gCM6PMA/6h6kLsnZvNUXpKWMGchjd1d7isTLVdBUdPTiCV1wWrhTrt74nVDnKiWb6etP2+xd89C5HlNeKXbPolEzlzrsaLOtEheqTfGKyimSnR9h58YTh96XHDNfUCW3jiVBeXV6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SN7PR11MB7668.namprd11.prod.outlook.com (2603:10b6:806:341::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:31:01 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:31:00 +0000
Message-ID: <659248ef-d0b5-414e-9f77-4f9eff3e4622@intel.com>
Date: Mon, 30 Nov 2026 11:30:55 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and restore
 hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>,
	"palliprath@chromium.org" <palliprath@chromium.org>
CC: "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook
	<svenva@chromium.org>, Tomasz Figa <tfiga@chromium.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter
	<seth.coulter5@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>
References: <20261126-gl9763e-lpm-ordering-v1-1-71ce1b4edb89@chromium.org>
 <e48e5228-2aac-43a9-ae55-a53d0d7f2807@intel.com>
 <TYZPR01MB42603774188A7659735525F1D74E2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <TYZPR01MB42603774188A7659735525F1D74E2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0259.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::24) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SN7PR11MB7668:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d2c0828-b991-4f4f-bb52-08df4ec4a54d
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: U1bJ/PEdAn8eWKuFTHarJshwWvZyoAqBuvitNZ8O6QIhtNXfVjo8IlBL2KhVFBxt3wPC6R1wKe4M9EbcoC6XUAZf7bLDd4f9wNEMx/IonOE63U0xDDDqU3oivp2BMQzPG9AbTSoNENDwPM27FEUlSRTi/MXdLqU/4I/a/IXKfapYaj+wb6wPk5eE4emMzB4uE9uWwTUZzPR+CBrQLRNMIuJa0HbcxdnFy1AyrKrtKKeWNwKrwdpdjzO7wuUEtoHAKvcfuef73NBaZ89rUrjhoMT4JmTC+vk8P/uYwa/eojj0TsnPkukg/UKByxSCESavjtXHHVIHn/a6gnXACbVPKP4YgLx26qcznRSgV8o/Rfao8XoqkhcfQ5xOAUmLfPcCk4Tlk3iQi9bp+uka2tXj7VxMDC/zlGpAMfOsmtHN+TisWxv+v7Cv+BzwwLYyvAvBhiOghnHOBkOSZwizNXDkuc1E6+xLkWab50wlawbD3RFYNVSrvJI/0RdrrJnsiETNZaODdzBxWHBpWShhNWYfQKZUb0uz+x2FGI+9vjoKePDqGPKxTbIUY1nxNtLaqwayfZ2V5VUWDwpzroEe4IhWz/KfUmssL72L9X7Z7Je6Hr4OXWw/h/NEnlwpvxid82Cm09Z6Pm8b/ibSdjgtHZW03vVSE0N3lEEiM1sKXBNzdyI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHlickhMN2FFZURMdHJUc0E3ZFBwVWljZ3RQVjUvVTB0ZURBSmtJelozeW41?=
 =?utf-8?B?bDNmYm5QZFhXbm1oZmhuQVRBUnVzdnJzL2tUMmgzb1BNVzRud255bE1YNVho?=
 =?utf-8?B?QlpZVHpKN3Nob24rTmtxRGphMGhTbHE3TzQ1eWdBV2JBc0taSU5mY2c4NVVm?=
 =?utf-8?B?dzk0ZU9RT0VOUVZhR0x2d2d5Q3EzeE5RNTJUdEpvL1dhYm83T2tZM0dyL0hp?=
 =?utf-8?B?SGE3UC9WdkgzSlZLdm82QzZDUTZFOFdHRnRDUFk4ZGVJMm1iVjh6VXgxQUJl?=
 =?utf-8?B?amRJcTlDL2xKdGMzQVlWWGNWSm1VYk5kVVhxZlVMQzNaM3FSZDNPRG94cXVk?=
 =?utf-8?B?RkN2UXF5NVQ3OTA5R0ZBamlmczlZMC9ZMEhKS2ViS2NWRjFEN3JKK2pra0xj?=
 =?utf-8?B?azNSQUJvY3puRmtWTU9NSXluSXlvMWNtVGV4bFFUenIrT2lXdlJMNG9hT0Ur?=
 =?utf-8?B?MitKTG1kYkhoYi9FdkpRM3hsSkxrdDdpWDEvUU93Y3o5UFFIQ2ZxQ0lhdHc0?=
 =?utf-8?B?NjBnM3VoSHBJdWRiOXhMTEpKcXBIejJ5NWdtR1A1dTFTTno4WUdBT3BWOE1i?=
 =?utf-8?B?eHoyRUtMWHlNbHlWTUdtZFNmaldGNFJaemxtSldqNmF0WkxVemhyVy94bWVp?=
 =?utf-8?B?cDZxZFBjWVA4ZWExZzJHV2xtUW5RV04xT2RkMkpWMFh3b0FYaDRHcm5uNzRx?=
 =?utf-8?B?ZnQrNE5wNDBXV0cvU3JYTk5mT2ZTb292RGYwMitKOFhHS2xsZGRXVnNzOWlC?=
 =?utf-8?B?YkdlTXBEMCtqSkd2enJBRHVhYVJtUVBSaGNsUE5rZE9XNjdva2lsNkROK2tD?=
 =?utf-8?B?UFdycFZDV3EwbTdLcDBRRHBXZHJSSmkyOTIxcXZQMFpLaVA2bGFKRjlNTVhG?=
 =?utf-8?B?Q2Q2Yzd5akxCQ0RzaVhIVElnZE9lNnhuRGo2dEk5ZkV6UnNkSFJBdHcvcWRQ?=
 =?utf-8?B?WDhUT2F3Q0x2TThSZmpxNmptQ01STEJYbEJQSU9TU0UyMUp4Mk5iT25za25X?=
 =?utf-8?B?VUtDcXNtTEIvckxoTFFFQnpFY3ZZd3RyMXZFSDRXTFJTcnpseDk3OVEzT3gz?=
 =?utf-8?B?VElIelN2aUsyZ0ljQVdHazNreUpnU1pVVUNYSjhzSnhPall6R3grTGEzamRt?=
 =?utf-8?B?ZnoyS2RTbkVYUmNnV1dNcVFZb1UxRUdDZ21TWWExSTQxSVgxaGMwWjdUbW5O?=
 =?utf-8?B?cmlIdFkzTkdhL0VySlEvOEx3b2F3WjNXZU11UDVPMW9lS3FybHE3UmplMUFQ?=
 =?utf-8?B?T2JYNWwwcTR6aldURDZqME1udlh1bHFYWDM4QmcyZEVkNW9aU0F2bUQ3MWcy?=
 =?utf-8?B?TGtnbG96OVRTLzRXYVFOT2FzQnJrZEVScmdQU3ZnY212UTdkbFlBazZBd1Bm?=
 =?utf-8?B?K2pKTFpvcXVsYXU0eDk0aFBPTTB3Q1djZ2x6UEl6YzdBVWZmU3VuVmtXbGw5?=
 =?utf-8?B?WTE1VnJuYlVoOWFSTlVzcHUyaS9hWC9XS20xZ2xMekUxQjkzOVlZQlQ2cDFu?=
 =?utf-8?B?YXFIYWJEUUhJdTVmZUtNN2JlYk9yVEhLcEUrZzZqNldCZmdoWjh1aFR1dHlj?=
 =?utf-8?B?aHZnNzdaYjl2V0ZqN2JuVVVSbHplNlFjcE5Zbk1QRmZxQ3RHZnFwc1FwUDI5?=
 =?utf-8?B?clEvZmtmZTJETEFuZkdJMUNNdFE4ZEpzVTZFMGUrSXNacjg3ZExhSy9CTUoy?=
 =?utf-8?B?aEpUM3pXY0JNclhZQmFsQ3gvb0ViQTZ3WVduV1JTbVk0U3lhSlV0QkVzM0JG?=
 =?utf-8?B?UDNubXd0SDQ3cGdtbmtwNmd2V3NXRWJXcDRqay9iUGdTUmpsc3pnbWJxVlRL?=
 =?utf-8?B?L3dlRHh0cFhKTHVSSGloM0dqNCt6UGNBbHpaMmhYNzA0UzNYa2d0OTdNaDZW?=
 =?utf-8?B?Tkx3M0tUczJLb1FqSGNPSFEySWNNWlprVHNFUmtwMVh3b0xKRzlhK1M5Nzgy?=
 =?utf-8?B?dDFlV0RCTUFGeHJMdkYzVDJIbm5EYkluTXRpYUhWaHNDSjgvSnpDeUFXMzdF?=
 =?utf-8?B?T2dNY2FxY214NHhOcm5OYWlTbEJHRzBLS3I5OHhNcGxBZ3RXcks1UlBzd0li?=
 =?utf-8?B?N29xM0I1QlZ3OHRxWmFVNno0WUVGdVZEL3NmMXRtMUoweVR4d3BJcTdxdUpX?=
 =?utf-8?B?N1BiRkdvSTJmalJ4WDNvaVd6UkdtRkNiY245MHlSVk1NWXNjU2s2K1dnekxr?=
 =?utf-8?B?bXNqTlp0Q0ZvOU1lbTRlSXp0R1BZZy9NOFFXVkJhVkYyMGo0czVyQmcrQUpy?=
 =?utf-8?B?WDk3RG52dG9YbVVhYmFOdFpEWlNtYWIvZVNpbXdndCtsUTM2VzJzTUJhcS9t?=
 =?utf-8?B?eDNWbHZrZnJBU21ZYjdWaE14Wlg0aXB6SjlSTmhoeGM2bTAvV3dRdGk5czRE?=
 =?utf-8?Q?6MZJd5Vm1Mbf9eZY=3D?=
X-Exchange-RoutingPolicyChecked: A48WbMG2Wz5a8+w9fgUnZURt1TAPDQGL2ud2wGsK7hXkBtW4FWY582SKvc45TV3wdggYAq5NM9NIBBOauKg0TwTEC0BFirWL8URZfPCt1417HVfzdD0rNO7DkVw7juAigvkriZ3Fiu8+QhArbbSSbLrU0gRgLRjoeQMnDW+5MJDsYzotZDtys9FzOo/tDQxE9RitGa06CwYaCBqQ5WX47bddf57WU+GM5wwpu5Fpg2nwUcssY2Gf5G3iL5aozIQ48GsVW7xVBp6mJqOnJ8eWoy51bqLfgHhHB/yIT3AcExkJgG2oqB+rsiBTPecCSVKmxzHEiOJxTU1HIjay5ujoKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d2c0828-b991-4f4f-bb52-08df4ec4a54d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:31:00.5976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6XgzwhItEZwsi3I+mIXVC2yIZu+aXl3e6MMXfRwafroCFiNHyM7jAeEp7a1KIlc/PB0Vqm4tUWvXcMdVW1s+AA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7668
X-OriginatorOrg: intel.com

On 30/11/2026 05:10, BenChuang[莊智量] wrote:
> 
>> -----Original Message-----
>> From: Adrian Hunter <adrian.hunter@intel.com>
>> Sent: Monday, November 30, 2026 12:36 AM
>> To: BenChuang[莊智量] <Ben.Chuang@genesyslogic.com.tw>; Victor Shih <victor.shih@genesyslogic.com.tw>
>> Cc: linux-mmc@vger.kernel.org; Sven van Ashbrook <svenva@chromium.org>; Tomasz Figa <tfiga@chromium.org>;
>> linux-kernel@vger.kernel.org; stable@vger.kernel.org; Seth Coulter <seth.coulter5@gmail.com>; palliprath@chromium.org;
>> Ulf Hansson <ulfh@kernel.org>
>> Subject: Re: [PATCH] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and restore hw settings on resume
>>
>> Hi Ben,
>>
>> Any comments on this?
>>
> 
> Hi Adrian and Athira,
> 
> GL9763E has been in EOL status for quite some time.

Manufacturer EOL does not mean anything to the kernel.

> From a code logic perspective, this seems acceptable,

No.

> although that does not address any potential power consumption implications.

Please consider reviewing the patch.

