Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287055;
	b=12hw8+kiqc8sWrlgPGtxXZWAvV0e2jun0vPgHMMJ23ykp2MmLW936n5bNLp3cO5WO/bZ
	 id4fu2Xw/FO4dCbvzNS3rEyEFvKlhCJe2+nSdaIsMX4MZbArxOdO5DhhEVaAAGKi2jGso
	 wGTwLvIAWjXeuAb6r5L+V2iZHXLelZ5QyRe3H7IrXiOxKtsZHX+Nk/cxxU8jP6+vuX4bV
	 6L0O9WcDq11QFhWQDhix1wVQ4j/BVFx4gXoStZPbghKbOPPZc4jD+aTlr0TgfmhCWNnPh
	 NAvWCh9xWBj2vVqQmadIRUNmBUui1D76WfYs0C8i6mriMlwdjqAxNxpLCO7aWtDXFWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287055;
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
	bh=9IrW97M0ryOSXDldvy0ULBJtnBgnKKg9qdiWtEaOVII=;
	b=jN+mExoIZjE1jBXHAiubhuGLWm+i4BqBKx78KhCBYNKacT56/ryPL6vbH44Nyv7NWZkN
	 NLPHoQgR6v0ctxGRo+io1zN++mB7kurbaBjOZY1tEh6iuMK7WE7/lu+Ywy3solxCBw+Ue
	 dHAlKYXUa7Nsm1dOuKcBzpMPES769/QLa60ruAjO4pP++PFPV4vlSDWt4THZI/7LN9M6R
	 fY5P/Whlwlu5ZZvOJjrhPTSHDrc3vffiZFV52zByJAt12ZZkJ+woEvaemwxW9u1u01L4J
	 nWv06izDtPDWxTzlHmpuB9cXlOC4UxPIEAvK3EoyUCXeGyMJ5VOwvwF952ZoVFPqWEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XddxnNhO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA10606A332;
	Thu,  3 Dec 2026 08:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA10606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XddxnNhO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796287055; x=1827823055;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9IrW97M0ryOSXDldvy0ULBJtnBgnKKg9qdiWtEaOVII=;
  b=XddxnNhOQtNLEoNLyH/zRaOYXLOrvFTadpBPMiBf9BXEa30uG67Qy/kt
   zFJweEtNGFrMPf+VsM60DP9Tjah+Q1YX54Vv3jhRuTTRqJk8MlFvEVgvi
   q7yRw3+xofY/9Cch2ucUGrCNbPUvAuXAVfzEGPZlfSwuVn9csjVr6fYiW
   79+sIU9i71tIE3x/EypB2oPdfacW4nvvkVm/T+AeC81auG58CuHdZtnFV
   ynGtBDar7EmBP+3XFFcRIEglU4MYLf79lTU/ZX5ASFco0vI7v218Cwz7O
   MeDRxyLZ7wZ1dd4STxNCpsoI7UC9hl9fP8orffV9YtX8XthnHBcI5m6eC
   Q==;
X-CSE-ConnectionGUID: qVQ863tnQ0OKx1SKexBZQw==
X-CSE-MsgGUID: W8mjJ2JvStOXCD2fQ6SvBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5155372"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5155372"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:37:34 -0800
X-CSE-ConnectionGUID: 3hHA21GNQleSihxr0lpCeg==
X-CSE-MsgGUID: +gZhVZ7RSyiGAAj43/bRAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13691409"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:37:34 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:37:33 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:37:33 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.31) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:37:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fz/To34kTzHZTMAThfJrEh2PvthYu7QY9EyczCIaRpDH0TKDdU/Uu0tvSTHfEbibaDvVcwlnP/2I0/WRcYfO3t0HUoxvGSDfvM5W+/w6gbfzDV909RwRxlcdGUIJfAqlOG6mIfdmVpFmaK/MQNpSg1sVi7sbTqhzT6YmAA37Co7cGZpIgdjNh/l8VSi1I90IOAl8otyhIeFoXFteEr78ulUSw3qj7ab3Qn/LrwsALe0ZOT4xji0QQRxtQjSpkpHYHf1FxuL+p5q0c9AxGa8VlimlSrNmt7FJ0pNRP0yxvfWhLSrj42YZFfv00o4sITybXdMvYSdFVwXrHLFXp1c7Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9IrW97M0ryOSXDldvy0ULBJtnBgnKKg9qdiWtEaOVII=;
 b=jWJY11r3CwjV8u/6itt8WbCZPloVUI0VCQWDybqQS5aYVCqUqhwY0b2ZI0R5OYrcabJRCRvsUU6jNkNNnUNl9fjHWIylveSiL4qZTE4etq4U3w03g15EhdaD/wZDH/9qiTuQaq5RlYLdaASZajpE9hil/X1hcSpd7ioKcILgIJJu1NZMTxtgoF9rojiZiXJzq1L/VQJKCglWSmDFC1QE1T5NszgU4nhmtoHyc9E5kJQLR5EV6mHeTIbga2hr6CxeMV2KD3xVxaNeqOrEBRrtWfEL4q+BbsTwdKNTGVpsw32Kj5WVQ0BUFvZZCSzZ8fvdgOtZzYyMQ9pFrc4LOBunLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM4PR11MB5261.namprd11.prod.outlook.com (2603:10b6:5:388::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:37:30 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 08:37:30 +0000
Message-ID: <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
Date: Thu, 3 Dec 2026 10:37:24 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: sdhci: Use named initializers for acpi_device_id
To: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
CC: Ulf Hansson <ulfh@kernel.org>, Ray Jui <rjui@broadcom.com>, Scott Branden
	<sbranden@broadcom.com>, Broadcom internal kernel review list
	<bcm-kernel-feedback-list@broadcom.com>, Hu Ziji <huziji@marvell.com>,
	<linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261106-acpi-mmc-v1-1-00934babd69e@thegoodpenguin.co.uk>
 <2ba59618-e537-4593-a840-744b2f26eb4b@intel.com>
 <CAA6zWZL1bSYNkOsRpANDwHSAK+Cp8GvbXnNHiP9fecA3ZP+Ctg@mail.gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <CAA6zWZL1bSYNkOsRpANDwHSAK+Cp8GvbXnNHiP9fecA3ZP+Ctg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB8PR06CA0046.eurprd06.prod.outlook.com
 (2603:10a6:10:120::20) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM4PR11MB5261:EE_
X-MS-Office365-Filtering-Correlation-Id: 8371fc74-2cdc-4871-3d4b-08df5118aaf4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: Sv2QTXbBkUym7ssDeQ3d3bbGo5PSeFvUfz4XCyEMMhza6KWNh8LGGzBG4hlynSnfczbLbMtslEJQlhLwak7u6tUgRbZ75eAQqhZ5oM+mDKTXviD0OeQ2WE4sgiiAAczWwu7C7QpuhMq+qljrtFPadDOkbKGDNLn1QlTctv93hNs500nlo72XRWxOYnAdqof8ucGW/LdTAV0bWQxV6vhYkF5fL9TcAxcR4dAkH9NwT0j1yjQnNTEGU2cz4SA5j+Smyu8uqffmMWWg8Oy+KvNFQlA+4WBLZqDj4w6rRkGJMiptRiEhPCTlAMa3UCy01PLZCk82px1XAsn178ATjg5illfpD3Dvx8XaVTBQ20+A55LYyOhyEaeCBXiij9uznW5WAcHmiUlzArpZV2pSoOB3LERUARtN+tjna3lAd2y/MM1Fyk8ASsZoK7EXStPME+9ZGPDxXr4KPt9DoRuspb+IC049hf14U5+b52tKf4WIPA/dujTw5dmtn2gvOzwwZ8wDZDTX26WE+KNVgwHAdO/Rx1P6S3YqV3Q1n/x6ps61JFPDnm9TO6E5DmKfz0PUoPNSvu+yVjy3oDDbHSn4+EN1GrSQV3GY8gIQ/75pus8lhkA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MmJIQlJmQWtCb0lPL3k2ZUtUQlJjbTVwNEd3eWdGUXFZcnM4bmxNRHRzZGxV?=
 =?utf-8?B?UEUzK2x0aDVjOEtDUk4wWnIzeHUzdlB3akZNcGEzMlg4eThDSDdrbTZpRWRu?=
 =?utf-8?B?MUtCckZhUWNwTlkzVmpJUUxEMkNHS0tEdFRLVmpRbXNIS2U2RVdwTlJJTlVa?=
 =?utf-8?B?OXlTZHRMQTZJMnIrL1prOTV0MVBtbDliRDh1UXNjNm5JOWpKK1AzN1RzWDg0?=
 =?utf-8?B?V1lVREF0T0VSek4rZ3J2N05TLzNMWndNekIyYlUrdWV2VU1rVG1UeEk1Q3RK?=
 =?utf-8?B?NGFCb2pYODY4MUtTRHJNU2tFVDRIWWlreXdvY25SdXM5S2pLNXM5MmM0WjdC?=
 =?utf-8?B?UDhGRjBFNDEzMmlTejc3Q1hON1FrOGVHWjRpVG5GaVhuMkQ0UmhGS0t1ZHdF?=
 =?utf-8?B?ZVM1ZzZrUHdaYXMvd3NLWkFCOFNnaFRsd3lDN2Z5MVd6M0JZYnk2V1lkZUg3?=
 =?utf-8?B?eVE1MmQwQ2RXSDRrS1JBOE01aEtVbDU5VEYwY3FwYXNHb2h4TnFTaW54S3Fj?=
 =?utf-8?B?K0pGMWdtbmFWK1VhdkFyNXhteWlGZTZWQWVVcGIvQ2s0ZFpoS0poaEx6Qk9J?=
 =?utf-8?B?TmNIWEI0S3hnU1VpL0JKd3NFUWNIRmZ2YkI1R3RINmswaE1sS3dvK0NpbDcv?=
 =?utf-8?B?Vjc5VC9FWGtlYlFwTVBGMnltQ3lad2JIckxoTjRjaU9HVWo1Y2dLbnpoaVR3?=
 =?utf-8?B?SmJBbEMyM3VIZEVteDlDbVRQeTVOa0FsWU5STW9sejZydHc0Rnp2ZEw5bGRs?=
 =?utf-8?B?UGZhanJONzlDY1BhTjZLOWpKcis2b3BMOWptN0MwbW9kMWc5WWxPRmxKVExC?=
 =?utf-8?B?L055bE1Pa1RzWWR6dDg5aFBZb2VzSFBCUC9KMHQ2aDRGZ3orN0dQazhJVFlD?=
 =?utf-8?B?aS9BeGk4b3Q5N2hqdE5VdVdQNXRUNDAweHFzcktKbnVQZGpSWWN4amI2c3lB?=
 =?utf-8?B?U3lKdDhMYmJ0WFI1U1JneDNheWhOeUh2UHkrcEVjblpjMVBIaEp6ZnZVZGI1?=
 =?utf-8?B?UlNhMjVSMVZ4OU5LVU1RaHZsK3d6OVdVYUl0L3dLQllodjJxS2w3WVpQNUdO?=
 =?utf-8?B?OTdRQmNyaCtZdytjMzcxYmNERks2NWtHK3YwZnI5TThSRVRaKzcyckdwR1Uw?=
 =?utf-8?B?WEVyT0RPeXdZVEpZZlRBQThMUFhucmhRZDJybzZqTHJxamV1NVQwYU9Vd0s5?=
 =?utf-8?B?dTMwQ0wrRG82bkdSQ09hVDR0UmNib3B3QlN4by96M3JvSnplOXl4MlA3dUhJ?=
 =?utf-8?B?QjlUaVphb055TVRLRmpSdFBpQnVTQWtFTzZIaUN0NUV0bzUvZjk2MElQWHdZ?=
 =?utf-8?B?SldYY0JZRXYxY3d1eWZxUGNoTU9rYk43Mnk5Q290N1FOV0IvdUtvZU4rcmZ0?=
 =?utf-8?B?bnp0QStxL3NSRXpXUHBQdnN1SS96TC9Fa0xBNEZzRnJJRlRnWHF5WDl6QUNk?=
 =?utf-8?B?d1Z6c3FqWS9LYndmNVVISDlIMUFxR0hOZXlPWkdMb2NVRGtrSjQ5TVBGK1Bw?=
 =?utf-8?B?WFFXMzFic2ZEQUczaUVyYXJncy9yeE1RdVpzeWZnNTFuclkvZy94eW5SdERn?=
 =?utf-8?B?THorRHVHNVhNSDF6Y3FZUDFzV0VqNDYrek90ZUR6eWdSZml0SXE4NE5kbVhO?=
 =?utf-8?B?TTAwZVhsTVdUcHFhL0FndU1Uc2hSZFJISWlQekh4L3RmaDltK05kbHc2RGpX?=
 =?utf-8?B?SnlCaG1mcCsxYXM2WjhtQTZTekpweVpMbUdKVVpoNmR3cmp4K1o0MWszUzli?=
 =?utf-8?B?ZFRGT0xDdEpNazNMRDA0SmdNcStweVcyYUxwL1hIK0N3YnVMOVZBVUxybVFz?=
 =?utf-8?B?YVQ3anEwUlpSVzVHR0NOQU9jQTdHNzJSU0crejJjQjgveXlUUXBUeGxZeHZD?=
 =?utf-8?B?aDdQbS9JbW5SL096K1FnNDZlamRDT2JLZnNmVkFZSnB4UHFWWUZ5ZVIzV1VH?=
 =?utf-8?B?ZTdpQmpSeFFIL2ZDdWlDNnhXKzMzSjVKekQyZlF0T3Z0SC94ZVBoQ3BqcXlD?=
 =?utf-8?B?SElRdXdPRTkvMG5RanJ2dzZGUUdteTFmQ3JZc0xKMVIzRmRiZVh3dWtZY2tw?=
 =?utf-8?B?WUJxRk9jTm5DUDcrWEZGbXdjamRSVnBRNUtBLy9zNTY4T0dUdXpXdUlaUmR4?=
 =?utf-8?B?YWNVVU9yWFpwelQ4a2xzRkoxOG1wSDg1VlpoT3NnMFFxa1IxcWFpQnRCazVB?=
 =?utf-8?B?YllTWUZTT3VuZ015R3pmZDgzaTdza3Z5SlZUenFqZDNqTmpKenA3b0NOUnNJ?=
 =?utf-8?B?THA5NlZYbVNQUEN5RzIybGFWaHBFczhJa0ZZcFR4UWFLeXNTNHBYZEVpamNC?=
 =?utf-8?B?eDc0eE16ZHFaTWVYNlc4UCtKZlVRWmJrZG5ZZUxWa0hDUzNXb2pVeXJjbDdt?=
 =?utf-8?Q?Oj7JjF3yJU0Ht1a4=3D?=
X-Exchange-RoutingPolicyChecked: UkYB5XR4C8ntmdNly0WkELy4XlR4vNNrtLL4vMkNHoP65PTiDeuQM17vLO0ZegwAVorCvGYdiQLbxP37k2R9KKKNBjph0QJ43o8wVckSPdsj8l70QNDI/FvJfxd3bwM/ruXcTqnFcGfkpIj0kivdU29kx0cY4yYbC/9ub2GEiBuJIhiiWY1DOA878MU1VnIILhtxtofqVGYoovhnJ/aHOZDrk5fONGcScKSGacoLD054m0ZN7QFxRj4YwKqYsdKBZYtFRwAIXbu8sWHOmUSExsXIxf1Zouqz3ssZQ2wvhZgwJ0JVVCRVZHgtzOalLX1u629BmKJDHFYpHJvpl8c+wg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8371fc74-2cdc-4871-3d4b-08df5118aaf4
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:37:30.1516
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GhgUUyuUAHC+sdHp/pF2b3jheVFROGbzWE9fHLWtgiIJlgLfMsN9zHp0C7nhKocM4M8jbn8ZSe3EA5LP2e6zDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5261
X-OriginatorOrg: intel.com

On 10/11/2026 11:25, Pawel Zalewski wrote:
>> Why is there a different explanation above the "---" than below "---" ?
>  b4 will put the cover letter in the dropped section of a single patch
> series, for more information please see [1]. There is no requirement
> for them to be equal. The answer to your question is in the cover
> letter itself: first series is a refactor pass to allow for the future
> intended change in the acpi_device_id struct to go ahead without
> triggering build errors. Describing future events in a git message
> makes no sense to me.

Patches routinely prepare for later changes and say why.  The commit
message must be able to stand alone.  Yours goes out of its way to avoid
mentioning the actual motivation for the patch.

> 
>>> Unify the list terminator to have a single space between the brackets and
>>> no trailing comma.
>>
>> Why?
> This seems to be explained in the paragraph above in the commit
> message? I can repeat myself if it's not obvious.

Removing an inappropriate comma is ok, but for the rest, is it a
documented style convention, or gratuitous code churn?

> 
> [1] https://b4.docs.kernel.org/en/latest/contributor/prep.html#what-if-the-series-only-has-a-single-patch

