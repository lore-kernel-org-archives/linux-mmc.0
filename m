Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999274;
	b=ozhHtTAUk1nzFtniJNfiftN8mfFZNgVEPm2YpaXJVIQSpOoYIfh56xpznQ2O1yaLNsPZ
	 969qH8ofE1HljZNqpTFQEBO2EcC8hfXuNtYwvF32dbWPDYb16u3qufRnII1AzgIawISHr
	 vAczFDm7XybbHlRjE2pJzrBkGyIfIj6JHD0Jexi9OS1fldNGN5wyRE/RleDiT1AtO3qGm
	 TKAgdVDEL+F5k10Ade07s7hJwbRPGH6JJ/DxcSyhKZ92fxt71Pg0FeWaR++r+nIDK4eWq
	 k/2AYFb7UajGyVKTIliUsmJ0WTBPhBJeAwvztVLHfWwIZc8mX04Ro5FukxPr+0/nZOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999274;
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
	bh=snnuJcJz0Zr6+os3p1ix46iLDelS4jtC1xCFOWyMqSs=;
	b=ZFUuvEJv3+86dD2pXDII5qoZaWmssfXWyUYKRoihhb5cLOutn/35ySfT4P5N10YomenH
	 4A2iJez/FdZyVo3YSItBD5ByrJlGge84LZT3FemVtt+wQ76o1S7nmH4FVRKNnPQffU9L0
	 fGB/O3Zfud5+NZyk/Z/ZzddkiMmFMmk9Gf1qDoG3Hdercmvlmb40GANyk8bs4/g6m39vO
	 YmylvkWn8FhjjD97QDiEmGOZpe5ndwr5jt64NjLdj0p2M0ema4ItBAK6WUBDBYIzj9UQh
	 llbX0HzDePEFRsU2tuh/m2UJWFn5PaR4HRD7on/UXJ1BYWpvt2KQvDuCaAeEBOpTysg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=c4r2JUxk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.32
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011032.outbound.protection.outlook.com [40.107.74.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1310606A31D;
	Fri, 11 Dec 2026 14:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=c4r2JUxk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nh6mti/Tehqb0Wed+P6QeGnoNK+LY8AsAmSMzFeUkJBj5ZvlcO8NqPT/5i8L/AkSYMufS9f4RIcH1Mq1DFpg1pf42NomYqEeowhHTjSnarrX57VfHDuw1dRdCkX9bhlW293KfCNkBaUbbd2RR0EjvYwD0vHIOAyup4BD5mUbwYiOXRjxS6TqtNa2iX4eqtC7jTtqC8iBbt9ggNpshDyZ+Atq2GWtgfeP/h9J0byr9MR6dn7A+YTiMeW1VT3yHlw5sVTJIt1KZA3wQFqR+ib3WXdBRMEDU60czFZVVZHG/tEZxxsCBj5snRhmcl6yscQbdyxpZSkCbg6vbgq3ij8ZaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=snnuJcJz0Zr6+os3p1ix46iLDelS4jtC1xCFOWyMqSs=;
 b=B+KVxvMDsMMbGSY9TXfj9rJRbGtNrERcxSMZxOVGSfGnIsEABkAOXyPWZHsV9FPFQgfa9w90EveOEzy+PAd+LWOcuzE/79Ua002cSIFpHg7Zo80Mh9NPblpNzQEB0+3inpKTnOCaYpDW8JGHzkhOoZ8xIw9gyknd22s0ZORBk2XPotBtCxtQtGESrAWVCYmi+YtAtbYZ5ddxJuAzE5FO9LFzfyxa5g5Za9UVj5t5lI/+9qtJltgkhoFg425QySDuMXs17cePdxdBuc/ChWRNM8XmaSROR9212SQcHMgwMZUiX88n8qWwE91WKI9kV62nCnvVXUenv5sjuPHchVuW4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=snnuJcJz0Zr6+os3p1ix46iLDelS4jtC1xCFOWyMqSs=;
 b=c4r2JUxkkTFtA6Yse4x7/wAyeOSYQk2UUoQJqSQJORmsKzvJmG5i/0sqg6wT+m6OlrqRliS8FLu6yKr170Euee5GwaspK9RgZo0VroRo0LmMbRb22txoCAUCXvEmxpdeDGZRP14tGmrs7fNC/yvcv4vQ7TiGA/o8suG0gwXUjik=
Received: from OS3PR01MB6596.jpnprd01.prod.outlook.com (2603:1096:604:10a::8)
 by OS7PR01MB18139.jpnprd01.prod.outlook.com (2603:1096:604:4c5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 14:27:51 +0000
Received: from OS3PR01MB6596.jpnprd01.prod.outlook.com
 ([fe80::58ce:825e:c38b:ec98]) by OS3PR01MB6596.jpnprd01.prod.outlook.com
 ([fe80::58ce:825e:c38b:ec98%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 14:27:51 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: wsa+renesas <wsa+renesas@sang-engineering.com>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4 2/3] mmc: renesas_sdhi: Make HS400 OSEL bit
 configurable per SoC
Thread-Topic: [PATCH v4 2/3] mmc: renesas_sdhi: Make HS400 OSEL bit
 configurable per SoC
Thread-Index: AQHdfDFD5vKi4ug9Mky6Q8c5c8+r1LdS/JyAgAUB/OA=
Date: Fri, 11 Dec 2026 14:27:51 +0000
Message-ID:
 <OS3PR01MB65966A677A8D350C7CEC1D4186532@OS3PR01MB6596.jpnprd01.prod.outlook.com>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <20261124-sdhi_hs400-v4-2-df452ccd9bca@bp.renesas.com>
 <axfUeREpKrNSWVAh@shikoro>
In-Reply-To: <axfUeREpKrNSWVAh@shikoro>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB6596:EE_|OS7PR01MB18139:EE_
x-ms-office365-filtering-correlation-id: adffee78-a800-4095-533c-08df5792eff4
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|56012099006|3023799007|18002099003|22082099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 xRrPdBLQENFDGXPhQnj3u196F0LR/+Mqe7HOT9bL15QO90SbN1N2hpIWIlycv2JwM2/LEN+zpzYEcAP4H0N77TvrNAHMm6GkoVj3p0X/0mPWIOKhCwtIxoi9Y30BX/NckGyihVJ8UlHji9bFTf5jwafQ3sbWcsni2KGNWgRPZ4sN24WlREb7i0Y45we/Qy8Lts5SMaOB9z39Upa+1MtGR1dFaWvjTwpJpvlmtGijmZqez0xjHE6gfLR+FzFqy6R8nvtA91l4BCx1pMTIouV5DZcHFXl52wZoTPwuWgpvckKwGpXfI1/RIUcnDG3Epm8OJ3r3qkT8NRiKl94KnKFPF+lW5NqlNrWgQYM2GpyGg0A5YsrSyH4O+nHQQM1Z0HtXP2uCvrKp4nqwd5WK14NUW7N4L7BFRJfDUfT6O5pj50rmrsOpgDF1BrrMwf3dUCp3GcwT63yW1tFB+7xWbfnYoOeGVF4EVNnVRxyWywn2xOTjdEZ1uz8bd0dFV7QMP3fZbhBXtCGC4dkAbizOYpOtyoCpnbie9VDr+83NxsR4jWTCsJzd9BlMJ5hO6YCZBSToz5TnFlOYJa78pIRZc7YxMZ28QBIRwrloBL9XHxHp3iD6C7DhPv/7QWFD6Glh139eP4F9XEb2VR/KUOxszGZw4WD0WMx3/fEAF8yCEK1fA7Pn2spBbeV7OMiLx/FXjkUgklDNPdAmo2b/54Rpf1Ig4KT0Kw4em0VQUgdW0cOG3g0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB6596.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(56012099006)(3023799007)(18002099003)(22082099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?vxJMxVJ9GVzVQKX2OomiWIC1XvRI+YoQ69fwp5/rQqNrT5H99YtrOPeqFqdm?=
 =?us-ascii?Q?5wjMAr7qEp/mObjpcethz1zO7pPCJbUCx9mqUTTQEo9E7yDlKTZvmeIDCjXm?=
 =?us-ascii?Q?u14Y5t7YgJ3Zu6mx/3f0WBucHoeNarfwbhSGZAHFLtyeW5vUBQIDOcYb/vRG?=
 =?us-ascii?Q?w2iRF9DJZXu2NMxaeC7rbZQcSfwx8QSR7ziKGzSJFO44Q/q2luRhGhzH2P3l?=
 =?us-ascii?Q?bfoZ0pyzF7HCLdweWNRFgPMlAB3k4nu7D4i1BYSYuwa9gg27pUWdzMQAKM3S?=
 =?us-ascii?Q?8/Q5GMx5L13nog1PuaMOXQym3XZDzFdY1xgmvmILthrN5Mk2wTG6OnaLMRkX?=
 =?us-ascii?Q?qAdk/DTMEBexrzdOSFyMamcrnYsLoozNV6HAjXBuLhHQvyzIEeKRz6Lhv9ZK?=
 =?us-ascii?Q?Lzv4lBV+adUOauDK1xvmI7RrFLgJoLjQ26wvF4FPZuj4hIZo6NHJytrV+0Yh?=
 =?us-ascii?Q?p+8dykEMcZBSr33ryb+v/U6yKgtDTE3lGQWwLK4PRrgd12pDWmlC9I+8JFW4?=
 =?us-ascii?Q?urxGdVEy9tVL152iV41u/hZ6D6LrqfLinMFv3PKOV5bPLq4BRNZbt0C2aia7?=
 =?us-ascii?Q?uzaY1iLybRkZ3YyYUaRmZccQkAUl0NyR/K4gGs6ecUBSmvbaF/F4s+md/L01?=
 =?us-ascii?Q?fZiFKS2AikpDTIGKBwIWUQJQLPkbjEZnsBvcUqTTr01AKV729armgYjHmkw0?=
 =?us-ascii?Q?VK9OynlJb/9p3AgPOM/wIxpur3zMtX2t16ySxQ6a4BiisthPBNN0Yxgj5ft8?=
 =?us-ascii?Q?S+REEXBzAgSxqE8Gk3aJSStAYNxC3eYyxf1viOz4jDguYtrodabMiCfya+gx?=
 =?us-ascii?Q?ry6NtZb4az9EHEdrIPhNZH4/ByoPYduSlkZuxI8u9iMAt8J0wnXpS3yJDyy+?=
 =?us-ascii?Q?WykVm9uPGvp4d+qMUL+CtvXiS4hytiVYM2vYLTUqqnyuHAoa+v8A9lXC0oQH?=
 =?us-ascii?Q?Nxlhdla8KBgEmUyuCNtWZARdaNjKrR/tWt8r5vy+1GXi9K0WcjcMJ3nY+fOA?=
 =?us-ascii?Q?dK4NkIj3px1Ki8gcR1ZO2hWUXA+qYSjuhYtNY6xRrDI+acXcWtZrSCcfyoPN?=
 =?us-ascii?Q?N8zIyEsdTMC9svInwWoBQtZiFdMBUokVPktJKViZWNOusSqm+3I/4IH7GO8X?=
 =?us-ascii?Q?z1/2QOKMbDaC3jOuJbSzJBVjSZ+Acs8Zr5O9dLZvixzzVQGy/BzBzr9mFaBl?=
 =?us-ascii?Q?FhFaTBU+xsN/Jz6GUZcFjR/BXrzqsL/HjSeZg8aIEc8gWcZ3Tng6UsYG+2U9?=
 =?us-ascii?Q?fsIBZ3gZrclnJB2bt9xKA6SdDgP7zdnATUzESqqWxGlA5bRTszmUVCf+DiaN?=
 =?us-ascii?Q?E5ZUlwFH8cv4N9FCkNsO+/RWUeAQ2NZaNspTD97nT4ucqsqwzFXi0+vs8JGt?=
 =?us-ascii?Q?x/YzjmiFNUgMmU7hvJ+rIQL9tWA+6O2FtrZs3rvgmEvh8tu6DqXslH36AsnJ?=
 =?us-ascii?Q?E5dr6JZy4sxPdzDBlikb3FmuhGStjWdeKGYwMOK1QusnmJcjQinZdS8FdQtm?=
 =?us-ascii?Q?UEk1dAypRhgs2iVHLjzObRRXXXG2c7iyYBOpgd4rFoNWhYtJhJqH09IU9Cod?=
 =?us-ascii?Q?71GK1Jzmf+yfWZEflzojOuB60lavWgYQ6NdWpROWx75MZLhKcDz5DszvRgdm?=
 =?us-ascii?Q?daQFtY7xsmLClbZ2XpE4As3NtUiDZXuZlDIeLtd3AjC5LEvb9tuwneZGQHbY?=
 =?us-ascii?Q?D7pc13kqPvYa3AkGa8sPyIRh1WjIGbUFkUknOz042FTLiaqGWqJw3uPMy9W9?=
 =?us-ascii?Q?7e8axo77Kw=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB6596.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adffee78-a800-4095-533c-08df5792eff4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 14:27:51.2016
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zau9lQwmz3D72EgomuoMFMO4JzyRdZkfelF7PRieBK+g6FsyxnjLyRO1MBXktlnuZt2Jfs/EBnDs8ZTALgV4Ggk+4ppGOOUaBCCE/0OuZEE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB18139

Hi Wolfram,

Thanks for the feedback.

> -----Original Message-----
> From: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Sent: 08 December 2026 09:57
> Subject: Re: [PATCH v4 2/3] mmc: renesas_sdhi: Make HS400 OSEL bit config=
urable per SoC
>=20
> On Tue, Nov 24, 2026 at 04:31:20PM +0000, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
> > its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
> > HS400 data output timing, while RZ/G3L uses the lower 16 bits for
> > tuning delay and does not require the OSEL bit.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> What about this? I'd think it is easier to maintain.
>=20
> > diff --git a/drivers/mmc/host/renesas_sdhi.h
> > b/drivers/mmc/host/renesas_sdhi.h index a93e613e9821..8ae2ec04bd1f
> > 100644
> > --- a/drivers/mmc/host/renesas_sdhi.h
> > +++ b/drivers/mmc/host/renesas_sdhi.h
> > @@ -42,6 +42,7 @@ struct renesas_sdhi_of_data {
> >  	unsigned long sdhi_flags;
> >  	u64 clk_mask;
> >  	unsigned int max_divider;
> > +	u32 osel_tmpout;
>=20
> instead:
>=20
>  +	u32 tmpport2;

OK.

>=20
> >  	u16 clk_div_mask;
> >  };
> >
> > diff --git a/drivers/mmc/host/renesas_sdhi_core.c
> > b/drivers/mmc/host/renesas_sdhi_core.c
> > index 56286431fd2c..7dfcf7f970aa 100644
> > --- a/drivers/mmc/host/renesas_sdhi_core.c
> > +++ b/drivers/mmc/host/renesas_sdhi_core.c
> > @@ -333,7 +333,6 @@ static int renesas_sdhi_card_busy(struct mmc_host *=
mmc)
> >  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
> >  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
> >
> > -#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
>=20
> Leave this and add '/* only for R-Car Gen3+' comment

OK.

>=20
> >  #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
> >
> >  #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
> > @@ -484,7 +483,7 @@ static void renesas_sdhi_hs400_complete(struct
> > mmc_host *mmc)
> >
> >  		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
> > -			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
> > +			host->pdata->osel_tmpout) |
>=20
> This all becomes then
>  +			host->pdata->tmpport2
>=20
> everywhere
>=20
> > +		mmc_data->osel_tmpout =3D of_data->osel_tmpout;
>=20
> both renamed to 'tmpport2'

OK
>=20
> >  		dma_priv->dma_buswidth =3D of_data->dma_buswidth;
> >  		host->bus_shift =3D of_data->bus_shift;
> >  		/* Fallback for old DTs */
> > diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> > b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> > index eaf21f93f5d3..37eeaa52f011 100644
> > --- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> > +++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> > @@ -124,6 +124,7 @@ static const struct renesas_sdhi_of_data of_data_rc=
ar_gen3 =3D {
> >  	.max_blk_count	=3D UINT_MAX / TMIO_MAX_BLK_SIZE,
> >  	.max_segs	=3D 1,
> >  	.sdhi_flags	=3D SDHI_FLAG_NEED_CLKH_FALLBACK,
> > +	.osel_tmpout	=3D BIT(4),
>=20
> 	.tmpport2	=3D SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN
> 			  | SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
> for Gen3 and
>=20
> 	.tmpport2	=3D SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN,
>=20
> for RZ.
>=20
> > +	u32				osel_tmpout;
>=20
> tmpport2
>=20
> I think it makes sense to abstract the whole register while we are here a=
nd not just a part of
> it. What do you think?

Yes, it is simple now with introduction of tmpport2.

Cheers,
Biju


