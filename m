Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796381617;
	b=TGk+D0XJ2Ni93GKt7HV/2hQ+YXorbaxJWlHNePmQw9nmJTFb9wn5/qFWH1K+qcFSsbgo
	 VBWFHDtCxy1E0irfYzRpC9rsIgG4NY4pf4L2SYBUenYZZbITvuzV/IPhPJiyWW/CkK5rp
	 RNze9MO0vjW8v03Fy+t0ZuN2xyCtaCVvITnGFjo+TFscu1XjOrOuISWFHytI0zYwfbCZ+
	 nnz/DpJgQ8mAOqQbDT/EoONxhz/KXLgm/b7fBfkZlUmeXKF1HNF5cnpR6+MrppIqPSZb8
	 SCn8fqgtaU61ObBwDVTkUKwEyVcrFM4n4vkVymLEOHAUV0j2AENGRcClX8Nd1B1W6Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381617;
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
	bh=Awd95U0h43XKZ8wJaoC6SW6ZlAKDCULMq1/L0zYiwBM=;
	b=d7vBzxoMvICZBrWO+B0LFQq4i8jdH1qEWmVzG7u5KDiDJckp+t2Aeb+fQmslWCwLCLf2
	 /L9qkfSk1b4sfAUqZRhP7/L8/z2Ax5SDTa/keM1Os6Wv6AVre+ANlLG2GXjX4w/+a8Umy
	 tbsvBwpZPHCeannPOwBcYKO7f0Bxbt9UxOS91muXTFOiQCYA6Ko8K0FlxZj5kzMK1NHh3
	 38Pp0kasTTvHYTYlXGwiZsG+9zaJlu0khdP76LXrx+yiURBTrMJ6Hct6AmeV4/kmBFhH2
	 Mi2EmKzcdG6DST7J0jBuKBkRYW1LooePtJbdOZZCVJfEjbe6x4yBTG0t4YsyJyu+LRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqe4LOl5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE20606A322;
	Fri,  4 Dec 2026 10:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fqe4LOl5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796381616; x=1827917616;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Awd95U0h43XKZ8wJaoC6SW6ZlAKDCULMq1/L0zYiwBM=;
  b=fqe4LOl5Lps73xjxZjLTFsepeKOIjoflx/tagaqkSj9/MoMzXb2fdXjh
   AgE7UqD55g63JSMuoa8oJJZHtYknhKQyL4T+RT/7p/4LZvd8z1W98+6H9
   yNzlwX2UXoX4iu3Pn2Di0JNhN2de7Na/OE9qK2nEhDsZP+SafGXSXkb0K
   pGX/eudNFSAxdqLlnR4ouIM1sbw53MrmApLWO7Sap4QY1bwvxS8YjPpjK
   J3f75NWb+3oKjKbGLcyHWEExysLgnB6pau77r+FvAxyAZh/b0K+9mEdRY
   nvYm+yTElMPZgnQ+LbV4MMx/e2oIahZ5Fd2viVjtk+aJPLma4eFX/i80r
   A==;
X-CSE-ConnectionGUID: Z3DdOvfTTe6qo+HeNeKUPA==
X-CSE-MsgGUID: xzNq+vQZQHG6nDAYkqKrow==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5217269"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5217269"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 02:53:35 -0800
X-CSE-ConnectionGUID: jlCgPwBsQIOp5m1QhJg6IQ==
X-CSE-MsgGUID: g7MwZdYkQr+tdYfOOigBCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13961150"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 02:53:35 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 02:53:34 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 02:53:34 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 02:53:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H/l+3XuxFsOPQG3seocXw00eaCFqQ9KbfL9fjtZSuB9dJqwn5JhiuwqJjQzVqRTBo+1ck6wHvtUK9IwOYFDeRE3yS6/uaN500LngDNFQMYdQ8bYg1UPnf2txLcdPlsMUIwZLvtmhx0Fst/pURpEzh/50LT/6ZHEdbXAhzPcqt1naGjNmel7CqXNiiT/+8ehfKN7B2GPxsmpk6n0BdXrdvZ2s1+ZgoYeBqOWkF9ANwAhPJujeJ/4jDxLxV8PWvjS6Lceg1StY3mAqfjZ/2ustOzGJ/O17RBKZn8EyZZfcg5N7RsxlzJ+3wYy9FHQLL6yERkwYTWq2qPapG7pBYETPqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Awd95U0h43XKZ8wJaoC6SW6ZlAKDCULMq1/L0zYiwBM=;
 b=lYVtC7XxujohFpiSMOzpzt5kOzC0xFN04PfWSMK2f5Z2MY/jRGVB++T2FNSkfTK4z3qvq5F4rs+fW3st5JosDrYojR76Vtv7WtCEXbSsJTSsLzpRTzU6OOLijNOmJbeXsH/JJpiMmnQq3OXI9TD9KSUI/8XH+AKsQ7NoMqTGxy6q484eMlXKbP+H+3ygTFnYSlc/ec9N+Xuqmd0S9AO6V10mk8UjyaJB6ZLVAscn0dWEfJO84Ud8opQGzL6ThkYuHBfwbqwD44g3MG7VVScGzfqKhYUrhMOXbbj1WELWsvvMbmADaztfRsxSyvM7aWlUf6fZE8PqQHQGFjIW3QLv+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM6PR11MB4626.namprd11.prod.outlook.com (2603:10b6:5:2a9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:53:27 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:53:27 +0000
Message-ID: <2627cb5a-a67f-4d85-8c7b-d8f8382ebda1@intel.com>
Date: Fri, 4 Dec 2026 12:53:22 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] mmc: cqhci: Log error IRQ details and card R1 status
 on recovery
To: <palliprath@chromium.org>, Asutosh Das <quic_asutoshd@quicinc.com>,
	"Ritesh Harjani" <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
CC: <linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-1-404b8d26fdcc@chromium.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-cqe-recovery-fix-v1-1-404b8d26fdcc@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DB9PR01CA0017.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::22) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM6PR11MB4626:EE_
X-MS-Office365-Filtering-Correlation-Id: 85e9ed01-6fd2-44fa-e0db-08df51f4d350
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022113327099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 2MW6/QA9tj8TJs1dlx9XYan81aGO4G6c/oDALqEWKaNWeq9Hd0sJufWFrsku1e401b3en0etoGNsIiI7qUh6P3iCCJgVzY9absJ8HaI1OAvAqgpZBRB57bbO1xLnGd6RkRzXgiyOeRsYklu5Q4+z0gr8RDA6odLju5zBWcQhTspQZ1DlC5rQH2UzLuP+n2UITtuZEXhS4FkDyF0X9/IjVg0LlFJwPEe13ZqGqAWBHCH1uCfPAFZjfEee0//sqS8NL970NMxKrY6YeQoNqVZjprcFF3gDscf5ikZp1M0wpJQLefEroWw/GoWW/Bl/FyTHXJL0yzlwjZ3BSdGhjVxQ9B5t2D+LlZso5Fw8PVfBvHGQqhrHIZYFhZ5CbbbngnlNqWfoGG4xEoht680i22lA5oDxtemNlGZhRYYLO4JOuu3BZTkQ4vYenbMnGHc26KCoNYQC+M7+J1i7+ZHYNZ+o0EX9IpSJiBuv1epUIJDRrS9ERVU4qDEFRAMmv6H0Yw7yNr19Phh6XW1YLs4mE4wyM2r7WuUIDD5qxn7a6zlh26RnX2DcxYT03vIADiG0F+39Xo/xmzJ1yvdq4ZzhR94UagzftmydJ1TuBTq/Cdwi3qxomeLd3FaxR4PIoUQJfx3x9gX60fpe/5A9UJyKk486SAOhqxHYZL6byhXTGX55QYM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dU92ZnJFQjZuckNsL3doR0J5RjBUNHY5cUhScDhmSFB0bitJTENXMDBUblkx?=
 =?utf-8?B?elhwd24vVW9xZyt2eWZtTGpha041TUNScUhJQ2ltM0hhVUFaMEFveXkwc3Zk?=
 =?utf-8?B?a3hhaG9Ea3h5Y20xZGVvRFpibmFVUUs3cGZwRkxhLzQ5a0pQQWhTSERFZFJN?=
 =?utf-8?B?SUkrOWJidmtlbzc0RE9JRHgyV0ZDVTVjZXJNVUNGQzRtNDkwcyswODAxNjhh?=
 =?utf-8?B?TTNZQkJwcDVxTUlyTVpXb3BKYkcwS3FOaVJJOVhXaXdLRFk3L0tYSTM4VjR6?=
 =?utf-8?B?aHhseWY1bkpYZ3BtbTljU0I1M3A5VE5UaUViOU44WEtTaHprMUZoSVB4S1dP?=
 =?utf-8?B?UTRCckszN1RyVXdDWjRRS25qckhyWVJoVjNVRkVzbzJqdmVjLzRhL25OUFgy?=
 =?utf-8?B?YzFVQ0JIN013S2hKTUpsMnJCaTlpd2NWMFg3TGJkb2tsNHpNUmJBUjBGc096?=
 =?utf-8?B?cXh3cWZ4MVRXNWs1dmo5U2RScHo5b0tabDNZd1phYjNIMkh3NzdSS2hPQzAz?=
 =?utf-8?B?VjdqOGFOZ3ZBSVhKc1pGTFkyaU9ZSGcxVmhJdFR3cVR0SG10SmRzdi9mNVhl?=
 =?utf-8?B?aGI3OHRGSHF5ZjQ5ejBmS3JUaDZiM2l6dG1BV21ITVNGUG1oUU1pTjBNd0ZS?=
 =?utf-8?B?Nnk5c3JZV2hjZFZTcmxnYk5JVmRhaVRoMGhLVml1RVpHWlU5bWxwQmRjcENr?=
 =?utf-8?B?QVVWSng1bGtkY2J3bTlhZzlybkU0clcyNU9mZzRZSXRnUDNoZWcrSWk3YW9y?=
 =?utf-8?B?UVVreCtPNnUzdnh5UVpXakt1R3pLZXZTUlA1V05MdEpYeXZTbzZKMHAvZFF0?=
 =?utf-8?B?UldkdUl0anI4OTE5ckR5THJETnpYQ2ZncEZtZWZSS3oyNGJpdllBV091VHpP?=
 =?utf-8?B?Rk90aDBaRUZhZ1hxY1ZVNi9LeXUwRGRLVUFoaDg1cTlRS0JVTTV6ZUdWYUNy?=
 =?utf-8?B?ZXNzNi9zajM2eVNuQnI0NmRPdkpZM2daN3ZVTjRkRTNCWGpHVFRDRG8vVVBw?=
 =?utf-8?B?ZWpYRmZhTERlQlFydThiajR4MlMxTUUzRlRTdCt2c0hMNkJWS01lSU5jKzZ5?=
 =?utf-8?B?a09UM1l1N3kzQUZBL3h2UFRTUDFEZ0lFbjR2ZnNrT0xDUmJNS3kzVlljalJ6?=
 =?utf-8?B?d0IwNDJwdmFTN0tXR1E5YTJFTkZaSENYVkZwSFRSVENzWHlaMlQvVDRtRXE3?=
 =?utf-8?B?aFozOE9TQlllSE5UYlhUUGUyMVJtQWQzbHQxdE81RUlxS3FtMksvYi8wMVBk?=
 =?utf-8?B?QnphODFXeERSUTdkYndWbWN4TFA3TnBMVTkzMmZTb3BtWHdwcWc4a01QTERL?=
 =?utf-8?B?VnhWd0QvMkdwZStNWTZ0ei9yWngxSG8xWThRVEcvUUJNRkJGemIvQldYbGI3?=
 =?utf-8?B?aXY5bnM5TFhxYjRwSDAvL0dNZ0NVRHZpK1J1eFRycGpnVFdzcEs3dkhiSkda?=
 =?utf-8?B?aHRUNEV6Ym84aEV4RW9QUU5hUG9JTU5LNnlOVVhHVWJZK0R6SE9qeXdsTVJ6?=
 =?utf-8?B?MDZvU3lPOFY0VUg4SzBvM3MrdlhySisvNFVrWElRMVc2c1JkNndqSGlkU0I5?=
 =?utf-8?B?cVN3KzZiemEzRUtKRUY0d0RtZ1Ftb29OVjJwQmgzdHRGeTQ4SWxYcGRXdlVJ?=
 =?utf-8?B?YTdIc3BWSjRSNEVyRnE3LzNMbURYbVZBQ1ozb25EQ2VVSVhlOUI5UTVoOGlK?=
 =?utf-8?B?eXVpa0h0TGUrbVVPV3p5SVh0TEYvUlRTeFR3Z1FVdjI0ZXJNNDNpVTcxcHpq?=
 =?utf-8?B?QkdBbC9rR2R1bEowVktnZzJ0SWZZSG1vWTcweXh2RDBVbjE2enUyM1hPcXN6?=
 =?utf-8?B?bC8ydGVOeURLUGpKcVBsVlVRNTVXekJYQzdENTRRTG9vOHZjTFMwRzI1TUhY?=
 =?utf-8?B?U2JXS1VHOStneGxvdGFvWSs5U1B4V0g5bTFyT2xGRXJBNmJUc1RDOWRmazhU?=
 =?utf-8?B?RnRiVmE2UW5tZWQ3c1JNWEJ6QUtaT1MvQnovQlpQUE5VK1FDRmRtY3lBZzkw?=
 =?utf-8?B?MXY5Vmo0OGVWOGxUY0kvdFhhRDY2NnM0NmZRK3NCWVFHWVN3MTNTMXp6U3Iy?=
 =?utf-8?B?NTFOd1U3YjlaTFBuWmUyYng4QUtpUGRlMmlML3JWcWczK3UrZHRreFNSQW1o?=
 =?utf-8?B?RndqeEw4am43bmkzVjB2eTM1TVJwcXo4cUxqY0wyS0g0QkJjY1Z2WGVLZzN2?=
 =?utf-8?B?Ylg3VUtQNDU0RHNzaDJSQXlGWnQ0Q2NiZEl3SjNZQnBrbkMrZzd1dklWeWUv?=
 =?utf-8?B?bXMwYVFqdXNsTmdpUUFySnUxZksxaEIvTkVLQlV4YzJnRm8wdUs2L25Tek9U?=
 =?utf-8?B?RTBDSlpRYjRFZDZIWVYwcTFuazRTbzdWcUJFaE1rZ2MxUDNYSURkNE9DZzJy?=
 =?utf-8?Q?zVVWXllZoBoT/kjU=3D?=
X-Exchange-RoutingPolicyChecked: R47BLt15Vol6ISEkmibmQa6cSJvUvsc/mpSEFSzdGaaM1QSx273xY3qy8hMMxM52OThewKDlOARpL+CZiiPisxqyy/Q8l0aCB+Pj4wSET5eWl3AfkCM07cZlUb1mTZo2MCJIIlpVsHEHHdljtuxTZpmsCyJpTtVwAkYc7Gh+6Ri2PIYfCb3rg1HU+gZMa4tK85/NvV2/kqC34AIUaqiga7HFwMhFrHfDgXQluci04Qmygj1jbMM0yUnOlrVPouN3UWUJOcFabHqFLMeLTCjbnDKMFaemyeR6m4PAMPb9xWGtqeQ8jGdn2H/i3qM6axLWue0O3tJw3y7FaaJ16Cu4Cg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 85e9ed01-6fd2-44fa-e0db-08df51f4d350
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:27.1530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g8rfpACgO1jO340u1ie/6RAG1wU/DF1CPf0HpHkEclxDExi8yLvHQb/nbjp3KlGIChr/PH/IThpA3HiQxBxGZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4626
X-OriginatorOrg: intel.com

On 01/12/2026 19:20, Athira Palliprath via B4 Relay wrote:
> From: Athira Palliprath <palliprath@chromium.org>
> 
> Currently cqhci_error_irq() only logs the error IRQ status, cmd_error,
> data_error, and TERRI at pr_debug() level and never reads CQHCI_CRI or
> CQHCI_CRA (the eMMC R1 card response status on Response Error Detected).
> As a result, production kernel logs on CQE-enabled devices only record
> "running CQE recovery" without indicating whether recovery was triggered
> by an uncorrectable NAND ECC error (R1_CARD_ECC_FAILED), a bus CRC error
> (-EILSEQ), or a host timeout (-ETIMEDOUT).

What about making more use of mmc_debugfs_err_stats_inc() instead?

> 
> Log these error details via pr_err_ratelimited() once per recovery
> trigger (after the recovery_halt guard and idle check so normal I/O and
> in-progress recoveries emit zero extra messages), including CRI and CRA
> when CQHCI_IS_RED is set.
> 
> Signed-off-by: Athira Palliprath <palliprath@chromium.org>
> ---
>  drivers/mmc/host/cqhci-core.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
> index a466cd88b..69b125c1e 100644
> --- a/drivers/mmc/host/cqhci-core.c
> +++ b/drivers/mmc/host/cqhci-core.c
> @@ -724,6 +724,19 @@ static void cqhci_error_irq(struct mmc_host *mmc, u32 status, int cmd_error,
>  		goto out_unlock;
>  	}
>  
> +	if (status & CQHCI_IS_RED) {
> +		u32 cri = cqhci_readl(cq_host, CQHCI_CRI);
> +		u32 cra = cqhci_readl(cq_host, CQHCI_CRA);
> +
> +		pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
> +				   mmc_hostname(mmc), status, cmd_error,
> +				   data_error, terri, cri, cra);

Might just as well put cqhci_readl(cq_host, CQHCI_CRI) and
cqhci_readl(cq_host, CQHCI_CRA) into the arguments list.

Also, we probably don't need to optimize the error path,
so could have only this version of the print, and drop
the 'if'

And it feels a bit redundant to keep the pr_debug() as well.

> +	} else {
> +		pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x cmd error %d data error %d TERRI: 0x%08x\n",
> +				   mmc_hostname(mmc), status, cmd_error,
> +				   data_error, terri);
> +	}
> +
>  	if (CQHCI_TERRI_C_VALID(terri)) {
>  		tag = CQHCI_TERRI_C_TASK(terri);
>  		slot = &cq_host->slot[tag];
> 

