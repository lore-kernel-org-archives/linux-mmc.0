Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999500;
	b=nexjCsE8Zr3O05DLPhckw390/67tusWsAHyAEu2zQlmgH9NVhrRC62NtTzVp+SnaOojw
	 TYjLzWxX1nye6A053VA6HFWbqVslaeCH+wmoeYERzwcOqrBR5/5CSpNII5v/JdMyTXuvI
	 E6zvZf1t60w+KNiaVd/+KpyDafKf/FxOVC2x8TIHkZRijjqIKJjsZLrnCG800WfeKAuas
	 NqD2qaZLys2PLt22r163OW24pjco819UGRspwgwx9wIDiKxtGJt9Txboxx8m2l7z7REKP
	 d+HF5aemBDGUjG/64oAbSwJ8+BnFAIcDIr0ROVW0mQgWHdj4fiLCxcrNKykZ+2PVTPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999500;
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
	bh=cMBEJIsLuuJvJVukAeff9ldV4xTKsuPpRse9dkaghxY=;
	b=tpUtzSXEovvHBfqd9n7mk5OiJtXYaF0qv3o7DIQ+qo562ESgn1wA7Md0EAyChLsSqAOg
	 6wSXEAoBywNeLpvfjpPggaH7hGK0r6Who20n4Pa4eQ2+eU+lJg2OC8HGcyX8M1J+u+evR
	 I0lstrjis6u+By1Y2s6qzfa2XZjpQCjl6ad7V85Y+mQtKy8clsjZYw+EmiO9fvUYdjB/w
	 sHHWQP8+0lPyyvS10tBaERjTVDK4XTx2UJr3i6oqjx/QmMdNOYTYqP7jrmrhCh+PF5o5m
	 c9yVzZRO0eCnqYv23J8aODsyCaYDLTQRRpXDfudahilkTc2Wo4sPAafm8S7PC2upvMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jBCY38Je;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.3
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011003.outbound.protection.outlook.com [40.107.74.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF1A606A32E;
	Fri, 11 Dec 2026 14:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF1A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jBCY38Je
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iu/Iz0XlmyQW3rXIUOof71q8FM1LQQcDLD7v+4pbX8Nblv1Jdod8vQDGf5rmGwMcwi3TK/PhY8O21CINg3RvPY9NkxZulhKnsesyZjZa49LjyNeJylyYZN7APeGyxIK3MIuh2Sc+iO8JLwuXkxIiTDErrAlqUPyzz0/UKS7ZvjcsqKRsr7ZeNKFAtZ5CBnRILRJL3KMZx5DJG/NBjxrZ0pd+5wI/cFtfEXiXPcOF3qFUXhLRByr5lLUI6bQWTYYixJpU+7xaMww6da69QdvAWleWDXSWa1RoI7+dCqEOKbq1WEnHaUxA/R2xc6xE23f29s6SrhC1gLtxWXxC1TV/vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cMBEJIsLuuJvJVukAeff9ldV4xTKsuPpRse9dkaghxY=;
 b=zDMUlZul8IkHZCAV1G0EoGPRabvd9c8dUzmh3HgZruBemXvEWhWTmRRLzHCBJt+WFAf0c3V05W1WHBuBJO0ZPiusNijnhurTkHQTuqzEYEgziACcuzPa1ueWRx8+Ngyvu/hBmO7eqyvUPI9mLacf9njik3+4HG9R0gnavunk+M/wNos1j0UbEu7Krunpr9aTv+VwW4PrSeSsPjqnNmdac5sTdE0ewp5YuQffPoZgh49wtA3/87itCZuJ46+yBJhoWeYb8BaaZTpprI09Mfm52sLQ0S8KTnaJeVMK0CL0ai0jNj9RYFFZS2okgh477gwf380oqaS4GJlI2p5lF42jjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cMBEJIsLuuJvJVukAeff9ldV4xTKsuPpRse9dkaghxY=;
 b=jBCY38JeR5TLjg0quETg5lyVXXckpBthoaR+f/KU7dEBMvVQIO+raxsn55G7O1xxaIyas1AAAKWz5/IFIEeyMTtXmlCxwKTd+pQa2c3H2Yni4FG16I7uBZap1YlEGf5k9g78OQciWURHic34S3DPtx5VJiN/HgOiEDpCNwhdtWc=
Received: from OS3PR01MB6596.jpnprd01.prod.outlook.com (2603:1096:604:10a::8)
 by TY4PR01MB12648.jpnprd01.prod.outlook.com (2603:1096:405:1e9::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 14:31:36 +0000
Received: from OS3PR01MB6596.jpnprd01.prod.outlook.com
 ([fe80::58ce:825e:c38b:ec98]) by OS3PR01MB6596.jpnprd01.prod.outlook.com
 ([fe80::58ce:825e:c38b:ec98%5]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 14:31:36 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: wsa+renesas <wsa+renesas@sang-engineering.com>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Thread-Topic: [PATCH v4 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Thread-Index: AQHdfDFB0sJyEeIPLEeK5NvMGj0EULdUj/WAgANv7oA=
Date: Fri, 11 Dec 2026 14:31:36 +0000
Message-ID:
 <OS3PR01MB65966A1AF4D1991212045BC586532@OS3PR01MB6596.jpnprd01.prod.outlook.com>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <20261124-sdhi_hs400-v4-3-df452ccd9bca@bp.renesas.com>
 <axkm0_wwFdE3FdXu@shikoro>
In-Reply-To: <axkm0_wwFdE3FdXu@shikoro>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS3PR01MB6596:EE_|TY4PR01MB12648:EE_
x-ms-office365-filtering-correlation-id: 7738c533-077b-486f-536c-08df5793766d
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|5023799004|11063799006|261009223027099003|38070700021|22082099003|18002099003|56012099006|261028144727099003|261026121527099003|10067099003|261102123227099003|261021121427099003|261026140227099003|261022115727099003|261021123027099003|261022105027099003;
x-microsoft-antispam-message-info:
 Negw3w6IDwpD+B6t83D6JFkxWGkKM45uAN9AloGBQuNe68J8qyIUVd+KKnlJyhgZz74qZ9kNEun5pAacXZ5meeQOk2TFcBD1bNMMb7fsxLGzXBKZOMpAhlaUwUjIolFDiVskheU38eBCmQMwT/Xb7CzhuPRyryehJTffBAl37xaddifOTnmwjLTtaPd/Zv2ug3C8NhNsO8C+H5FgWdapNOe/Oaha6+izkLuU8sE9aawbpiYb+7NfGBh5KC8a84Lcd1fbqRSfbU+Y24ev0RgwBFf3nIkxSXQhWzP3jol8syrJsUISWrA8BD0okqN398IgzYEmB/dVc91Fnm3V2ahlH0GdUlTh/66DhoykHJ4t8SN5c/8wh1CXOnxVCJ8qQbbcIGoGls+tUR5fCX+l8axMpK2KcHDtEFWCIswwLDwh1qDMck+SQjLHuhfz4VIC/1cGAUJ2ajwR5hqLjEEa4JZ0X/XFMn8NjMS+MDaoT5HkGg+ZLMmYhSwjsGqJ+rWmqTfcTkDOEvEAtC9dzO88beSUeY0D8io67e3nqMmBGx6f9LGeEA9tenuBIx8SxhtHp72HM3xXSmMYYfA5SYoLU5TB6KGR7c4U5/cZSEupGlerXq0K+jgINeSMVDKFPukUtY8sJUm4wVTL42ofwY1yBT5Sad8nkaeXl9k3C+zbNfQcn7jpzNexDV2jGSsw/IlrI8HYmpn5Nxvzgzksu6iX9a4doXUBHrxrBLoZ3SS0T0k2JP8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS3PR01MB6596.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(5023799004)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022115727099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?vXmk/fP55qeSr30WEkAXLfX5fHCG1DjjmiIhImqFtHXrEnw4nfA9Q2/DJzfm?=
 =?us-ascii?Q?czxV29X0aLh8YupQdZ2/sI5MVOXPfw7LTxc46kxnOUGZ5w5rIFCKxd7Cf9Om?=
 =?us-ascii?Q?3vE9UIyE8TTx5XXtbr17LRFoq4/x4LtEVAGw8LvnZZKKVH53IPqjnLnGASYf?=
 =?us-ascii?Q?q3ARJkdcJIGQ7pMDWEHEXYJRx2KImbUigrJwkJ3zvLxsenEwfimdVdrFDe6o?=
 =?us-ascii?Q?m1jNT36Lg7CK8tcHyhrjVxj+giEwFp7MepYv5brJTUBY2yH1Bzt0U2Odh22r?=
 =?us-ascii?Q?Pquq9ZDUv9U6CezdVT8S1aoAvfnK7aoKUwy7Rsg3j9XHyjP7rLKNsakOGBTI?=
 =?us-ascii?Q?QGQx+M2lxLr41IN49LeEg7QuFpQhU+ckQAvuej39hqsmc6ChPqrclQmrRGYM?=
 =?us-ascii?Q?0YXtcuuSkQkNFvhv7XxDmmsYX7Mxdmtf0TQpmg5E7VgtGPn7eOIm1lGEdyte?=
 =?us-ascii?Q?EH3dVD7YptHJjU0tb79XkmejfJR4Xo0ATAuDihoLjpk8xDMtSDS/MBH82v7F?=
 =?us-ascii?Q?1J7upXWouK9byR5htWec1puLtEkk6ZdPl+6+PgbUeBBIv0aMbjlF0GPtA/GZ?=
 =?us-ascii?Q?CK7ayzGMOhfiTa7AUPtgnV53Ds03ThvmY9vT+lkNc0pPS3T/tYiFUik7mBSc?=
 =?us-ascii?Q?Wf+Jp3+yjvHs7jn9sW1Hl1XR2Zkt4YkQb/JWMry5ESHkX3efau6810zBoEWQ?=
 =?us-ascii?Q?OJZBApbv+eM5m4RYg6vrIsaLhUC01iJniYXtZOwe1pimUVzUn0a9GGPWDQkH?=
 =?us-ascii?Q?yl9hnxetArfreVd+NVYYcMCk7o60oGsOyiFBixhjf95IqV7xhGtKLqj0tdzU?=
 =?us-ascii?Q?00b7l9Sp49RBj0+59S73uk6EyWE4udNfERthoCmsPc+5F7pF35lGuFn+Vedp?=
 =?us-ascii?Q?OtjH5yw3q/+fX1cmsWZPMIWAryI/ZULRRzyUcJtISmPbhDrA/u4f2oBtDf+y?=
 =?us-ascii?Q?AE3RoKSAqwzBICqzFgQ+p0zpZDitfUEkiE5lI8HBiIPrq4j6zkMRTrVN5Lat?=
 =?us-ascii?Q?ox0JvKfdQ+V/7I1IG0Kc2yg/wNige2WPndTry+qWf4bg1Do3YcA7jmTilEze?=
 =?us-ascii?Q?k6znMih90CriazTtNhawAJsx8DjE2NQVkKDqJv6XyES8K1ii4zDIfXz/pavA?=
 =?us-ascii?Q?vTuJTR5VDZKw2oAuW3yvzEw6GWmgyD/md7WZaiDxHRq9NCkwt3NhJMDATCZ5?=
 =?us-ascii?Q?K5PKSkURcNd8rs1M8UOVt6dy1qLA2F56gsEu/em3GazmDOZwdcvDArGztnpR?=
 =?us-ascii?Q?5+cwD/q3U/UMx7WoeRqIJGv6BddxETIpQIHfE44HhONlMkcCMPR8zHdsk1yH?=
 =?us-ascii?Q?sg0b2jPQ2lVEera3HVRsYPrWrhS6Jc/8E4KG0rEavNYItnZMK986WQHwC+mz?=
 =?us-ascii?Q?W/5FoK9q5/bgzc4Knx8dHMyyKB1t+NzzWwlU1edPVaThuu/f5WkEORiUMh+m?=
 =?us-ascii?Q?6Hmw/Wr51H9fY8wKLQW1M96mIa4fDlDeOa/BM4y7bxFFHblOkLvcEOk271fF?=
 =?us-ascii?Q?+0aImuBlbGo6W/e/EMwwH89dKIH4VzPfVzRM5wnvf1twotnj68ytKBbpV6Hc?=
 =?us-ascii?Q?w66O9YzYvqQf6wQ372f62LP36DiCPVpf66+cbLU0UDGOF0lE6yTKHjvvhKdX?=
 =?us-ascii?Q?NEojzUOWhBdt+ELKDHqAWlR4ZGcGwwy0SSjtWRtj4H5nRqjlNeWDqA3F6EJv?=
 =?us-ascii?Q?y99WFWuWyEuPCCKOMlKYLAb3oFUvNAMkduF0yJzN33AKQsxHNge6a45C0TH3?=
 =?us-ascii?Q?UF0kbiT7Zg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7738c533-077b-486f-536c-08df5793766d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 14:31:36.7959
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yoX7kljGPcRdf5sxKwoaO0ayNyVuok0/X0jTyN3OzmGpyKND6fhaXy+EB3oW7rAEt5M+mHWzo2vCJdJ2tPMaaDYZHht8zrkq1k/YCX6MWWA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB12648

Hi Wolfram,

Thanks for the feedback.

> -----Original Message-----
> From: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Sent: 09 December 2026 10:01
> Subject: Re: [PATCH v4 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
>=20
>=20
> > +static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host=
,
> > +					    struct renesas_sdhi *priv);
> > +
>=20
> Okay, I don't like this forward declaration, but I think we can live with=
 it for a while. It
> seems the SDHI driver could need some refactoring again to be less messy.=
 This needs some
> experiments, however, and I don't want to impose that on you. I will try =
some approaches when
> adding X5H support to the driver. It would be great if you could assist w=
ith review / testing
> then.

Sure.

>=20
> ...
>=20
> > +static void renesas_sdhi_set_tmpport(struct tmio_mmc_host *host, u32
> > +tmpport)
>=20
> 'tmpport2' as it only handles TMPPORT2.

OK.

>=20
> > +{
> > +	struct renesas_sdhi *priv =3D host_to_priv(host);
> > +	u32 val =3D tmpport;
> > +
> > +	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
> > +		val |=3D sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2) &
> > +		       ~RZG2L_SDHI_SCC_TMPPORT2_TMPOUT;
> > +
> > +	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, val); }
> > +
> >  static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host =
*host,
> >  						 bool force_clear)
> >  {
> > @@ -374,12 +427,12 @@ static void renesas_sdhi_set_hw_adjustment_delay(=
struct tmio_mmc_host
> *host,
> >  		return;
> >
> >  	if (host->mmc->ios.signal_voltage =3D=3D MMC_SIGNAL_VOLTAGE_330 || fo=
rce_clear) {
> > -		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
> > +		renesas_sdhi_set_tmpport(host, 0x0);
> >  		if (hwadj2)
> >  			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
> >  				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
> >  	} else {
> > -		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
> > +		renesas_sdhi_set_tmpport(host, 0x1);
>=20
> I know you are only refactoring this but in case 0x0 and 0x1 are magic nu=
mbers, could you prepend
> an additional patch with useful macros?

Will create a patch for using macros.
>=20
>=20
> >  		if (hwadj2)
> >  			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
> >  				       RZG3L_SDHI_SCC_HWADJ2_1_8V);
>=20
> Rest looks good, especially the comments you added are really helpful, I =
think.

OK I will send v5 with above changes.

Cheers,
Biju

