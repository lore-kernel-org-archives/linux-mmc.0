Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796922182;
	b=bD8rIeep+HKMuBukYM22kTGTUH6+4/tCA3C1bA4QTSp0Cu0SnmEB+qLlHadkoJ3wLdsG
	 W+1qeoKiK6pErDHjGbjq1PJtXlj/ozeSdNtcgH7WEINUtgId7NSDh2TmLf8Rb8RUXu8qV
	 pVBCy5jibRhDCzQfIdvKwRe0E8Y7X2NovqG8mRbhlgT1WNO9EonK8azOb3GRmyeoKme+G
	 njiX/2aHSZl2wAksMmzwsGFCJgJ1YjES3+UtP0ZJ0QMIpu64yLUaz4AfwJ94sAyz69eGN
	 w1Q2BAxFZUar0lH82p05TkWcw1u+aeHbh9wGTxOVWvwBWC8W7dgRMRqFPS+OJIp+oqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922182;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FEHNwwp4LIdhZfAiGOT/eTTS0mIHDW+YsxpPT0fPi4k=;
	b=mV1KTso0VLLC1MLgYSQhiA1oEiPYoXX3zd1E10cj/o8rniKF6psLe5dYoTq9IejNWrPL
	 LgfQ6/Lk5hxR5ayrdhOkQKtnUtSszFPBdALq+9Jppdf9l9kxwL6YA/pTnpU7qjaJkEIVw
	 8TFZx5+mPUpBh4EtXlzKJpFgksJeMWViN6AS4a20YHXbR/m57lqvz9tU9oXnnFQmZSbqz
	 Wj3Zk+XM4AWbVnzoZgUvWQEABKX8MzN4noyERPwGZ0beOFjhabSl1Es6qK5P1+e6u/SVJ
	 GUOcWQ7Diz+LYcQXtF0Oe22ZXdVtwUZ23VbWHQ6RU25mEKogkP9EBBO/qJlnhFooMyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vqaZxVUc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.32
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011032.outbound.protection.outlook.com [52.101.125.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86501606A31A;
	Thu, 10 Dec 2026 17:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86501606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=vqaZxVUc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q5Semlah6mEj28J/2dOCfs52gKG3iVGk0D3I1FSJ+5DiseI1MZRhQW2fGQ3RFkI7/hTGOScrNjMXfPhffwodli9UBhQW8K6U+A80wLEt17QWzl9i+F31eSR+V9B+m4EhQEqrZIYd1sTF8dEZMOrYiYdocsfTdN5Lvmfezj8mNtNKsO3yZibx2iD12HOqeh7evROlWz75BriPj53mFVUYzfUFbPn9r78W4ydJNTOBV8wY9k/1yg2aZYGCtN/cGPh355kZlt6UzSlAHf4q+0IdiWWvTZAytkDB5RPImkvzZ0FWitcpR3ACysWIlKKTo6fyhCSPVsJyLVVKRnq9eluV7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FEHNwwp4LIdhZfAiGOT/eTTS0mIHDW+YsxpPT0fPi4k=;
 b=QNe0fmKjStZykEJMKZCzUZjNPUpVr7XUcUMmTOwm4/HrlvpMduw2vkyG1AQLg4NR873FMtboHwL5q1Wrq/z7/3EdKo07/r0cNiW/JCGCnQKm/2o0KtFOx2JspCaXiv/L2HJMHs85KEM4ez7TVlcnAXgKiXLEGXHjmm+1kP53GCnzu+hhDBOxxxnx/QKNnnrEpKEpK55WoS+C2f2GBe+ZCA76XBgh6ZTEVcXuTOe3G49UqzXMD8n9Z0cj165ZNWP37wqOoch+bXlDmqbyUJUDTbzgr2ECBpNme0SxWHx+9gWVl3K4krgWM90Ulp+utzEA385/1gzZwYwO5LsDQ1Yzwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FEHNwwp4LIdhZfAiGOT/eTTS0mIHDW+YsxpPT0fPi4k=;
 b=vqaZxVUcxa5IKXiBTTRpgqi1kkxu4HG9u844MMwl0ECByxNdgieGb4EfG9XjKtgL5XGT8D+vzuNyfArf3YAw/dF/dQgAgJj5snisKTIW5mXxDPg9GMKAku+Llm8rLw60GF/I5lKdVPYijmSSd32Q7LdZ9qsJHnZBnVrwOckZLnI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OSCPR01MB14485.jpnprd01.prod.outlook.com (2603:1096:604:3a6::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:02:57 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 17:02:57 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: wsa+renesas <wsa+renesas@sang-engineering.com>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4 1/3] mmc: renesas_sdhi: Save and restore IOVS across
 suspend/resume
Thread-Topic: [PATCH v4 1/3] mmc: renesas_sdhi: Save and restore IOVS across
 suspend/resume
Thread-Index: AQHdfDFAX/SuDJZhXECoKpDxcXjUR7dS+RoAgAOYEwA=
Date: Thu, 10 Dec 2026 17:02:57 +0000
Message-ID:
 <TYYPR01MB6603D9E13600BCB9FCE9E77D86542@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <20261124-sdhi_hs400-v4-1-df452ccd9bca@bp.renesas.com>
 <axfRg66a93c_oQ3G@shikoro>
In-Reply-To: <axfRg66a93c_oQ3G@shikoro>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OSCPR01MB14485:EE_
x-ms-office365-filtering-correlation-id: 209f064a-f27f-4d96-317e-08df56df705f
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261021121427099003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|56012099006|261102123227099003|261022115727099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 dz54+CJFHQnfntAjN80Nw5/fS7zBYxVxXi+To0eub74YX/jkAKzuY/m2fmU7Q0zgl7qYwoZ1eWpyuqsWj2DMAPpmsgFGxpNprARA5432YEG0Q4TU6E/KAEio2Ii79hKxXLg3fWObMseam3WxbpCEc5f4jqDDExFi6cPK2R7XFQVABk2e2WqKBRWy9qwoZnXF0RMFWT7s8evoFJFofvsmDqA+cOIAXGNk3WeMo7MAucMCzSavGUDW7lF7t2CXhJoNFgnvZxAkC8mjFgIdumW6YNLOKp9fyoGEcrllgHjlgRle/RtsJFh29GXcz0umVJ7rkf5RW5tFbfsfkvoEF/tXaI8M+dXNB3U3+GWj7b54F7NAdjZlfCOQ0vwb8tgyXlkTAj6osWQOmxww8d/pRythY3NzJHbR/3weICvOj87jY723CH3ZqrRqwHbhLlKtnf8cngE3TCKJiQulJOzlBGDQ8OyMMfAd/VwIy26rHpCt8EwhVbGttOKiuleJwMb01Wd6ZXXI8YHF4JfyPySdrToBBp9oOFkvbXKD9Zi1UQ8NdH3WM3rFpfyOon45iE4IfxAMrA95OYoDckUWSYLvE7ixyZnFnT1sxIFIv8UXwwGBY+S5QkiRpQvR7no2GljTt4A3KFlXGiU6EnPrOZZVmIAkHTwtixDnSMEMAotXsW9qVXcczL99oUbBkIjbjSIf+mjznL5QQcNgSMNPpB9//OfOJxdqTHtOeAnQVsqUS0zwCzc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261021121427099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(261102123227099003)(261022115727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?3qbdy2cIt15xvUvNmvmfhduSnT16LznrliUDIX4DUQkkK8HR7bjPQnaEc+C2?=
 =?us-ascii?Q?qYicY0x5pyBbeCFY613DaA6o9ZqeLwGt2HufuvZoUqPaGm/1wkOS+gcS0FLa?=
 =?us-ascii?Q?zniZA0SFB9VD2+N/CPyAUfPuRXnlsWs0fopGO2Ps9g3JVCBhnXI9Xb61gNt5?=
 =?us-ascii?Q?TQ3ljtN4B/Jpf5UPD6WjbePmcOePNrha9jkyyV3MNxEH8oe9vyxnGP1tKMxe?=
 =?us-ascii?Q?bdQzb6l/snBG99AyuOABu5I7DL5cIVj2zedMYF2W5e6bMiOwQyRfwkcy7vzi?=
 =?us-ascii?Q?klSuEeVukR2DEmp7XLcS4V7hgxr3tMjmyZ+mzUqFDgyU6Yhyhonh7aQoHjcv?=
 =?us-ascii?Q?NHeg1rp3s6JPJOzkgAGsEB20XnIfmPPeAB/PxsPKpkP2NX821s1RWV45uCXX?=
 =?us-ascii?Q?2NCzpVxwxtE9ZkHZBG6wBm5gZu2WEaNcLtS4uyssVIChcKX4/aY5fftAfKsm?=
 =?us-ascii?Q?qz4c12l0/XsXWY9SSnh7lOFjrACBmBmmEKsxl3X0As1BYRiITC95TGp8sGgO?=
 =?us-ascii?Q?Y5GmrVMZJEBwqd+T6sVX7pty3M7OXGkzi2UJtLIUt7S6ILBSt6sxYSz+xHNY?=
 =?us-ascii?Q?7PiF0qVwHD9orIZ7FeggOiU1r8hwRtNlTQ4Wcs7ratM9M0Ony7Pj0VugIbDK?=
 =?us-ascii?Q?e5/oGsIs+dW0vUU5/UFKB9Vdbaj4AKCwf49WEX5Fq3YuQaBvLbXctUNzBcPm?=
 =?us-ascii?Q?hjCqMknWKFCBDrQCdy8I7K14WUcjpDGZXXQX/dFVl2BuVTVZ4sY8O8sfwsSI?=
 =?us-ascii?Q?6TVjtZ5QELxcFIYnwop1fnKaArBiIFt4caaKLBi3/EKW0kkOtZXVXiYAQeID?=
 =?us-ascii?Q?Iw1e1Buar9XHq4vgOxfbn85mXrWwP6MBDW1taGbw/wC+dFdWHzvd/LJujTaw?=
 =?us-ascii?Q?cztT8VrsxOHUA+jOvq/0fvFunPtGFN4X37DI6lXMNkpQKRcK2QApabhFnGuJ?=
 =?us-ascii?Q?4vuwsyplUUUOaR/NXgy/PAdTo5MOWYWNhehK6010q29Ve7wou2CbMDjHJfkM?=
 =?us-ascii?Q?t6pq51fzUTWaNppNp2my0S55PmsewswojcYww0vTHt3zU2M6R+ERld7uKfj2?=
 =?us-ascii?Q?4su2EtNOU4ZpFuNii4ZQ+duYK2c4VT8q81MjjBBp3eZTYmEetVRQ5qmziSX9?=
 =?us-ascii?Q?ykIzK0/BnrbgUf02f/B+2DyeknXP7oS/4x9Q/WJ1OMDzVVdIAT9mDisbjw1F?=
 =?us-ascii?Q?Omk0IYHyWD1+nOKPPIchHt+tS640MoHZoR0SqE23C1gEQWRuwgOXOXFXbxQg?=
 =?us-ascii?Q?yt3ZaL0eCgSVB+D9CSMfLS3KWPvUbRhSZbhbljxRdlo6OM4J9rcGHKKRO8TY?=
 =?us-ascii?Q?iPAccHpzhUnlEFdlq/L+3fUyf6WC8pSiMcRhInb6O7O1WaZ6wxLeTq5C9OFN?=
 =?us-ascii?Q?44oQ/9J72ykWocBLcTnPA23ubVAYEazALSBujr/+MNP6jgxbFNMcxNG3swWP?=
 =?us-ascii?Q?dc1bQYSllPTkN4Qd4LV978+ZMwfyvrth5JIIsT8YhRFMJJAWoWKHLpPoJZ27?=
 =?us-ascii?Q?6Mfz5v1ZM/IHkmlUAi+tQjDQRdT9ei5Tuk/UuApIC7viFAonrbiwM1oHEXzC?=
 =?us-ascii?Q?kpNCvDO+FPeNxCiXqRwgbA33QBtOmzIIQz4X8/gg4Ch4mYGNhYLDco/4nSkX?=
 =?us-ascii?Q?8q7TGOedVfQcKHN9itSAqWLaaBuhVH9bukLGuwq6DQPnmrHXPls9mu7IQxQ+?=
 =?us-ascii?Q?nZwRDGZuKAOsOZqDbkeB2IBla3+gmXFaPswT/iR7XE4vxh4NzsKTwIx2SsVM?=
 =?us-ascii?Q?N7lKS0pVOg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 209f064a-f27f-4d96-317e-08df56df705f
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 17:02:57.2533
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: U02Wvetp3tmahU0l8veviowFK33UyyUHSmCe2seZ6VkfU0oZvZJRpsIsbYEWJMp+g3cXsJtqdtBAVsXrWGBSbKtM85XjbBzj+V6Jhrmbg9g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14485

Hi Wolfram,

Thanks for the feedback.

> -----Original Message-----
> From: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Sent: 08 December 2026 09:45
> Subject: Re: [PATCH v4 1/3] mmc: renesas_sdhi: Save and restore IOVS acro=
ss suspend/resume
>=20
> On Tue, Nov 24, 2026 at 04:31:19PM +0000, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > The SD_STATUS register, specifically the IOVS (I/O Voltage Switch)
> > bit, is not automatically restored after a suspend/resume cycle,
> > causing the regulator to report an incorrect voltage on resume.
> >
> > Fix this by caching the CTL_SD_STATUS register value in the
> > renesas_sdhi private struct at suspend time and writing it back during
> > resume. The whole register is saved and restored, as IOVS shares it wit=
h other bits.
> > The save/restore is only performed when a regulator device (rdev) is
> > present, as the IOVS bit is only relevant in that context.
> >
> > Fixes: dcbce328d3a2 ("mmc: renesas_sdhi: Add suspend/resume hooks")
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> I am not very up-to-date regarding PM, it seems, because the used macros =
here are new to me. I agree,
> though, that caching that register makes sense. So:
>=20
> Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
>=20
> I trust Ulf and you for the details :)

Previously I got voltage switch failed message during wakeup from deep slee=
p.
But I don't see this message anymore. I will drop this patch for now.

S2ram:

root@smarc-rzg3l:~# echo mem > /sys/power/state
[  239.494807] PM: suspend entry (deep)
[  239.555731] Filesystems sync: 0.056 seconds
[  239.563741] Freezing user space processes
[  239.571434] Freezing user space processes completed (elapsed 0.003 secon=
ds)
[  239.578950] OOM killer disabled.
[  239.582523] Freezing remaining freezable tasks
[  239.589824] Freezing remaining freezable tasks completed (elapsed 0.002 =
seconds)
[  239.597810] printk: Suspending console(s) (use no_console_suspend to deb=
ug)
NOTICE:  BL2: v2.10.5(release):2.10.5/rzg3l_1.0.1_rc2
NOTICE:  BL2: Built : 11:18:41, Jul 15 2026
INFO:    BL2: Doing platform setup
INFO:    Configuring TrustZone Controller
INFO:    Total 3 regions set.
INFO:    Configuring TrustZone Controller
INFO:    Total 1 regions set.
INFO:    Configuring TrustZone Controller
INFO:    Total 1 regions set.
INFO:    Loading image id=3D39 at address 0x44428
INFO:    Image id=3D39 loaded: 0x44428 - 0x45428
INFO:    DDR: Retention Exit (Rev. 02.05)
NOTICE:  BL2: SYS_LSI_MODE: 0x12061
NOTICE:  BL2: SYS_LSI_DEVID: 0x87d9447
INFO:    BL2: Skip loading image id 3
INFO:    BL2: Skip loading image id 5
NOTICE:  BL2: Booting BL31
INFO:    Entry point address =3D 0x44000000
INFO:    SPSR =3D 0x3cd
[  239.682159] renesas-gbeth 11c30000.ethernet end0: Link is Down
[  239.687784] Disabling non-boot CPUs ...
[  239.690321] psci: CPU3 killed (polled 0 ms)
[  239.693806] psci: CPU2 killed (polled 4 ms)
[  239.696185] psci: CPU1 killed (polled 0 ms)
[  239.697677] Enabling non-boot CPUs ...
[  239.697976] GICv3: CPU1: found redistributor 100 region 0:0x000000001246=
0000
[  239.698030] CPU1: Booted secondary processor 0x0000000100 [0x412fd050]
[  239.699293] CPU1 is up
[  239.699475] GICv3: CPU2: found redistributor 200 region 0:0x000000001248=
0000
[  239.699509] CPU2: Booted secondary processor 0x0000000200 [0x412fd050]
[  239.700550] CPU2 is up
[  239.700730] GICv3: CPU3: found redistributor 300 region 0:0x00000000124a=
0000
[  239.700766] CPU3: Booted secondary processor 0x0000000300 [0x412fd050]
[  239.702124] CPU3 is up
[  239.713792] dwmac4: Master AXI performs fixed burst length
[  239.713839] renesas-gbeth 11c30000.ethernet end0: No Safety Features sup=
port found
[  239.713883] renesas-gbeth 11c30000.ethernet end0: IEEE 1588-2008 Advance=
d Timestamp supported
[  239.714944] renesas-gbeth 11c30000.ethernet end0: configuring for phy/rg=
mii-id link mode
[  239.721810] dwmac4: Master AXI performs fixed burst length
[  239.721840] renesas-gbeth 11c40000.ethernet end1: No Safety Features sup=
port found
[  239.721872] renesas-gbeth 11c40000.ethernet end1: IEEE 1588-2008 Advance=
d Timestamp supported
[  239.723935] renesas-gbeth 11c40000.ethernet end1: configuring for phy/rg=
mii-id link mode
[  239.854795] usb usb2: root hub lost power or was reset
[  239.854838] usb usb1: root hub lost power or was reset
[  239.938769] usb usb3: root hub lost power or was reset
[  239.938805] usb usb4: root hub lost power or was reset
[  240.196765] usb 1-1: reset high-speed USB device number 2 using ehci-pla=
tform
[  240.232861] usb 4-1: reset high-speed USB device number 2 using ehci-pla=
tform
[  240.760768] usb 4-1.1: reset high-speed USB device number 3 using ehci-p=
latform
[  241.000775] usb 4-1.2: reset high-speed USB device number 4 using ehci-p=
latform
[  241.299180] OOM killer enabled.
[  241.302330] Restarting tasks: Starting
[  241.306930] Restarting tasks: Done
[  241.310554] random: crng reseeded on system resumption
[  241.316096] PM: suspend exit
root@smarc-rzg3l:~# [  242.483377] renesas-gbeth 11c30000.ethernet end0: Li=
nk is Up - 1Gbps/Full - flow control rx/tx

s2idle:

root@smarc-rzg3l:~# echo freeze > /sys/power/state
[  320.863549] PM: suspend entry (s2idle)
[  320.883069] Filesystems sync: 0.014 seconds
[  320.889434] Freezing user space processes
[  320.895093] Freezing user space processes completed (elapsed 0.001 secon=
ds)
[  320.902145] OOM killer disabled.
[  320.905384] Freezing remaining freezable tasks
[  320.911338] Freezing remaining freezable tasks completed (elapsed 0.001 =
seconds)
[  320.918768] printk: Suspending console(s) (use no_console_suspend to deb=
ug)
[  320.994133] renesas-gbeth 11c30000.ethernet end0: Link is Down
[  322.852927] dwmac4: Master AXI performs fixed burst length
[  322.852976] renesas-gbeth 11c30000.ethernet end0: No Safety Features sup=
port found
[  322.853020] renesas-gbeth 11c30000.ethernet end0: IEEE 1588-2008 Advance=
d Timestamp supported
[  322.854080] renesas-gbeth 11c30000.ethernet end0: configuring for phy/rg=
mii-id link mode
[  322.871074] dwmac4: Master AXI performs fixed burst length
[  322.871103] renesas-gbeth 11c40000.ethernet end1: No Safety Features sup=
port found
[  322.871136] renesas-gbeth 11c40000.ethernet end1: IEEE 1588-2008 Advance=
d Timestamp supported
[  322.871172] renesas-gbeth 11c40000.ethernet end1: configuring for phy/rg=
mii-id link mode
[  323.002779] usb usb2: root hub lost power or was reset
[  323.002822] usb usb1: root hub lost power or was reset
[  323.086773] usb usb3: root hub lost power or was reset
[  323.086811] usb usb4: root hub lost power or was reset
[  323.344774] usb 1-1: reset high-speed USB device number 2 using ehci-pla=
tform
[  323.380866] usb 4-1: reset high-speed USB device number 2 using ehci-pla=
tform
[  323.908773] usb 4-1.1: reset high-speed USB device number 3 using ehci-p=
latform
[  324.172774] usb 4-1.2: reset high-speed USB device number 4 using ehci-p=
latform
[  324.403364] OOM killer enabled.
[  324.406521] Restarting tasks: Starting
[  324.413188] Restarting tasks: Done
[  324.416692] random: crng reseeded on system resumption
[  324.422177] PM: suspend exit
root@smarc-rzg3l:~# [  325.437660] renesas-gbeth 11c30000.ethernet end0: Li=
nk is Up - 1Gbps/Full - flow control rx/tx

Cheers,
Biju





