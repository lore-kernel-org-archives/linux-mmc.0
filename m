Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893898;
	b=QZ7D9thguNc8L/o8Q0aa/gebR8rsUOimlaAc308v+p6cT5wHu5ZK/CPxMy+nqqDxg+fn
	 8s3cpA4YsgOUG3hytiE+9E/FS2W7INK21lLtkqCJodtu7a8jTZnjbeKm2n3uF05CWvQHe
	 AlgJzv/29CBFHx7a+dNmkKzrKTCtgnvnNOImgoQfsY2EO13jBJTtTwGR2gzCUFhqqH4Wb
	 iGGz4iCqHOaAk3Ln/uECe5wI/BHGZTZGnxrEOj3vzDr4oR/WLXfhGYYDRwHmv8VwxaV5p
	 Q4FrCn3Jiz+fMTCT40CzG3ErYQIcHAL8jB86yRhVoAatz458NIbubXepqu8hDkETqdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893898;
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
	bh=FCkuAgKTJClwuUtdkfwLvF09HAlUTCncyPDJvrdxlS8=;
	b=nj32GyKr76Qay4CGA9dSs1PLRcdpAERBVTAchFFkuirViuMpjO5IDXb8tIbj5VK2CIP8
	 YbNJYN8rQAvKd9dm5XPifD3KKu0jbzBLsBdlE6uuZQEN+nF2ic38fgKlsoPXa6f2ZVvxA
	 2lshR5H5kxmLtGBmY0FeKqcBVo1k6uN/bynpCmFOcx05dCdNYMd3LyBLqT5uqIb2Ozs40
	 +wGbonj1bYKJ7gashHWmkqv8Pa84abbh8I38MIxd5UVmYucg1mOk4v2aDEIiqef905NlA
	 TJOwbeOBK+UQ2p2MH3/NdJdDx8h79thpLMWJM5wgOuHRXKDd2MXFOdynRhgU2+ZNuZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jAdcLOaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.39
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010039.outbound.protection.outlook.com [52.101.84.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563CA606A31A;
	Thu, 10 Dec 2026 09:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 563CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jAdcLOaC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oSIwNSgAdS5FTdy7awXzL/1OLEvYhObNdFoV+QhmlqDELjmLbuvir/ZBpRGgEl6T3z8E0f2EN6vorYUZpjx09/UBl8RrceDu5w04d/5Pfk6+fkdXpCm4fh6MNOiMsm0+uu5RqOd5SXwcDEUU9xvaE16ZGi74HdaNlWdF0G6EKrOUZr5eLDTTXZsknLiHbBqviHK/7pohA9G8J5h1MoZvnJ76QIAMWcOEbc4FuZRmYh8on9U52mq0DsBQF1Qh8aPziOKivgpl5hQhxRbG1b0LeLLO/hDe2zRnzKNk8WInKze7HMVMh2jzuZ91Egrh5419w9cUkPk5ZyLsAs+BOh7T0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FCkuAgKTJClwuUtdkfwLvF09HAlUTCncyPDJvrdxlS8=;
 b=PlNrlunfuCiXlws59sxevwKzTqRHUJh7GvtUOvL6qs2nQWFGj5kNev+Vz1rAxO9GQ67onXpj+Ru2xhLhbgLgN5YVc1kTlKAHXjn3ZY9VwVpR68g8UFXWkTTp36bDLnd6GTVImU7YjMMpxtOmjH0aOsDCFIBZTFVC5MD8CzcvAZE8avQ7L2CP9kCQGIOh3qLWIZbNhU2g1DjGQWhL/gOdfSppE/vxMYXzbP548HfKX7+S+IEhLWpqJTq558Uj0TRx54Xh47GmTZ8qr5FikmlpO7Ny8Zn7pi3/QQkGoKXq8QfOGoZ9dpxFnt7oDsT/vdnpKHXA0fO8/jh/gfuTw885Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FCkuAgKTJClwuUtdkfwLvF09HAlUTCncyPDJvrdxlS8=;
 b=jAdcLOaCFDvFTZuJ8l4ghIp8X7MDNDc5a81/muTpNfWjpH3MXG1m0B8ACgvWS7cW/bmKJ4ldW/qTm6cc+en5N7iMReFpwZ4mqQ5cmw/TTe+J+Jr46Qwr2W34JSOnzLMntuDs1ONNsCJNnRhWJeY4b1NdVkr6kJl8Jl6wthFPvRcDNentSYixK0fBe72UhJeFyImT+RVazikCEJQZVyEbD7mf+fvzzQG2AN07b4XfjZJH2o9ir0GWLO3Q/FbhYgerTqZrKuwCr+FWeWBLL3J5DT5BIMYqMHwRl2oLYHKfOSHbSPLkNtyVzhjbFgFAyStNHf8l/bOYiVJ4gMlcCS4Wew==
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com (2603:10a6:20b:42f::13)
 by GV1PR04MB10749.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 09:11:32 +0000
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb]) by AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 09:11:31 +0000
From: Bough Chen <haibo.chen@nxp.com>
To: Francesco Dolcini <francesco@dolcini.it>
CC: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
	Frank Li <frank.li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam
	<festevam@gmail.com>, "francesco.dolcini@toradex.com"
	<francesco.dolcini@toradex.com>, "linux-mmc@vger.kernel.org"
	<linux-mmc@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	dl-S32 <S32@nxp.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, Luke Wang <ziniu.wang_1@nxp.com>
Subject: RE: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Thread-Topic: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Thread-Index: AQHdhx+Khl4hcpMHxU+4UhPe4j8xX7dUDL7ggACVIYCAAAU4AIABVN7g
Date: Thu, 10 Dec 2026 09:11:31 +0000
Message-ID:
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb> <20261209124154.GB73904@francesco-nb>
In-Reply-To: <20261209124154.GB73904@francesco-nb>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS8PR04MB8820:EE_|GV1PR04MB10749:EE_
x-ms-publictraffictype: Email
client-request-id: a6529180-087c-4edc-83f1-6d4f6e3f9d78
request-id: 3be000cd-cf92-43fc-d59e-08df569d94c6
x-ms-office365-filtering-correlation-id: 3be000cd-cf92-43fc-d59e-08df569d94c6
x-ld-processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|1800799024|7416014|23010399003|19092799006|38070700021|261026130827099003|260925021311599003|260925021911599003|56012099006|260925022911599003|261026140227099003|261022113327099003|261028144727099003|261021133027099003|261021123027099003|261026121527099003|261009221227099003|261021130227099003|261009223027099003|261102123227099003|261022105027099003|261026135527099003|261021135927099003|261022075727099003|261022115727099003|261021121427099003|10067099003|18002099003|22082099003|4143699003|11063799006|13003099007|4133799003;
x-microsoft-antispam-message-info:
 S+8nKqPcGIdYrqlvHW6J7mAAq3K2hBhKZBSsugRvFyt4XBLfIpjJeZMlmQVP6Cs3dkHs2+gdYlNWDnsiz1SlWfnn/NDgTIv6lrsG9Y7vX6mlylkWwwOI7WkqgU/W7HaV/0RekwZdtqA7Yybm/IcqvaBGVLkoHdNELQog+rHyGTcWhNStrUSCWUSH1geaEvhfQkzHe0jUjjYk3SmYOjkS4gPD02DXFoG2FYQgoF9kc/JtdvY1JWa8LpXoQkgiwIRmDuTQP7RzCODnBwzJyNrQ+iigkVOOjny51yoADJWhlBtVKmarJvu3tFLV1y5K1vRyIFZt5gdM1QT2iEgxSV0AJrM3v8gmh2h8TgSp38Gvgnd1U6FnuTZBxBsHH8jIcUwtHw1YSTghANsu5BpTizhJ/f3LiN/IbhU/C+fSbrmZku/LSsTrYo/IxJdkH4SVPgOI97lKcTjjaJin45xQlmZOlwQHbAjwH7vyV14Rbv1p6/6yqzjv/53+fZpmsZd2CXaXKMaqdaQdQ5xei/I8VVz6xOBjeB9cvZEu9vohDaG+lLpp9MItXTQUbcJNJhN8kdw2T/0+VfC0eerOz5xBUORqpaGjrVYoq4RBLlz4wkr5k7B9sIZm3LHF3qmdFaXMnXEAQMSTLbQT7WONujf4PjleKDmE2lzVyAlZ1GLLeY9Bsto=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(7416014)(23010399003)(19092799006)(38070700021)(261026130827099003)(260925021311599003)(260925021911599003)(56012099006)(260925022911599003)(261026140227099003)(261022113327099003)(261028144727099003)(261021133027099003)(261021123027099003)(261026121527099003)(261009221227099003)(261021130227099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021135927099003)(261022075727099003)(261022115727099003)(261021121427099003)(10067099003)(18002099003)(22082099003)(4143699003)(11063799006)(13003099007)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?vyPvFPTSsLfj2CcQw+XU3dRTjVJRzbGARbH0sn+l+XG6eTIZc3zIrsI7zYIT?=
 =?us-ascii?Q?O691Mw6LLdR+R+3W5p7srvhTP5ts6DICfY8JmgbNNPff0O3KPS2z9zqHlXCU?=
 =?us-ascii?Q?JvWlan99bMDYGqSnR1obwkTy8E3iIZNlIl+iXkiY/kSpo7Ppi0dGfeeGaGQC?=
 =?us-ascii?Q?9DBTSVXe+BiMqMfQoABrVLvyliM2xmw4+5drOuqc+NpnMvd1dK1tFKQScG+d?=
 =?us-ascii?Q?ccB2g626PiFDnWtIovE22CEBB6EPz6uoHaqNtUXLMVnZAYgd8+IcPh+dcLwG?=
 =?us-ascii?Q?1K/PsVRIkl46Li97za91groWt9PiifibxwaWCDRrU2AyUsrIMokeLk16v+rn?=
 =?us-ascii?Q?9H5xBy39pAOXadK+EM7jwru3FlRL2IvlvipM7N92jihim5tQsake8Aom4zfy?=
 =?us-ascii?Q?mTpB8HNfez3P6090lOBz3z1g1i0mMiScuDDPX3LUHXiZIVdclKtCrl2cTlg+?=
 =?us-ascii?Q?an2HhJdkyFlEjhNqGQY10IaUTm18bOwCyScsSNPyAN4iks1jIMC33y8iUy3r?=
 =?us-ascii?Q?ABEpHrQ9qJpXoLza1NvhLdfEcEZMPxcD7BEqtr3wRj1QqrWokWc4I8DIOr6p?=
 =?us-ascii?Q?t4OX6jCRyyfiqxcKws5UGPoM429NIUWMH38oaeSQYPr59CCwxv6pGg7C4bku?=
 =?us-ascii?Q?VZ/CidZAaE8Un5961DlwSFq19wtywmVlmvTgIVUvrtP50F2Ng/sisTUl7p81?=
 =?us-ascii?Q?9vDBRCR9bJgqrnYtuHv61BW4zTW/6XKZoylVkaVkp3x59X/XzGRY31a3ek1r?=
 =?us-ascii?Q?Xya3kKI3nFKLg+/Sns4jcJHMBKWfJteNEWH9Wa/TRhwc5Yjc+CZyKLt3LUdR?=
 =?us-ascii?Q?hJG85UMczK99ln5+oMAeAw8INtFIJ9cCeWVPQbkrfy7obxK3SsE3VGiWzZte?=
 =?us-ascii?Q?AzsEWqyH+8ptVUedVGHqEWoEtRc7j2OMZA4RcgCD2EXyybR1xHPg8Mf32qAq?=
 =?us-ascii?Q?IJ89cTY0OPK9bAOc0/J5ygHNde1d5D8cKcrGSfRWy/OohvlBCB6W7GTwfVQp?=
 =?us-ascii?Q?ArmpSRLYySphbQhiMzt6jqfIYg0vBt53vuWDDDHqKpiazzLnvzrOfSkTFz9o?=
 =?us-ascii?Q?xxFhl+8uZG5il0UKM2W/b/VZz+l32Cssws6/+9oRaDwIGxgFVjgnGBOg3PdH?=
 =?us-ascii?Q?U4KM4u3HUTK9HDL2o0y/Fni4k/4iM9phoETPVr3eA8D+e8WBzBC80yXGTqtc?=
 =?us-ascii?Q?WoejW8WJKcIAcnGXizrIT9ABA5alWK+TuirMG5srUodOhrkSABlA9rxuz+W2?=
 =?us-ascii?Q?/rj/pEc/oy6n+zCv6MRSqyFKTQXJ/QdlFxBq63DiBtyznAAODdnJF+gzPPpf?=
 =?us-ascii?Q?QEg+BazMwOFe4wkX3BLPMNt5T+9SMl4lI8FiAVuEGmwNCOUEVjRjh4iBxOqY?=
 =?us-ascii?Q?vtH3BbVqWWO1LthoqptbLDPpOp+UVfdzgguttIIFfJb2J7VQ9/wDMgg0r5pN?=
 =?us-ascii?Q?aEbywjKHOfWJ7nmEY671SY+WFwrqujlv4EPHW22LYR0HMXHN7pRsi/txQ3ws?=
 =?us-ascii?Q?Cddj87LNbqxUJKrt2yEAM0K+FJE+j9vQNT5u5D9mM0fm1TxDEsR51v6eJVYz?=
 =?us-ascii?Q?tsV6bFSNXXUtry3+pBEhHJGdE+tcSNCLLPSqoms0ZtRj9aQGHQR+l0IMuHYK?=
 =?us-ascii?Q?P+wAJACoUssRMGhzusK2dZT56JYj7X9odcCNvX/w+9xk40/OhZGDqedKK1mn?=
 =?us-ascii?Q?IjcEPVFWSrq+Vv9MOHtBCkx9iGIMtdibnJ0bPQXUiHKHiZbl?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 3be000cd-cf92-43fc-d59e-08df569d94c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:11:31.5333
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0REO9zUN6O7ZqzhNBdyJwku3vo79sCEfed/LpMdoGDcmcvtW9/koE1577eCqAYmPrcxPwLQqwpm0sMHCNv0MBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10749

> -----Original Message-----
> From: Francesco Dolcini <francesco@dolcini.it>
> Sent: Wednesday, December 9, 2026 8:42 PM
> To: Francesco Dolcini <francesco@dolcini.it>
> Cc: Bough Chen <haibo.chen@nxp.com>; Adrian Hunter
> <adrian.hunter@intel.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> Kernel Team <kernel@pengutronix.de>; Fabio Estevam
> <festevam@gmail.com>; francesco.dolcini@toradex.com; linux-
> mmc@vger.kernel.org; imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm=
-
> kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> <ziniu.wang_1@nxp.com>
> Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400
> bus width validation"
>
> On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > > -----Original Message-----
> > > > From: Francesco Dolcini <francesco@dolcini.it>
> > > > Sent: Tuesday, December 8, 2026 10:22 PM
> > > > To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> > > > <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> > > > <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>;
> > > > Pengutronix Kernel Team <kernel@pengutronix.de>; Fabio Estevam
> > > > <festevam@gmail.com>
> > > > Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> > > > imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> > > > kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> > > > <ziniu.wang_1@nxp.com>
> > > > Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate
> > > > HS400 bus width validation"
> > > >
> > > > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> > > >
> > > > This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
> > > >
> > > > The removed check was not a duplicate of mmc_validate_host_caps().
> > > > The driver sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the
> SoC
> > > > data on every usdhc instance, and the check silently dropped them
> > > > when the board has no 8-bit bus. Without it, every 4-bit host that
> > > > does not set no-mmc, SD card slots included, now logs:
> > > >
> > > >   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit
> > > > bus
> > > >
> > >
> > > This is just a warning message printed during host probe, so I don't
> > > think a revert or a Fixes tag is necessary.
> >
> > I disagree with you.
>
> To add some context, this exact warning on this exact driver was already =
fixed
> twice, both times with Fixes and Cc stable:
>
>   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* only
> on 8bit bus")
>   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
>
> Some previous comments on the topic from Ulf [2]
>
>   "No, when drivers are working properly they are quiet, this needs to be
>   dev_dbg()."
>
> From Greg [1]

Hi Francesco,

How about change the dev_warn() to dev_info() in mmc_validate_host_caps()?
This will also benefit other drivers using mmc_validate_host_caps().

Regards
Haibo Chen

>
>
> [1]
> https://lore.kern/
> el.org%2Fr%2F2024012405-stung-freckles-
> e196%40gregkh&data=3D05%7C02%7Chaibo.chen%40nxp.com%7Ca4d5715ab8a2
> 438a968808df55f1cf69%7C686ea1d3bc2b4c6fa92cd99c5c301635%7C0%7C0%7
> C639324169198308819%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOn
> RydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3
> D%3D%7C0%7C%7C%7C&sdata=3DppJIVuUBihdtCafyTTNfHzEiEcibIqISjds0q93MfJ
> M%3D&reserved=3D0
> [2]
> https://lore.kern/
> el.org%2Fall%2FCAPDyKFpYDSS04bbWC4AKv-O%2BtEwdeqWNWrENGo-
> j2nWOcaQWzw%40mail.gmail.com%2F&data=3D05%7C02%7Chaibo.chen%40nxp.
> com%7Ca4d5715ab8a2438a968808df55f1cf69%7C686ea1d3bc2b4c6fa92cd99c5
> c301635%7C0%7C0%7C639324169198336812%7CUnknown%7CTWFpbGZsb3d8
> eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiT
> WFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DwUnmnDA7Dhewi00hqaz
> ekKlrXZlWfOHeD5QoZCR6RbY%3D&reserved=3D0

