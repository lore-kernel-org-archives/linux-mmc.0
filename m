Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796787277;
	b=SKoO6FLXc5ti0PJnrTvP+w6F7oLPdxEpU80AhUKMzS8giE3XSIV9ycFWCuQuQZWAyGoU
	 uqjgkbFqvxa34A4IUi9p3EqOVmmdLzFEEBG3JyPbT4tB5GDqpEgeLp5tDZMHS4BIjqHzf
	 TImkKJj0YgrWR5PaCqGQwIpNDYkyx/4jbP/eXyCObMHBQMOf8U9KaEwmi5ZoBg1jYwlSJ
	 APNiG8ZR+YYORYvPcyFzQZVerX3R+A/f2N2bZ8rULtMcxdcyI+YcNCl6cBT7VlLQxAtkJ
	 fn/H89yeMEOOynHe0m+2zXaC9unkHlIPm/w/5Ab09/oGMch9LkVa8drQ/nAtmu+iWOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787277;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=prQiYC6F44/6vVv16qlvWS6hOHUxDxh+rymN4dm8C5w=;
	b=bi6h2R0p/37uPRYeDH5absJIUmDpiBR3HxZF/YJ4ZD4LItEHdRwmhVr+8Fvr2aK6Gx9I
	 Aygi/JS/fA3B4RaO5LPYH+UugPABl13kE8535ukxihxF20mnBoX2+cMBkOjo547Bl7bZQ
	 9ky3I+mAKVLRUJsrYJNW/uynq0wKR2ePANFJWdU2oKbVfriDLmOa9v3eTojLNsH+bWK78
	 JDoFO0hRGM3YwmdnSY6e60Nn4HMIYrVoYBmC+Zm+Dm6JNUgX+ZQCh+IugQ4hq7AplRkl/
	 t+nXATI9Q3J6ebYe5CNiqo3MbcpmB6Gfn984m0RtDelbkWp9AAtZFmP3af3eUt7VUOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Xcgd1K0i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.4
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010004.outbound.protection.outlook.com [52.101.84.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4732606A320;
	Wed,  9 Dec 2026 03:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4732606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Xcgd1K0i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QcKGUYC6iIV557uo9IWj0zXe5ygZLRCVIBnRagFhJvWItrN0YR9aY/wPTyHVh8kghP1ISBYwOOwj/pf43uASFagx9qfY4DD3FQOn1Ay270iA2mY86+ytM0l9fazI6wAzLVx2VfaI90MS/4tKEjUWKDq9JRSE/9+QuGuGtdIfFM3HbyyxSUoNxwiRi0HWCZgSIvTYtKHNxtUe1vIksNHFSQ7e5hGI/dXOPdEYmX9wuehVSWXQHUit1Xac1k10Kp9JAKBL7DZ1KWr9Sz5FbD7P4s6E/w+G2DQIrvq3XIKbYRPPFPickekko5aid2tpAhdRQ+ZxvrTXvMhRFk8C6H9Tcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=prQiYC6F44/6vVv16qlvWS6hOHUxDxh+rymN4dm8C5w=;
 b=zAZV+pDptHnVVC2V53cdiVmPISp2uRPWfmqFeDwOTHmyLWUyLDU8/eb7bDeHD6ynM+EaNdC83lOP72pE+O6lIGbpjtpSKxXh0/GCGJDqCuv6Xf6pomXRwCdAN0b5CrVcNYiOP7Ii9eEmzPxK7essfDaChD5Ec1yhlUFT/lYWF6gY+P7Nl+h6/z9IqcwMEilwjfT1YFYtstg4aKtniPvY9gG+Hd/xyfA42dn1yNDcRlj/rt9xSNUkBSwL5xjvPO8eS/k7gJscuatVu+3wIIeM71UE684cLZwaRrZ3qTVsFCrS5cLpWm62M08T4Jv3xRdfbYmbThRF5aucL4qWg0iL4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=prQiYC6F44/6vVv16qlvWS6hOHUxDxh+rymN4dm8C5w=;
 b=Xcgd1K0iJ+1L9kQ0Y59dSuNN+s/+I6WWDy72OKUh4Ve7uyH1VjRXzGIHuN6WEmmxCQbPe4vBupwoHODljVBuKarzyBRolEWRabdHMsNyFqqv0bFPEXUX8KE+jt8c1dzMM3MZ6htMx3kWKJlTGdtWc2VHdtmC3BN/sW5B1Nc2lZlxIDSq696vJMcjg8Upnr1EAAP7724CphN8CyQv0DNZpqRkBQv8+ZND7g2h/pP4onN6t+dfD4hgS+luVo/N3JEZCqO2jbNAmjxsUAGWm5OnyoZOE9m7Hc99QiBVjhviA5r01VREe7QvsJdoy7YflWNfHdrCs6TmJuwbo6aOc0X6+g==
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com (2603:10a6:20b:42f::13)
 by PAXPR04MB8640.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 03:34:33 +0000
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb]) by AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 03:34:33 +0000
From: Bough Chen <haibo.chen@nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>, Adrian Hunter
	<adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Frank Li
	<frank.li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel
 Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>
CC: "francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, Luke Wang <ziniu.wang_1@nxp.com>
Subject: RE: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Thread-Topic: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Thread-Index: AQHdhx+Khl4hcpMHxU+4UhPe4j8xX7dUDL7g
Date: Wed, 9 Dec 2026 03:34:33 +0000
Message-ID:
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
References: <20261208142201.19467-1-francesco@dolcini.it>
In-Reply-To: <20261208142201.19467-1-francesco@dolcini.it>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS8PR04MB8820:EE_|PAXPR04MB8640:EE_
x-ms-publictraffictype: Email
client-request-id: 2a3af91d-ce70-4eef-850f-7f9a5261b48c
request-id: d28a8ffc-8c9a-47b2-01fa-08df55a5578c
x-ms-office365-filtering-correlation-id: d28a8ffc-8c9a-47b2-01fa-08df55a5578c
x-ld-processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|7416014|376014|56012099006|11063799006|261009223027099003|22082099003|18002099003|261021121427099003|10067099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 k6b/6DmRJXJfe6R2MIOF/bYoevnrwdhz+79aHtZEmfn1fO3XcpeGM17fegEUWhtfU4ob5kub0OpkjFAM+wFH5vS39D9/rvyNbR+3rLGp8ScUdAVTIn5NJ6nDv2l1fNywsArDS5Uea9nR9Aqk0KaZulWipCnt4e/e7x8ZVRdwQHdgrFk7vFgHgfQua3+I7YsZTjJHO0t6ZAtN+r+26XIBUhBFLypUlhm14Q724ZZCWl9km4okdoT6rzfU3WA3gVTDKwxqbptrjnYs1Nap2MhDx9coGQnOzqNqRKAeSYCD1JXiDmMmwrevKcVjaJUbGBST27ioE2H7VXOQXlQZ/XtiVO4CYEuOtDYgachdNOTH21bc02FZwYdB7+M40T4CCnu0JkS/TM2jmZMJIhqgaCW+lAW0vy57cnsAFQZ4KroiRA5Bqzm0F9mYRATKr0fzvXWYdudR57t0fQX3z00AyE+Hd5XfxhgEUXjnGkwjm1Z08ZS322ybiGU3bLi2fOFB8IVZAEwAmv859iwAfCLe/49NLeHdbRJSurYdO53GrT9klctoHY2CjyNuFzdGPmHgNa0mhFnaXBbeDs0x1XJ9w7OhEMajp5/54KBt05U3evUgIRE/CakfyZ63fxe4YZp9CdoaG05sriavPdLi+1LKvNOt9zYF7/0cocjKn1Y3EsRXUmMlokpgEtcfNOgCGZd1umO6+xB6EgHymAiTNJ8IPcB/b0oVPGhlygtBn5Rlrhsj2xg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?xgSwO20kgd3wp2jKqB51CeaeRu7sV2kdBF+1vuAP6Nb/gIm//h++VfynBEVr?=
 =?us-ascii?Q?y3YuV/xf1eGPUqrn1snT1m+foryjOnuFx/1p5bGSMzYo3PDXLSw+5KP9VSP/?=
 =?us-ascii?Q?0wzwa5ORj8dvaJG9NbtQF3CUE5+su8zosqU80KYgtfVAqi6fVcmEIy+bNkKU?=
 =?us-ascii?Q?q6c2tizvwFn/xX1/cjpMmte2/LCpicUk8IxamUKwzapYHh0zL8tMZgYZZ3Fk?=
 =?us-ascii?Q?+JpxLqDSf5fDp17ia0YBJLDgcfUFpU+K20TYxGg9f8ayOCUZiafYSDS3fND/?=
 =?us-ascii?Q?5QRsc6ng3SNxV05g0umapLjxNmTE8ouEHzuzcENDQxCIIB4QUjllCsOGfJ5j?=
 =?us-ascii?Q?yLk9sh+Yqiw1ElLeZGOBcjXouOFH7PT+3QVeGTin4v2hD5CZWXw0ODurFCb6?=
 =?us-ascii?Q?xMo4JJ+HsVjV1FVMErMybkMBsh+g+m5E8IEH5W/qxJBNvDR4g5nmlz1xvz97?=
 =?us-ascii?Q?0eBUgkFyCJncONEJG3rECEx4guWUkod8QhJV5RbfKu9cvF91J9sL+wTey3JN?=
 =?us-ascii?Q?i0bK04SomqihiH/4uAXJH/lF6BaWbkNXaMZSFzvJYhMhqwjR7p3CEuSj0Ds0?=
 =?us-ascii?Q?pIYtrm1TM9Bwzik1YW/QhG/yBQrFEyjHdcDQDQk22+DMco193pOWF+OKET6b?=
 =?us-ascii?Q?BT8o59QpB1zpS0JgcgBroJKIrj0aXwu86kNhPt+816SVa0bCjU7ggP8AACSk?=
 =?us-ascii?Q?SnUvw+mcG4q33LKlGtu4fAi0yu/ZZT67cWjMiOR2Jw/J2T9X4db+rUDyJ7hB?=
 =?us-ascii?Q?7TsIOCzt2UGtHtZU0YZI24tvx75Bfar03sDQR9CXcBtQGG/rKAVfOK1YUVwm?=
 =?us-ascii?Q?u8moAug90H53arBRacTgTeXV051elJlA4PhTW4buH2oVcbgG6GJ+TW7ZsAB/?=
 =?us-ascii?Q?ODj059sC7oofIDxPNKu+7o0DClEp/Unn0kD9mRSPWxOi9dCosuGueGgBac7x?=
 =?us-ascii?Q?WEVv/X+PsAHPjY8YnbQyjlYj6GGWL0dRjhEUXrhEV6Jy69AL1ekdwbsSCprh?=
 =?us-ascii?Q?iRQ/MyPH31oe6Ke7LEbanr7UPPsro7K5rK04HaTEDPEWetUIbEaVhCMJXet+?=
 =?us-ascii?Q?c5jIkkxULuoIDI8VcyHNFr8C0FCuS4HTHQ4X5QviCj0tQNV+ii4CrtDPfCDQ?=
 =?us-ascii?Q?fG/BwiDEvzBgP86vGwe+g7tEW9QICBrjCYxE8gXJpqENhkAyMyZP2wKmRa2G?=
 =?us-ascii?Q?6Tj8I/2SxZzlu8ijv+AyiI/p25vLDpaibHwAHFJhOu7t4q/aiRLcw+zABkyH?=
 =?us-ascii?Q?HFBSBkOsRj/OTcsvVszLRstxb2o6oGrkMBt7Mj4vjOZLccLCHdxPvSCPV9zF?=
 =?us-ascii?Q?P8hX5fpzkjdUHxhRdtne+7uDzNDWQVgEmtG8oSXCuc05rwPwGeUw7w22AlNr?=
 =?us-ascii?Q?3cdRhigwWXaXyrCD/g0awdufJ0uzg53yWcezaeOxjuL0arkJt4L6FTYQEPLM?=
 =?us-ascii?Q?fk/OYGf95hoSUDqYdhBMG7+2fi7uI1VyKgLkRs6zJLN+IPQ4EPc7OIa8Zacp?=
 =?us-ascii?Q?MwHP+iS1uI8nzLWYHQET5OGWaYHg68PlgB5Zuc4JF7I+04bxPCP73yUX3W+V?=
 =?us-ascii?Q?J0TVKyYzTNkXEU7pSBSHxik8zCGfnZDziqCYFvpQFCWjCLFnVGzN4wDguCkB?=
 =?us-ascii?Q?nk4hNObk7vMC1ZKW2HfT7+veB+pGW3QAX61AJiKe0OBdXVD9zxODeFkM3gDp?=
 =?us-ascii?Q?aKfA4RLD4fKv2FyWd6I+/1K50SwGDieRP7Kj8fWPZjBTqXTK?=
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8820.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d28a8ffc-8c9a-47b2-01fa-08df55a5578c
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 03:34:33.6185
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HxdhL/KkV0oeRAnoePJaIqebqynSPgLe7FI2kVQ8x6AcZIctNfvUqPC4F3KYjzjqGMu8RWCJ2azLfr+DWkf8jA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8640

> -----Original Message-----
> From: Francesco Dolcini <francesco@dolcini.it>
> Sent: Tuesday, December 8, 2026 10:22 PM
> To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> Kernel Team <kernel@pengutronix.de>; Fabio Estevam <festevam@gmail.com>
> Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> <ziniu.wang_1@nxp.com>
> Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> width validation"
>=20
> From: Francesco Dolcini <francesco.dolcini@toradex.com>
>=20
> This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
>=20
> The removed check was not a duplicate of mmc_validate_host_caps(). The dr=
iver
> sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
> every usdhc instance, and the check silently dropped them when the board =
has
> no 8-bit bus. Without it, every 4-bit host that does not set no-mmc, SD c=
ard
> slots included, now logs:
>=20
>   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
>=20

This is just a warning message printed during host probe, so I don't think =
a revert or a Fixes tag is necessary.

Regards
Haibo Chen
> Fixes: 5cfc804ba9d3 ("mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> width validation")
> Cc: stable@vger.kernel.org
> Cc: Luke Wang <ziniu.wang_1@nxp.com>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> ---
>  drivers/mmc/host/sdhci-esdhc-imx.c | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/drivers/mmc/host/sdhci-esdhc-imx.c b/drivers/mmc/host/sdhci-
> esdhc-imx.c
> index e972de42b444..a2bc22a7eb23 100644
> --- a/drivers/mmc/host/sdhci-esdhc-imx.c
> +++ b/drivers/mmc/host/sdhci-esdhc-imx.c
> @@ -1866,6 +1866,10 @@ sdhci_esdhc_imx_probe_dt(struct platform_device
> *pdev,
>=20
>  	sdhci_get_property(pdev);
>=20
> +	/* HS400/HS400ES require 8 bit bus */
> +	if (!(host->mmc->caps & MMC_CAP_8_BIT_DATA))
> +		host->mmc->caps2 &=3D ~(MMC_CAP2_HS400 |
> MMC_CAP2_HS400_ES);
> +
>  	if (mmc_gpio_get_cd(host->mmc) >=3D 0)
>  		host->quirks &=3D ~SDHCI_QUIRK_BROKEN_CARD_DETECTION;
>=20
> --
> 2.47.3

