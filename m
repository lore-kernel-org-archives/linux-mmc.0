Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796387343;
	b=fw6JedKbnpQdtCwlibEluTJE1x2AMR1dF7xazkTfZaEvESXiDyBWwiNw849LNGgnMsfT
	 +C3T0aFoOw3VQPxB29bApts5xRYbLryRqPTvcJU0Tg+5mDPOtYUknZnMOUAI17nZVLjBR
	 7+h9kg12NkL/l3sCx6r7Wh9h+q1SBK8sYVGCE2AYxsf1aPV/VRtP5LiytfmcLKvINX5fH
	 195nps6mcJx2/DQoLBobjJj73BTjkXmmOhJTJFhrZv8BSvCkZ9OncFWk8Dk3PtRwJ9kBr
	 QMU5ROnGclpYZSqCFL7pnYsRMcTfhNRovG4N3lnssJruMK+TgxBPPlKF2BrWYmAVs6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387343;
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
	bh=zEO1zmjSlVLEdS/2b30wF4lQWQPwtIKwvXKfi6UgFmg=;
	b=HMsIWMlYuo6iEmYZg+X+qiZ69vQNVWXacv4N3X2Whxdgrh9w3MvBMRaAvdwh3LC+08GE
	 HMdLhnkRKuK1o6qeUpcqnQOEH5h/s1oz0Iht6yEXoB2ofQGqu4xsSBAcJvhYOxQvol/IK
	 qs/cle7RdwuBcBT/534unxumlUuOl3rxRxdI5yQHglRUM1keiEy9zqQMuhQH2t4Xa7FXV
	 UaTLROp///2RVcjbHdFAosZK9OiK3GRMJWPdwcZiN1L8sokbBOdyrrIN6cIgFCs8uL9w4
	 BPLe+IuzXC7U49d5p0wu8DdXNNScZaLhYPGTiRdrL5DhIOMVzsJFGpZ/0aFMdzCi8nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PL0scj++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5DE606A330;
	Fri,  4 Dec 2026 12:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5DE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PL0scj++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387343; x=1827923343;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=zEO1zmjSlVLEdS/2b30wF4lQWQPwtIKwvXKfi6UgFmg=;
  b=PL0scj++vrqvurEo8hrKC79+x4uyrfvt7MhKn6nuyPloahTg+D4/lI+t
   1YdRr45ccY7SIJWC5ey+u1Mm0ukiWzcImPSSdFzWgim/oIDHcZRj9NR6b
   dAWEkz5CkFClRCCeR0s3HkjoVXtR/SpAD70Dw5SiKmmRyB+fp0RwMohb6
   sBHxyIoPG3LjqEvxMDB5aq6QdiBHcSueoqIpk7WVbRUOXb+yOwO1/4cnY
   hGxeEVY+fDTYXkVH4MRY1dMOv202Bs/V1Nms+yxd6LPE+M54PS3bIhrQF
   345ZZdUH19HFqQVFyfbTPxnPDDrivGEbbaFxeYjMzi0Cr3yyn6wqUB2tS
   w==;
X-CSE-ConnectionGUID: N0+GihD9RkWxr/l+vUZdwg==
X-CSE-MsgGUID: PSoSnM6TRFaOLSQzh+mEcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5251842"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5251842"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:02:11 -0800
X-CSE-ConnectionGUID: SllPB5rgQUa7AStbDvg3+g==
X-CSE-MsgGUID: kI/K7TgIS/+n22H5rXfnLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13873986"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:02:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:02:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 04:02:10 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.69) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 04:02:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DGt5nqiIuJ2xgvqRxQ+OqE9yknGOVkQhsrnuOujkVKFnjXsxhQ2xbSef7sVvSFVSgQgoYgHmSTanLU7RL66h+mz18VwcTJqsLuk63oUpop7yawojv/9YhLKBmy1Dltz9vciODtklHzlmnKpDQbZhQFf9Tg1i4ax8euYX5QVkXl1gliTsGSMaZ9pakrno3wDyLbnlrd+TW8nHH1W8gseaHGYcE35owa/c+9CfduPFDeSlqPSqlMTo1OtH7eIK0u3Fi1oKT3nwAgvVL0N1yPpRKvipjvqyxdJOBwgkP7wuJDlwZ4ebneW7ZV39UDuFirRqz4SxTYiHcxmjMOo69XRzAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zEO1zmjSlVLEdS/2b30wF4lQWQPwtIKwvXKfi6UgFmg=;
 b=BQ4qT+gfpPEwkSKuwAlDzyOCoZ0xp/LhKXYxlJtI16jhxFPD6SWGucEY7+xkOvtecYccP2xUECwvrxrK5wKnGOaK9KAXf2vmy8LAa6NbmUMq0DTBZbP4svd1xfIRroleAorg/gVnvU8Plm4c3Ao0vcT7CCzysILKijodxEOxJMWP5p5xWOo2KZhFGFGHX3/9eMsQmVnaI9dVS5Qfyp7XIkDEGGELEG5I/jdHRaSCna+WNW3a2nW2zNlH9fBr02QHhfcuktJIzAn+4BrCbf3JN8YywSg9oLseYJwMneqr4qyt2RHaUBdlFGAgXmA3xSgpgltvdmPOmBMEktXvzTXiXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by PH8PR11MB6999.namprd11.prod.outlook.com (2603:10b6:510:221::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 12:02:06 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:02:06 +0000
Message-ID: <eae1e3b9-ae05-42d0-b42a-030a6d9242d9@intel.com>
Date: Fri, 4 Dec 2026 14:02:01 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mmc: cqe: Reset card on finish halt/clear failure and
 before final retry
To: <palliprath@chromium.org>, Asutosh Das <quic_asutoshd@quicinc.com>,
	"Ritesh Harjani" <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>
CC: <linux-mmc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-2-404b8d26fdcc@chromium.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-cqe-recovery-fix-v1-2-404b8d26fdcc@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P190CA0020.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:10:550::34) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|PH8PR11MB6999:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a086483-e14a-4835-6da2-08df51fe6a75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|10067099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: kkAhyzXfiHFTbufixmD/hvRnXakvfP9dC0sVk2CUWOerPXYAdToTRFSuVFsYO7hK6/pYFB13+iIGWo1KJ5rBZKnZZ9B77a3Ob2va1pt4Xf5D7ed8Jtv9kw9xwh3dbJPPk4ml8OYNs3DYinyguEgu02Oc3vHpP48YbVCpkTUSjLUjxuKHQDVtHtqOwTVVw3hsT0BZmZaedv1LxUrR9C6fy3c30s1I/SBxLBy5Q8Fw0Jfd9ZO2MPs6IEK8WRRSyfs85tzOSNbj4WNu2sjPTmY/V20uVQRaOQ3WFtc/s4zi2P4XKTsO/ZXPSCjxltvLl86y6hWN5YpLMUnGjE/WimSMXERkVsghlkP5kwPYbbH7E8ddc1b9uK4R5aPCQQk9+afckZH0PHnjoeQU8tPxJQbh5LMMbMoyQ6MbvkOsCSlMsCtBHH17wmvIijLe2MxC7nnSe7zuE6EA2VQSjU5kc1HZhoL0W79QtSmmiyUGuQBpid0FAk76YWkJ7WKnpLvUFRy0zJeU704nRO55z7RIAwwB0pqwCLL5kyC8Z1WyoR3+/Rwpv4IoVDT5zmLwAwEDkie0Br8Bpb/bQWFhnniWlBZ4N6p/YzUfqOS3xS9Rr3v/ECKcvfdqZxfJhek0H5LYw9HE1ITqX6TJTti6CogFdZG9gOcY/VnQZQUL34ctb0pwuds=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(10067099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T293R2d2NUlpd2ljTEYyd2FrU1BHVWErSXUzMWhjaVU5N1A0RWUwOFk1YU5p?=
 =?utf-8?B?eEw3VzJTY2x4aGVOdXNaU3Vvb2ErT1FYaERqYzlQV1pPNzR2NExSYUZNZTFE?=
 =?utf-8?B?NkdiN2JDUUl3eHI5aGptR0g3aDBIU3RpVlhQd05zMmdjZlVHd21WQXRLbVlK?=
 =?utf-8?B?d2hqSFdhMzZKNklIME9DS2pEczVUWXpOd2dhaERDVC91cUVlOGxHSzZKM1h6?=
 =?utf-8?B?SitDdW9zR0RveFYxOHdFbHVUVE9WZGZObmRGbmxteC8zTkdwb1M3ZitWQ0c5?=
 =?utf-8?B?ejlrSFNld3pmZVppUUJUck1RTjJWS09MbkxrTEkxWWNWMzF3bEhPS3NUd1hE?=
 =?utf-8?B?elRKczNwOTBxUXZEZmFYZDEwWkdaSjIrMnFUU25PRk45dkhqNm4wWmp1UExo?=
 =?utf-8?B?VHdkTVVNSnVhTHg3M0hOWGhUU0lTY01uSmJCOFZJN3JEdjEzWGc0ZmNDOTY1?=
 =?utf-8?B?TTgrY1Q1TlBIV29VSklqbDR0RmcxNkU4dXh2bzlXeDRhYi9OSWVnQTVmbzJm?=
 =?utf-8?B?Mm1KbC9Xd1dSdi9vanM4djNzcXpvaTNNcldmNlU2aFNGOGc2dW5xRUh1MTBW?=
 =?utf-8?B?d3NlUGlGWFN5MTB3d1JDMzNZcnR4aFRlTFJaMnRZbzdIZGVnbEhGR0dqcGNE?=
 =?utf-8?B?T2haZEpEakVCS1NabzdvdmJkaWZlMW9JcmpqYXZLZ2hWNExobythd1VXQjdZ?=
 =?utf-8?B?QnI5SXp0dm10cFZNWStsc1NZbSsrZXBKdlRHN2lkamhrc3p5U1dtc08yUk1S?=
 =?utf-8?B?cGZMYWlvcVJVUStxbjVkUUoyU3hpYXpTSm03V2lZeUlQK1I2RUI0dlNmZThP?=
 =?utf-8?B?SVFHd0U0TCtyVmo1SXFDSVBaSkl5QlhobTlwdzVUZVE0RXBHL3kvZDdMOGxZ?=
 =?utf-8?B?L1JwMjF5SHdwMitWNGJ6S21TbXJIc1NHUXZHZkNueHpOWmxTRjNiazh2NXkw?=
 =?utf-8?B?ZDV3a1ZXL01DR0tJb2JFaXo0QlNIQzNHVWtHcTFDYWJUTXJhdEFmZEFhSWRz?=
 =?utf-8?B?MTNxUWptMFh4ZGRLN3VmMDBRcnR0dlljZmpKNU9MWTNsbGVZVVVyaGtQeDNL?=
 =?utf-8?B?aEt0enRJc2J4ZnYydGI2ZnczWm1xM0ZhclVEWXBRV1dHN29VMU0wdDZsc3Bu?=
 =?utf-8?B?bHp3Nng1ZGp1bTNsVGQvSGgrQjdFZldVUExqM3dzemkwV1g2ZzJRQmNET3U5?=
 =?utf-8?B?ckJMaXZjMTVkSVptYlNnVnpmWEc5SldZK3VtR1cweDFTSVdsbEFrRjhYVHF1?=
 =?utf-8?B?alNhT0t5TkovcnhoaG5SaFVvaEZsV0JrWTNGTVVOMlJMYjc2M1h1eWNwbEhM?=
 =?utf-8?B?MEJ6U2JLUHMwc1RodnUzUTg5K2FMZmt4RkVyVG4xbmljUWI5RnZSbEtjWFc2?=
 =?utf-8?B?QnhOUmpwSkRzbW1UZWNHcjl1dWN5aUJ1Yk5ncXNyK0FEYjR1ckdJekZpdGRm?=
 =?utf-8?B?cm84R2xrd1l4R2JOQ2dhMmxJM21hOTFTTjFjQ1dRZTUxZkEwdy9lQ21nOHg5?=
 =?utf-8?B?RTZzY1p2T2tjRnI2ZUQ4di9ZZXJSWGtwL1VKNDhZWlcrY3VodmJJWC9JVWd4?=
 =?utf-8?B?U0R0Ui9LdXR0Sk9BNGMxenhTRUFQS3Nvc3ZvNTBSSTVONVRJdXZTY1lIYzZN?=
 =?utf-8?B?bVozZDdwTUhJaVVmVG1QaHdSa241RW8rZXlVVVEwTzdhaTlTQ0xkME5BNmNQ?=
 =?utf-8?B?aFFZUHJPVlJBTnJ0NlA2b01ZT1NqTFVLNGJ5aGJETk40UWsyTkVoTmdSMW1B?=
 =?utf-8?B?d29DY3hualQxN3dIRm9lbmlCVEVFczRMcjVKV2lxR2FtRUVSemR5RUdhcXg3?=
 =?utf-8?B?MmtSODU3dEphaDNQWk9rMm8xa1ZCNkVSR2NVbXNjVGhEZTJ1a09keXhuZ1c2?=
 =?utf-8?B?YUFFNHlObFd2dVNHREFBUnZNeVBSRlkyVkVhODBZdUJPakV2STZUVEQzTmNG?=
 =?utf-8?B?Wk9NT0hIelNJeFFpQ1FpZFF2WGd6czYwN3B4UTRjazNpQU1reEo2ZFVSY3Yr?=
 =?utf-8?B?cHY5c1hNZjNpSVZkb1dNUDBubko4RzBoRHhnQ2hNSnFsSEMrcVJaQ213S2lu?=
 =?utf-8?B?MHIzRW02SU5UMDhpellGM1ZnR21WZ1o1ZXFBTEZGL3pOZGJBTXN2T1pST29s?=
 =?utf-8?B?UFUvNlkvMlB4Vml1V2RHTG9ic05aYmNmUXVGMWxXMTNDaWd1S1NvMWtHZWhj?=
 =?utf-8?B?OUQxVzZkT1lvQzVlL0VaemhhWUdMOTNDZjlLazNyWEs5VHlxRGQ2bEVvd284?=
 =?utf-8?B?d25pZWc1WXhOVTd0eFhQQmdtMTJOai8xNGRwTHQvOGRlanVHWFFILzhxTVNr?=
 =?utf-8?B?Sk1ydmJqT1dmR2ZFZHg1eEFHWVlrZFMxcnd5TGh6Y2M3ZUtqSDJEUzNGUHRW?=
 =?utf-8?Q?nKrm27L7WaZtIRzw=3D?=
X-Exchange-RoutingPolicyChecked: lubAUBprkW9PyRUgJEYMf+PRsB5eBtUptQsAopAFBeWbIAM+Kf3FhSgd9VXs/b+yhoIJi16aTUNmYXXJ6M+/TjVDqiV+TTHgpF8cXsVYxEoxK8JcPdHgLKO24xShx91nXRCt+snuRasjvhBX1BE1ddh8kmOwLnnj9a+oga00Ndz6x6/E8h8/5E9F+dhZg2HeKJazosGsEZmklT4ZQ5nV5CZq2QhC1S4V09ukcHGbWlJqfQUgJE9X3IUCDLTJ83BAoj972Y4Zfbc19Knr+nV6LzK/o8wxYmSKO2lsd/QOhKFBu0k6k2yo7m6DFvRC8IKbXMRpqQozAwvdK03gM++dNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a086483-e14a-4835-6da2-08df51fe6a75
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:02:06.1397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IcQT0VZ1ElcSykkrP1+P62pF2dOFUBRYfTHANENJXFU4LiDfnOdZdaEzPtdtniT5zwreDJD600BHS/aSbDwXjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6999
X-OriginatorOrg: intel.com

On 01/12/2026 19:20, Athira Palliprath via B4 Relay wrote:
> From: Athira Palliprath <palliprath@chromium.org>
> 
> Two gaps in the eMMC CQE recovery path allow failing requests to exhaust
> all retries and fail with BLK_STS_IOERR without ever attempting a card
> hardware reset:
> 
> 1. cqhci_recovery_finish() returns void and discards failures from
>    cqhci_halt() ("Failed to halt") and cqhci_clear_all_tasks() ("Failed
>    to clear tasks") after CMD12/CMD48 and the CQHCI enable toggle. If
>    CMD48 succeeds, mmc_cqe_recovery() returns 0 and
>    mmc_blk_cqe_recovery() skips mmc_blk_reset(), leaving CQHCI wedged.
> 2. Unlike non-CQE mmc_blk_mq_rw_recovery(), which explicitly performs
>    mmc_blk_reset() before the final retry, CQE retries MMC_CQE_RETRIES
>    times and ends the request with BLK_STS_IOERR without ever calling
>    mmc_hw_reset() as long as CMD48 (which ignores CRC) succeeds.

Should be 2 patches

> 
> Change struct mmc_cqe_ops::cqe_recovery_finish() to return int so
> cqhci_recovery_finish() propagates -EIO to mmc_cqe_recovery() when its
> final halt or task-clear fails, and mark mq->cqe_recovery_reset in
> mmc_blk_cqe_complete_rq() when a failing request is requeued for its
> final retry so mmc_blk_cqe_recovery() executes mmc_blk_reset() before
> dispatching the last attempt.
> 
> Signed-off-by: Athira Palliprath <palliprath@chromium.org>
> ---
>  drivers/mmc/core/block.c      |  6 +++++-
>  drivers/mmc/core/core.c       |  9 ++++++---
>  drivers/mmc/core/queue.h      |  1 +
>  drivers/mmc/host/cqhci-core.c | 12 ++++++++----
>  drivers/mmc/host/mmc_hsq.c    |  4 +++-
>  include/linux/mmc/host.h      |  2 +-
>  6 files changed, 24 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/mmc/core/block.c b/drivers/mmc/core/block.c
> index a02bb2fee..417ebff9e 100644
> --- a/drivers/mmc/core/block.c
> +++ b/drivers/mmc/core/block.c
> @@ -1545,6 +1545,8 @@ static void mmc_blk_cqe_complete_rq(struct mmc_queue *mq, struct request *req)
>  	if (err) {
>  		if (mqrq->retries++ < MMC_CQE_RETRIES) {
>  			mqrq->flags |= MQRQ_XFER_SINGLE_BLOCK;
> +			if (mq->in_recovery && mqrq->retries == MMC_CQE_RETRIES)
> +				mq->cqe_recovery_reset = true;
>  			blk_mq_requeue_request(req, true);
>  		} else {
>  			blk_mq_end_request(req, BLK_STS_IOERR);
> @@ -1585,9 +1587,11 @@ void mmc_blk_cqe_recovery(struct mmc_queue *mq)
>  
>  	pr_debug("%s: CQE recovery start\n", mmc_hostname(host));
>  
> +	mq->cqe_recovery_reset = false;

Is that necessary?

>  	err = mmc_cqe_recovery(host);
> -	if (err)
> +	if (err || mq->cqe_recovery_reset)
>  		mmc_blk_reset(mq->blkdata, host, MMC_BLK_CQE_RECOVERY);
> +	mq->cqe_recovery_reset = false;
>  	mmc_blk_reset_success(mq->blkdata, MMC_BLK_CQE_RECOVERY);
>  
>  	pr_debug("%s: CQE recovery done\n", mmc_hostname(host));
> diff --git a/drivers/mmc/core/core.c b/drivers/mmc/core/core.c
> index 677e445dc..11a1f486b 100644
> --- a/drivers/mmc/core/core.c
> +++ b/drivers/mmc/core/core.c
> @@ -538,12 +538,12 @@ EXPORT_SYMBOL(mmc_cqe_post_req);
>   * Recovery consists of stopping CQE, stopping eMMC, discarding the queue
>   * in eMMC, and discarding the queue in CQE. CQE must call
>   * mmc_cqe_request_done() on all requests. An error is returned if the eMMC
> - * fails to discard its queue.
> + * fails to discard its queue or CQE fails to finish recovery.
>   */
>  int mmc_cqe_recovery(struct mmc_host *host)
>  {
>  	struct mmc_command cmd;
> -	int err;
> +	int err, ret;

Rename 'ret' to 'finish_err'

>  
>  	mmc_retune_hold_now(host);
>  
> @@ -570,11 +570,14 @@ int mmc_cqe_recovery(struct mmc_host *host)
>  	cmd.busy_timeout = MMC_CQE_RECOVERY_TIMEOUT;
>  	err = mmc_wait_for_cmd(host, &cmd, MMC_CMD_RETRIES);
>  
> -	host->cqe_ops->cqe_recovery_finish(host);
> +	ret = host->cqe_ops->cqe_recovery_finish(host);
>  
>  	if (err)
>  		err = mmc_wait_for_cmd(host, &cmd, MMC_CMD_RETRIES);
>  
> +	if (!err)
> +		err = ret;

Skip this and return err ?: finish_err;

> +
>  	mmc_retune_release(host);
>  
>  	return err;
> diff --git a/drivers/mmc/core/queue.h b/drivers/mmc/core/queue.h
> index dd7211e3a..2154ff21f 100644
> --- a/drivers/mmc/core/queue.h
> +++ b/drivers/mmc/core/queue.h
> @@ -87,6 +87,7 @@ struct mmc_queue {
>  	bool			busy;
>  	bool			recovery_needed;
>  	bool			in_recovery;
> +	bool			cqe_recovery_reset;

The name is not very clear, how about
"cqe_recovery_reset_needed" or "cqe_reset_needed"

>  	bool			rw_wait;
>  	bool			waiting;
>  	struct work_struct	recovery_work;
> diff --git a/drivers/mmc/host/cqhci-core.c b/drivers/mmc/host/cqhci-core.c
> index 69b125c1e..723cc39fd 100644
> --- a/drivers/mmc/host/cqhci-core.c
> +++ b/drivers/mmc/host/cqhci-core.c
> @@ -1079,12 +1079,13 @@ static void cqhci_recover_mrqs(struct cqhci_host *cq_host)
>  /* CQHCI could be expected to clear it's internal state pretty quickly */
>  #define CQHCI_CLEAR_TIMEOUT		20
>  
> -static void cqhci_recovery_finish(struct mmc_host *mmc)
> +static int cqhci_recovery_finish(struct mmc_host *mmc)
>  {
>  	struct cqhci_host *cq_host = mmc->cqe_private;
>  	unsigned long flags;
>  	u32 cqcfg;
>  	bool ok;
> +	int ret = 0;

Prefer local declarations in descending order of line length
e.g.
	struct cqhci_host *cq_host = mmc->cqe_private;
	unsigned long flags;
+	int ret = 0;
	u32 cqcfg;
	bool ok;

>  
>  	pr_debug("%s: cqhci: %s\n", mmc_hostname(mmc), __func__);
>  
> @@ -1110,10 +1111,11 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
>  	cqcfg |= CQHCI_ENABLE;
>  	cqhci_writel(cq_host, cqcfg, CQHCI_CFG);
>  
> -	cqhci_halt(mmc, CQHCI_FINISH_HALT_TIMEOUT);
> +	if (!cqhci_halt(mmc, CQHCI_FINISH_HALT_TIMEOUT))
> +		ret = -EIO;
>  
> -	if (!ok)
> -		cqhci_clear_all_tasks(mmc, CQHCI_CLEAR_TIMEOUT);
> +	if (!ok && !cqhci_clear_all_tasks(mmc, CQHCI_CLEAR_TIMEOUT))
> +		ret = -EIO;
>  
>  	cqhci_recover_mrqs(cq_host);
>  
> @@ -1133,6 +1135,8 @@ static void cqhci_recovery_finish(struct mmc_host *mmc)
>  	cqhci_set_irqs(cq_host, CQHCI_IS_MASK);
>  
>  	pr_debug("%s: cqhci: recovery done\n", mmc_hostname(mmc));
> +
> +	return ret;
>  }
>  
>  static const struct mmc_cqe_ops cqhci_cqe_ops = {
> diff --git a/drivers/mmc/host/mmc_hsq.c b/drivers/mmc/host/mmc_hsq.c
> index 57e172bd3..3e99317f7 100644
> --- a/drivers/mmc/host/mmc_hsq.c
> +++ b/drivers/mmc/host/mmc_hsq.c
> @@ -190,7 +190,7 @@ static void mmc_hsq_recovery_start(struct mmc_host *mmc)
>  	spin_unlock_irqrestore(&hsq->lock, flags);
>  }
>  
> -static void mmc_hsq_recovery_finish(struct mmc_host *mmc)
> +static int mmc_hsq_recovery_finish(struct mmc_host *mmc)
>  {
>  	struct mmc_hsq *hsq = mmc->cqe_private;
>  	int remains;
> @@ -208,6 +208,8 @@ static void mmc_hsq_recovery_finish(struct mmc_host *mmc)
>  	 */
>  	if (remains > 0)
>  		mmc_hsq_pump_requests(hsq);
> +
> +	return 0;
>  }
>  
>  static int mmc_hsq_request(struct mmc_host *mmc, struct mmc_request *mrq)
> diff --git a/include/linux/mmc/host.h b/include/linux/mmc/host.h
> index 032c01865..a744aa237 100644
> --- a/include/linux/mmc/host.h
> +++ b/include/linux/mmc/host.h
> @@ -316,7 +316,7 @@ struct mmc_cqe_ops {
>  	 * (data->error or cmd->error for DCMD).  Requests that did not error
>  	 * will have zero data bytes transferred.
>  	 */
> -	void	(*cqe_recovery_finish)(struct mmc_host *host);
> +	int	(*cqe_recovery_finish)(struct mmc_host *host);
>  };
>  
>  /**
> 

