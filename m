Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812158;
	b=jaaf7nH01Y4KNxD12PUnnqZS2gu7XuOaFrbPhGcH9mwNXSloH5PRYNyDiWTF5EtC8Zfk
	 BhvShxZmnwoKvneimn6FBzGmZbvK9O++cCfpuCMu7jEFtSRZI9cJCNoiwYWKcF6m+6YVF
	 WfB6yyplpCh0FhMAk0wN0KTy4RF0Ac0nHfXhs7wMSWdgXa0jBTVHfZdCkdZ39tkCV9Z/5
	 tpupuYZlsxSd9XDEqeUpxpe/IVq9UxlZRTgVXR12eipVtka7dunyluxvRlqUPUEqa49jb
	 NTvaWA+svgEVEfO86LPeDEa5D2DlVIGxTRN0VUgVNpYbZ2Eh5WpRsyFk8rr2Oj8psXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812158;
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
	bh=d9XjAtzA+xHaIgq0sCainGC2Q0CiMeftKUjGfiSzwk4=;
	b=B27sEK96OIfrecRNGyXFYczy1OBiLIBnU7bcEHJSzumWdBFo8miCJb6wu/IaT0w6HAGa
	 N300O/sqLpfHZpwMOb3RQ16IDP9LWzOxolshFsn+QtNJnvaGveVKyuf56Ex2lbjmXg5nF
	 Gz5JSmuR4giCuDAAYfuzJLVWHLzVNv6jAwZv3d6OFdLbQxnkX24xDHm98ampUygJ+WZTx
	 Dt9WzVm1ccXxmVE4K6VmNUI+CXwRLsJhJvPwemJm45bLVk0/6zo3hnUbnn4vsrJyGdiqo
	 NruZm6t9q2mshpu7v9hh9XlIyoy8jHhRlAM2QWiPFffY8XU54LAu5CXsrMz1pPuYGoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JKBRdcuL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.38
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010038.outbound.protection.outlook.com [52.101.228.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC88606A336;
	Wed,  9 Dec 2026 10:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC88606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JKBRdcuL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PTZW43g5ZpI45RLhoYuxl6/sOgF6/64Aw6Pdvg8+YIHAF44Q9b9zCWn0zjzA3rlaBMEiwuHwOtfpPPh3wzhwlw4/oFTzDtTjhdapI/SABx+mSwOvWdXLZaO4MwsQKBJQS37isZONZqGpjmTC6IFXr+aAGmZurycDkIBnxNtHF6BYYj/3T51yBHFRmDxMKrUQfounIl5lTgRpRCYiVI3aignv1NFATDbjU1OZO2byyXGh2O+U3GW8bnwKeZ6kIW/B8GI9g3jb0PcGCf7AHV05MNkA+w1Fux2r3unG0hCBIUzK4cc8g8FD+OEJzH0Uei0fi3ZOBjjYE2lmImU3UnLv3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d9XjAtzA+xHaIgq0sCainGC2Q0CiMeftKUjGfiSzwk4=;
 b=s9F3u8KBFMB+GZC2+B/wT/34VKfIJ5BmL+j1sVrQ0KMpX2eimaDPN5OJsgXP87BxLVlSRZk6twa9nK11YLewPQwotYF6g3w/4n2mJ4LCXhbETK5BSizJn8yOP4yImZcmEsHSTZed1HdGcorb40yD9xyw296RKVPP8uXwfN2ofg77LW7TKmWwJD8NMHaj7ETzcrRAk0Efr10cPD7PGmv2+F73ovTi0hTVpogQ31Z8L1XBJWam6DcmlyPwDU9ePujpFo0wpbsat4PniZganplAlrt7hFyAYNMnWet/3F0rAGoESqQ16U6/QOUygUMHlAb4flCoI9kK8iV07dofaevzCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d9XjAtzA+xHaIgq0sCainGC2Q0CiMeftKUjGfiSzwk4=;
 b=JKBRdcuLo//5UO23Si7Q5rLQut8x0DIisQWG/9c0MvHcHcRgY9fC9sSDWMPsWiJkyML0Ky1Hiy7onFVNBo8pYmKA7b2VueoMCq8Df9RK43kZ6+R6AUdTFppdicoMnt/m5Eq3IaracVqUBgvF4uQVsfZu8SOFYSzb6QcAImJq7r8=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OSOPR01MB17992.jpnprd01.prod.outlook.com (2603:1096:604:478::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 10:29:13 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 10:29:13 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: wsa+renesas <wsa+renesas@sang-engineering.com>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4 0/3] Add RZ/G3L HS400 support
Thread-Topic: [PATCH v4 0/3] Add RZ/G3L HS400 support
Thread-Index: AQHdfDFBb60r7MNG4UGxZOdoVlLGv7dUjLEAgAAKqWA=
Date: Wed, 9 Dec 2026 10:29:13 +0000
Message-ID:
 <TYYPR01MB66035F07F62CBECD73EB6A2086552@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <axkkEiat29MCW4up@shikoro>
In-Reply-To: <axkkEiat29MCW4up@shikoro>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OSOPR01MB17992:EE_
x-ms-office365-filtering-correlation-id: 3577bb72-501a-49b3-f2fa-08df55df44df
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 x91I9pg9+nfWETwXE1CgE4Zi4qMtUCpjBfx2wun/bgWwJsxNYVN/18ztJhB92T1nmKYtyrLv/MjK+R4dJWcHEwNqu3dSfWRWCPL8z1kNv4PVOHUxY2Whv8IOwnVgSp9DFGHWA9/yt2D6hebcNZDZf7qGYkCvL5zO69IGYLiwBqqDLf8xOJqdObbxg5fZHm7Fqrk70JeV2c7Rt6xDgQ6A0IoNoSbV2InJyhTk3OGxBfyxy9wmCulxNA2xJ+fZ55XGRA+eEFz58iN/osHDU9iu92D2BitQY4bDU0f6/i+qPA+PQxL9CrGKnHCt7lyqZYIGdGj29dS4dOm4cbG0z0mAnPE3RfSzjv/50nB/8bAJH2SOS58LTFX8tts6xu8c8/0/O5zFMkDPTaMMmngZZ71Bwk9B/a4mH4v3xbvUZLXeAMdRFRYIH1TDyIW6gWwqu7WQcAYuhk34TVOOywgxFz9BYIboNbxdCth0st9VMJjf143Kj2QCTrjkQvLvfbT+pJvJVk214XLm4dTIY8bVm/LwHIK6Yl0wRr+JDlWV99Itw5tbSCGIRUgoKZEKXjWLNeJnvzv5lTHWgpoyI7RPvBwxg6Nqi7PF6gP/fryHXrKkR52a/rZEcEZZaV3wGEAz2NXUF16wyeSk9GG8VL5+uTCAnQxcDmpHMRluLzNN88pD32sAVRgfvpxyHsRVDvjD4n1w89X86aVDUI6k/k+H1Uhfx50TTVe0sNnSl8q8jmv/4L4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ukoSIMuanfgpHl8ZIAV/emkbbPqUAnUpIDP2RR/i4FpnJuI591QrOPlxjOW9?=
 =?us-ascii?Q?g6mab6lIIaQk1Zuu1QVeaineFuU39XiOO4sj9wmNrI2QU3bZtXBN/3M7K9MQ?=
 =?us-ascii?Q?MoMIsCwy/iIMqfLFxBxOJV0aHf2VRyHgQSXeOsqslJmIVmfpOjp0f6W9uxzr?=
 =?us-ascii?Q?38tkT/4Q5YJzhhxfUmsr972DQj6eC3/pCgFqmFeAi5QPVx5PK5TvfXM3A37m?=
 =?us-ascii?Q?NKSHwI7SfwsLwa2JEuWXjNw5peKos7gbm8YW+pfYNjnGIwr/DgjG7JtkWtSw?=
 =?us-ascii?Q?d32nmn6qXk1TV1OwBAItCMEF9l1stkxlrAzPZJCcA5XxbBym/y4WI1dtIz09?=
 =?us-ascii?Q?DjIbuIcVerQl4fQTQtoFTkHUyAP20D7kYgCahgswjnFNB/0qedrjYM/HO88h?=
 =?us-ascii?Q?bSmcbpR+2qMdr8p8x5+UrMQut4YLGdF2s7voPJ0nLqKKGXXbAwcJ1rABw4E4?=
 =?us-ascii?Q?oZOLRLlel9tTVAkB65vinfay+5zZ+W1jLjjyO0JUToWzPhcPruWIQU/PqC8X?=
 =?us-ascii?Q?Te7M6KfcHwiySWm8R7CwvgZtwLw5MeOBzFuoWhTJh/4ng3x/GuXjWtnlbBJo?=
 =?us-ascii?Q?nh4C2ByMAahCxWvu00OYChk5OIdjv5iD2qElUu5HcFvA/GluMGT03MWE3ksO?=
 =?us-ascii?Q?v4NnDdghtbCdRu8vPdK+MzrSAVsxUqLv4pwXb7E7deEajJSH6E9RrIQYPtkF?=
 =?us-ascii?Q?fSTN8m7HtKt5M9eR0e9ZX+uppa7zw74eEDqJNVV5dZryUmRriPpN/aSmbQHJ?=
 =?us-ascii?Q?8/a9g07xJ436slzWL4bIX+6PIKzYp7XnWU09FsqOSn/zr4LyZSvryXU4aOQX?=
 =?us-ascii?Q?3TvJqG+sZQx1RshaBPn9AfmZQqTGe4OKFj+tfBVBJuHa40YKcOcUuzA6P3fv?=
 =?us-ascii?Q?Zsd2O2cQxCVZ9z86xLehBcwWMEwwWf74AEw/wMoRLRNFGOfzD2MDDTik249W?=
 =?us-ascii?Q?+v1pspd/umZ1FBiQITKWtrgPt+7KKS/myCTGNShwFo8FGfeMI6XJd/rcdAFA?=
 =?us-ascii?Q?Pj11W8SXXSMS7xdiqTAQN7/7hPo/gU0NU8dwt/8YsiVqcUQnte08yxTP5Gsc?=
 =?us-ascii?Q?6trKDMbckCP6Voo5Y58JeEZPUPiT6C1YIsOn9ZSec4bpOEcZxOg2u2lscU4i?=
 =?us-ascii?Q?mk+lVB15oqvbygrVe/ZlNDOWiZrwRcMqmcORycLjahnNObrNM04zA3W2aIUf?=
 =?us-ascii?Q?QY47nipwEWMwl1qxwD4HrtiUw44QjdxmP5OZEFOI6z8WeIbZJTR+bFZHvCAe?=
 =?us-ascii?Q?SDYB3m8RFwcWdyo+eCdwzoDK+A2Gu7Fu3LD0Q9PKv3stEmEckzAgVGIWAaqc?=
 =?us-ascii?Q?p1QKczHJuSJ5JmZROvGvfFSUjLypGGrAWLsmfrbv7w2lrlMtc6dfFrA5iDly?=
 =?us-ascii?Q?Egy5hGaBd9WsC7Dykmg0aryqJ2sL8u/beic5hVOhajsa8YPiKWNh7B+aolYS?=
 =?us-ascii?Q?P5/LzCuheLMe7WtU01sUVd/Y+YkB2HxxMaeJkO4d+kP+//hNzxALtKuoT8uM?=
 =?us-ascii?Q?4OqHxbNwHSZvPylpmxOQ2T/mCAPtIqH8u2B6+JuARlvwUGrOl4VjiQpPtFej?=
 =?us-ascii?Q?8BgnMl9e8mpaL5sIIRS2MPrObFKZWPLVxKjb3PRsNtYkcWWH2eyKiF0Ck3+t?=
 =?us-ascii?Q?tce9ycsd1r82eF+CJa+YIpqzMG6PNPHoMHDo1Lqjxvvc8tAPsTsVwCscNFAd?=
 =?us-ascii?Q?V13YdGuQjr6rajJOsMsGFoz75VFQ0YiIw0VAPnhV6TTrB/SzPUZYWkIf1IAd?=
 =?us-ascii?Q?4cgRNXOVaw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3577bb72-501a-49b3-f2fa-08df55df44df
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 10:29:13.1176
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v4rIO9lsYzyV9BJ79TximG2L1fCjA8IJNXDnUJlxwPE1p7usrDdJ8CfJF2n/yaiAZmYdQXNkCedC3gu9jKet4fV3eKJhNOW7dsD+7LdwOWU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB17992

Hi Wolfram,

> -----Original Message-----
> From: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Sent: 09 December 2026 09:49
> To: biju.das.au <biju.das.au@gmail.com>
> Subject: Re: [PATCH v4 0/3] Add RZ/G3L HS400 support
>=20
> On Tue, Nov 24, 2026 at 04:31:18PM +0000, Biju Das wrote:
> > RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch series aims
> > to add support for HS400 mode. HS400 ES mode support will be added
> > later.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Just to make sure: did you test these changes on the non-G3L platforms li=
ke the other G3L-SDHI patches
> so far?

Yes, RZ/G2{H,M,N,E} the R-Car Gen3{H2N,M3-W,M3-N,E3} equivalent.
I just tested mmc_read/mmc_write test from mmc_test.

Cheers,
Biju

