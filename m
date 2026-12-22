Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797967325;
	b=tS0FtOoa2RsylrusakbIbHuCqo+fHCYLTqNUqA2ZWeOHxTd7OrmQE2uBXi1XrtKzaZth
	 d+mBYbp0olMh5TtF/zLFI87rEG/dWgyO72v4EEhSpKhCqM5Dstaj8e+fegdqeDt6ZoLqR
	 /eEfIA/dmrENvFqKWYmWnFk9+9H2+nki7JUliU74nx1ErFLfB17obkGtBWjdKb7/eq6vx
	 pPqkgceHQoOsJ0k2ggU2Jq0D0/8kbAm7WDq8OreG1PCMdqTDz4VFhvLnUQ1yfAoHylVeO
	 yElVbP+2dAAC0lNygLiOVcurwmxGAvdv88U4doPaXcTEFLjlQF9hZ8rcESGDAn5fzTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967325;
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
	bh=HasI8aacv0wV39Zg0AHRbWoH8dGHn+VVSkxFSNhFvr4=;
	b=EOU/c/ObTpbScGdXgxTQstwUtZIJNLgCKqNK1GoWh1709gS6flJLGB8mqK18RU0DIv6X
	 9NPzf1E8rd5qy/uhCmRAaCAETN5jBp88LL5ObOjBjrXGTCd0f85VRLtBKzLYkj69s790O
	 r79JvdBXTJIkJy2edwyzDYh0vLaIkfMmTXhwIV2DNfNKwQDJVd7qXRgtpkwGnVW47+klK
	 P77FXAJkBllfzy4H6k4g8M6zq74UrPCMBsKO11By5AiuYotrkFQSbtXVlkLH28qv4uMDc
	 LlnmC8mFF1QnwRxyuALAuG6keoq2LvLDT0PvhHErHqewvCHE6EBg5HVnPPeU9CY3Y/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iu7XrDYA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C6D606A31A;
	Tue, 22 Dec 2026 19:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iu7XrDYA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797967324; x=1829503324;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HasI8aacv0wV39Zg0AHRbWoH8dGHn+VVSkxFSNhFvr4=;
  b=iu7XrDYAJ6NQpkuaR1hTzadjS8Y5Qet9uhI2t3vZT6GEryhD0A2YoFvD
   6TcBZ6oR2qXHINSZMNSmH4e590s21ohz1i+C9R3j7q5F85ZHpiZp2lRRy
   VIyY+zsD6egLiEmNgLjzvz3tyzWe5IxfBhuj8b6aPj4EHDavQM93jowUQ
   dRhFMG0wAHqO/kQOIUEiQUGfN9xN4p0/M7JWSum0kiXEK+KzFgrRzcOzM
   b2+Q2QoScqZjs2G9CIZcaUzBHJ89A6wWflqX+h4YaDuPMqzkisxYmm/zK
   a/aJst8tZfWz/Aev+2APBozSptRGkizw9AheCdecucznJWlgOErI1GD1B
   g==;
X-CSE-ConnectionGUID: OSGLxqfJT9Wy8OJL2KKYzw==
X-CSE-MsgGUID: rmyVnAA/TEeb1iTt3syxtw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7085610"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7085610"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:22:03 -0800
X-CSE-ConnectionGUID: fa/ppqJ/QOWKOiIssWmKnw==
X-CSE-MsgGUID: 4yNCuopmTQWAsQmXYN3ZNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19667285"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:22:03 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:22:02 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 11:22:02 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.25) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:22:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3lN5A768bHMvOqxo0AOjzkmflQxkVQPs8Sdm4qekc4SxIP6Gl1M+GeSdLhfPBhG68TUD2zOQiOm7oxjRXzaSRBgRwma8H4b/mtbrfi7HbkwdSRs6xWWJs8SJ4DzTpBlvUb9vUpBEDeaViI9w3B0XkLnbBHcl7lWOKuyY16niLdy1wMrhGTLLMdxwih80Fk5uyHN2avEr/PHCEp/+oyipxiaDq/mFe7KLlCESrKjYbr6cPRKJAYt9DcKB3CjzVQYZcs8pA7QPW1q5U4om5FrKEeIZW6crLCL95IzCycfzgL1EAxhWUIZxpHTzT6ACyZkjrFQ7V+OHjzIxLp6DGy/3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HasI8aacv0wV39Zg0AHRbWoH8dGHn+VVSkxFSNhFvr4=;
 b=rpPrvVzu8UvIx6J2tCt6GZ85S1iclJd539iX7DIJ+yjqRKz0tkseQkZ4qyVjTYX+DtQKZ1xMHDJh5YWfDaj/KYMuWsN/J1/Pq1+nugQ2NwJSHzLpXa5UQqH+HbX21PYDoWFInNFcCJcMc+R2rQvvcwfZRP7C1POwl4b2bVWCHlUfCvbP4LkSlv7SjALaEelPBNf2tUJNwnJRYgVrAlP9wrJMcd8La99NqBcl1723MFbbAUR8UDX0+8ERj5Lf4fsKxy71PitHcqR+C6Vtz3AQKjRvFpufUxQiK4xPB0Gwki1ha/ehq/m6k4wwUzXZFGhQ1geR38rmEheEDYa6eoDTsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by CH9PR11MB9902.namprd11.prod.outlook.com (2603:10b6:610:345::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 19:22:01 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 19:22:00 +0000
Message-ID: <0a7d9504-ce70-4971-9e51-11a2782fae93@intel.com>
Date: Tue, 22 Dec 2026 21:21:56 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] mmc: queue: Wait for in-flight queue_rq before CQE
 recovery
To: <palliprath@chromium.org>, Ritesh Harjani <ritesh.list@gmail.com>, "Ulf
 Hansson" <ulfh@kernel.org>
CC: <linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261220-cqe-recovery-fix-v4-0-2515595659a4@chromium.org>
 <20261220-cqe-recovery-fix-v4-2-2515595659a4@chromium.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261220-cqe-recovery-fix-v4-2-2515595659a4@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0073.eurprd04.prod.outlook.com
 (2603:10a6:10:232::18) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|CH9PR11MB9902:EE_
X-MS-Office365-Filtering-Correlation-Id: 99a9a710-0fc5-4d63-6b46-08df6060da68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261021123027099003|261022075727099003|261028144727099003|261026121527099003|6133799003|56012099006|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: LX+wZ6F6yIXefwPBDd4RGvdeYULwqLs+H3YtXevlFsw4xsIYwR+3g6XDYgyD0q7EQr3RqcZnTjIlU3a0MdqsdsloH+CzdTV6ZzFAWBnz3P2gA9djZMwYZnJ/LDT5eFNSbTQiuOmNHUOUEjAh5sihKncT/KsPeMr+iIvfksU8z/FdR656p+5Psec1Fn8Ij22ECBe11RI/galaL64Rn2qy5EpjqKG/6DbpsIv4Zo3/ZZmfCn+z09RlqDcBl9c+2NDDbkjtlNiLzcRcz8ap/S5Nzj27zT0uzJJ5u+H6Uhk7D5zF8jGff4MhYP7Q4sWI+i+Qhfre/YSpcsG6G2r0/2Rtori2dh7WAa/dcmIAfRMXAGzrfMeh4G1Yw6ruqx43BT/FZAVPWrdyl4sSS7y3xn9lBYABg8FjCHVwGPU6rUmu031x3Kl/0/V4naDVWwIW4iV6yYSfjCv+REbtCuZYRIcozsg1foWkXd9lyUlfXVX81U5hqHnahSjN3Lt8izNlRMTDYriRlN0Ww+swUn2BmUaDNRtaxGve8WiaVWBimljAtnm4wipi4zCbRq0xT8+LWOEPYiCqcoQlTuJVCElT9gtBd/NktIuxnHC2UkIKHB3YlABNj8ZxjgLDqg5e0vmyRh3Co1iMup8ortoqPr6vuF4QU+BfTdO/n/1liz7QzSyoTNI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022075727099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGhJcERHdXQydnIvMlhsMnAvN1M1eXRoZHptNzFHN1BRRzBRL3lPUk80a1lZ?=
 =?utf-8?B?bE5VTWhHQnJTYnVpVjNUak5GZ2RZcjdEUkl6am1jemdPN1N0RmJ6SXZVeTA3?=
 =?utf-8?B?cWxnN0J1WTZuMjM3bFc2YXNyRENQTUVxR0NhTHNJQURiclVQU0RYL0x2R3FZ?=
 =?utf-8?B?dWRCbzdsK2pRUEJndHZpbDdXNDE0L1Zjd1o2RndNZjlWbE95bzdWYkIvaHo5?=
 =?utf-8?B?dUxHZlhKSFFnTzZLS0FHYmJxMlVpc3k4NlpNRnhJSjR0OHByeHVLZ25ubUM5?=
 =?utf-8?B?MUl2MnZBOU9DYmpmUDhTMGJQdkk4RjBYdFFlOEk1Mml3c0ZaTVNyRWdkUzZs?=
 =?utf-8?B?U1hHTTBOWjFGUnJVMWVTaTVrRjRhckNrS092OG5LUUpZd2l0T1BGSk1VclJw?=
 =?utf-8?B?aC9SaURYVDdTQmFFdXYxbGtiZlY1UzdXTU1rKzZFS2JxVmhkaGpOdWlMdzhH?=
 =?utf-8?B?K09FQkJvb3JGTEdFWFZiWjhrd0VBeEo5Tlo1ZGYxcE1zWEMxRThnZWdab1d0?=
 =?utf-8?B?UkFjcExrdVlvNDFIMkxGOWp6N05neGE2Qm9pWmZMWVluT2tWVkhqRHFrcUZ3?=
 =?utf-8?B?OXhTSG9kRGVGeEZtaHE0a3BQK0hVWXZvblUwWFFrem92ZUI0U29heFVoTndP?=
 =?utf-8?B?eDBsZHh1NFM0dVZKTHdWZEhDN1RhQXZpVmQ5NXdsUitzWDdlKzJxdzM4N2pt?=
 =?utf-8?B?WGRVOGhNaTg4K2wzSENtRnhYZGZoZjI0Y1djelVpdmtHdmRDWEtOUUd0VGJT?=
 =?utf-8?B?KzUvbmtyU2hqZ1h4eE9QWk54L1pOUGxoNHZMWGZlRmtuaXIzakVwY2xhZThn?=
 =?utf-8?B?ODJlcUxzZjFJdStvdlZGMENiR3NiRUZ6YmJqVmk0WWtwd1lrZGIvWDNacU1h?=
 =?utf-8?B?cUVudjNlaWZBb1JTdnVRZ0JPcUhpYzd0clU2WFN6Y2s5WlR1NnpQMCtDVFY3?=
 =?utf-8?B?R3JIUnc3RHl5WU91VWQwZ3ZGK3pOTGNHeW0vdCtYb3NNaUN5TmhxNVVlRGdv?=
 =?utf-8?B?UWh0MzZPUnJQR05FZEVPNlFyV1ZPeEE0QnlVbDF1NkZMK2NhNzRhUDljbjdU?=
 =?utf-8?B?ZDM5NjltRm5UUm14SDVJeVhNNWFxc3Y2OGN3WkgrMGNVUmUyQSttZy9XdWpE?=
 =?utf-8?B?Ykx1S2RLR1Y4WDI4TnkvaGpFOExvSXF5N1VTTWExZ3dQdTZHT2piOXczd1Yz?=
 =?utf-8?B?aW45cEpVRW1naWdYa1dsUFFCTmVTQ2c1cHJEQlBnMEd3dXZpZy9DNVQ4Zm9S?=
 =?utf-8?B?VGhnbGwxWE41K2g4ZFdXOUV2MjZIK2N0Z0ZidTJJdmt3Z0tyVXppUjVLaXZG?=
 =?utf-8?B?MnJ3R1pGV2d6WjMyTUdRZkpiMDQxOC9GL0UrSkd1eGMzTUlrakdrOU5yYXRs?=
 =?utf-8?B?OUVZWXltMDl5N29vZWxGTUtZdDlMRytRTkljcW1iR1BhMC9DN0JucFo4ZXo3?=
 =?utf-8?B?ZVRyWlBwYXRmU2pncUQzS3lOM1RLd3NOaG15dTdnNElzVGhiTUJJanVTUS9W?=
 =?utf-8?B?VHhybHFmVFdmZFlRUzhFQ01sZEd2K0xHcmM4dVJhajZmZzMrdXZUd0ozRG1w?=
 =?utf-8?B?TUErT0VnWDJvSTR4bFJVV291VTFUbTh2Ym5zc0VWeXNnZWF5bWFvMEYzUEhS?=
 =?utf-8?B?NGQ0clNUSk9BQ29zMzcxT05XVWJ1L01SQUdTZ3pMclQ5VjNhVkJrQ0ZPeDhJ?=
 =?utf-8?B?L1U4cTVjR0xHVEhVdWFsdzgzdFpUR2NTUlphUzhCbldIS05VNncyUjAzaDNn?=
 =?utf-8?B?UWxMcnFsNG5tV3BrUUV6dFpLRDlJRS9Gam9iT0VVL0wrMENNcjl4NW9KWFU1?=
 =?utf-8?B?YjBWZTVZVGVYNkttQTEyd2hhUEZzMm91VEF5cVgzZlFHN3F1aDdxYWtwd0R6?=
 =?utf-8?B?Q3NPSlVBZEsvMFQwNlNaVzVRU3RpbDZtWENFelU1TEw5bkZYbGZWMkNaUkJ5?=
 =?utf-8?B?TkgzcjRXejNOeUxwUzdXVTJCM0ovSS9HRTUrNFB3U01vaHR5UkVXa0tZZTJN?=
 =?utf-8?B?ZEhWM1IvSUxZRG5PRXdzZ1p1RGhFSW1VMktnT0tTbVJlZ1M5VDhpNkx0YUNO?=
 =?utf-8?B?YVpLUHZsQTBVZW5SMHlkL1VGTEVPQ2MyRkJEMlJwQ3lIRTV1R05ibDJTMndh?=
 =?utf-8?B?YS9tR2lBclRxdHJWODlxMkhYcUNjeFJ1b1ZMR2dCSXAzOGk3S2YzbFVOSHZS?=
 =?utf-8?B?RXJoKy9LOVJWMHhYalJCVEF0ZGRoc2lVVzBZT29CcUkzOHZORWJDYkxNOVJQ?=
 =?utf-8?B?c24rU1g1RFBIVUxxek5sdnd2ZWQ5RzNuZHkzOU9mbG80Vi9tc0cybUVkOWZP?=
 =?utf-8?B?MU1yYVMwRStlUUVXNnNRdy80bzRDTVNNY3VvaGJVbmg2V0c3VTZSc3RTWm1o?=
 =?utf-8?Q?XVdB7FV67i27QnhI=3D?=
X-Exchange-RoutingPolicyChecked: ZM3yrkXx2+tN24wz+43Cv6VE6S1BpE0yApzvPN/jFVdhxNDzuBuo9e9h+6J9y1aUO8rtx1A4hkC9owlttFFcwX5dSN9a8iciPaUa7m7taP9fsH/cRPXq4XEKuW41MNrWPiG/xMJL9QHLyKD/Wil8PscP/aRNNdMOoD802uG2IW6bCLF0QmFdM3PauQNoQaR7KOzo3BeY7TyWRsEWN9nnsgtaUJf4iFDPcXhPeNJcEzGmpixTiE5g/0CE9A4I6pbIBs5pxG54vHjgeRuRzb/QaYz+3RJIrF/3htXNoofx19tmmBin0jEUQsN6nVV4HUzSb/rXyO1RQywhBWw0nDxbTQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 99a9a710-0fc5-4d63-6b46-08df6060da68
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:22:00.8762
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DhiBROCQMFiUsX+A2DjBarfFHm2RWHy3MGDlPOPbpqoDksxTO4lJicVciFXBhMHwRWn9aNJ5MXE6J/iRCNsojw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9902
X-OriginatorOrg: intel.com

On 20/12/2026 05:25, Athira Palliprath via B4 Relay wrote:
> From: Athira Palliprath <palliprath@chromium.org>
> 
> Because mmc_mq_queue_rq() runs in preemptible context (BLK_MQ_F_BLOCKING)
> after releasing mq->lock with mq->busy set, and mmc_mq_recovery_handler()
> claims the card with the shared &mq->ctx without waiting for mq->busy to
> clear, an already-in-progress mmc_mq_queue_rq() can run concurrently with
> mmc_blk_cqe_recovery().
> 
> In that window, a preempted cqhci_request() can re-enable CQHCI, unhalt
> CQHCI_CTL, or even ring CQHCI_TDBR once cqhci_recovery_finish() clears
> recovery_halt while mmc_cqe_recovery() or mmc_blk_reset() is still using
> the bus.
> 
> Wait for mq->busy to clear in mmc_mq_recovery_handler() on the CQE path
> before claiming the card and starting recovery, and wake mq->wait when
> mmc_mq_queue_rq() clears mq->busy while recovery_needed is set. Any CQE
> request or cqhci_wait_for_idle() already in flight is guaranteed to
> return -EBUSY promptly because recovery_halt is set and wait_queue is
> woken before recovery_work is scheduled, and mq->recovery_needed blocks
> any new mmc_mq_queue_rq() from setting mq->busy until recovery finishes.
> 
> Fixes: 1e8e55b67030 ("mmc: block: Add CQE support")
> Signed-off-by: Athira Palliprath <palliprath@chromium.org>

Thanks for the patch! It is fine, but there are some suggestions
below to make it a bit smaller.

> ---
>  drivers/mmc/core/queue.c | 37 +++++++++++++++++++++++++++++++------
>  1 file changed, 31 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/mmc/core/queue.c b/drivers/mmc/core/queue.c
> index 5d187e063..451e1c701 100644
> --- a/drivers/mmc/core/queue.c
> +++ b/drivers/mmc/core/queue.c
> @@ -73,7 +73,7 @@ enum mmc_issue_type mmc_issue_type(struct mmc_queue *mq, struct request *req)
>  static void __mmc_cqe_recovery_notifier(struct mmc_queue *mq)
>  {
>  	if (!mq->recovery_needed) {
> -		mq->recovery_needed = true;
> +		WRITE_ONCE(mq->recovery_needed, true);

Because the patch is a fix, you could leave out things like this
that are not necessary for correctness.  There are a few more
below.  Could follow up with a separate patch for the sake of
KCSAN / consistency, but it is not really a priority.

>  		schedule_work(&mq->recovery_work);
>  	}
>  }
> @@ -140,6 +140,15 @@ static void mmc_mq_recovery_handler(struct work_struct *work)
>  	struct request_queue *q = mq->queue;
>  	struct mmc_host *host = mq->card->host;
>  
> +	if (host->cqe_enabled && !host->hsq_enabled) {
> +		/*
> +		 * Wait for any in-progress mmc_mq_queue_rq() to finish so
> +		 * cqe_request() cannot race with CQE recovery or card reset.
> +		 * Pairs with smp_store_release() in mmc_mq_queue_rq().
> +		 */
> +		wait_event(mq->wait, !smp_load_acquire(&mq->busy));
> +	}

Could split the comment to make this chunk smaller:

	/* Let an in-progress mmc_mq_queue_rq() finish */
	if (host->cqe_enabled && !host->hsq_enabled) {
		/* Pairs with smp_store_release() in mmc_mq_queue_rq() */
		wait_event(mq->wait, !smp_load_acquire(&mq->busy));
	}

> +
>  	mmc_get_card(mq->card, &mq->ctx);
>  
>  	mq->in_recovery = true;
> @@ -152,7 +161,7 @@ static void mmc_mq_recovery_handler(struct work_struct *work)
>  	mq->in_recovery = false;
>  
>  	spin_lock_irq(&mq->lock);
> -	mq->recovery_needed = false;
> +	WRITE_ONCE(mq->recovery_needed, false);

Not necessary for correctness.

>  	spin_unlock_irq(&mq->lock);
>  
>  	if (host->hsq_enabled)
> @@ -259,7 +268,7 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
>  
>  	spin_lock_irq(&mq->lock);
>  
> -	if (mq->recovery_needed || mq->busy) {
> +	if (mq->recovery_needed || READ_ONCE(mq->busy)) {

Not necessary for correctness.

>  		spin_unlock_irq(&mq->lock);
>  		return BLK_STS_RESOURCE;
>  	}
> @@ -291,7 +300,7 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
>  	}
>  
>  	/* Parallel dispatch of requests is not supported at the moment */
> -	mq->busy = true;
> +	WRITE_ONCE(mq->busy, true);

Not necessary for correctness.

>  
>  	mq->in_flight[issue_type] += 1;
>  	get_card = (mmc_tot_in_flight(mq) == 1);
> @@ -330,17 +339,33 @@ static blk_status_t mmc_mq_queue_rq(struct blk_mq_hw_ctx *hctx,
>  
>  	if (issued != MMC_REQ_STARTED) {
>  		bool put_card = false;
> +		bool wake;
>  
>  		spin_lock_irq(&mq->lock);
>  		mq->in_flight[issue_type] -= 1;
>  		if (mmc_tot_in_flight(mq) == 0)
>  			put_card = true;
> -		mq->busy = false;
> +		/* Pairs with smp_load_acquire() in mmc_mq_recovery_handler() */
> +		smp_store_release(&mq->busy, false);
> +		wake = mq->recovery_needed;
>  		spin_unlock_irq(&mq->lock);
> +		if (unlikely(wake) && host->cqe_enabled && !host->hsq_enabled)
> +			wake_up_all(&mq->wait);

Could move the wake-up out and share it (see below),
then these 2 lines and 'wake' are not needed.  It costs
an extra smp_mb() for this path, but this path is not
the fast path, so it is not significant.

>  		if (put_card)
>  			mmc_put_card(card, &mq->ctx);
>  	} else {
> -		WRITE_ONCE(mq->busy, false);
> +		/* Pairs with smp_load_acquire() in mmc_mq_recovery_handler() */
> +		smp_store_release(&mq->busy, false);
> +		if (host->cqe_enabled && !host->hsq_enabled) {
> +			/*
> +			 * Ensure mq->busy is cleared before reading
> +			 * mq->recovery_needed, pairing with wait_event() in
> +			 * mmc_mq_recovery_handler().
> +			 */
> +			smp_mb();
> +			if (unlikely(READ_ONCE(mq->recovery_needed)))
> +				wake_up_all(&mq->wait);
> +		}
>  	}

The wake-up can be here, and can use wake_up()
instead of wake_up_all() since there is only 1 waiter.
e.g.

	if (host->cqe_enabled && !host->hsq_enabled) {
		/* Pairs with wait_event() in mmc_mq_recovery_handler() */
		smp_mb();
		/* Recovery may be waiting for mq->busy to clear */
		if (unlikely(READ_ONCE(mq->recovery_needed)))
			wake_up(&mq->wait);
	}

>  
>  	return ret;
> 

