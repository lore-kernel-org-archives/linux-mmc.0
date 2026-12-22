Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928418;
	b=wpQTJ1CzHMgweAA1rUZH6VDuP2uFkYKNT7P+nxyQ8AbDUWfzPUkptrtOyvfiA6nwrRX1
	 f7fndNze6QKPU2WQErkbicwKmgmwaQh1AIKd3fOyUY6x5jabG0lxHm95T+236MQ25dg6p
	 0PwJ6d/JKUf/OCxsewyhRIwUaMsSFOBHDAc/H3MADcmR9TaW5kLTMDaZ8IXRnnPqoGodb
	 YpNz09eoIw4gM+E5q/Ht1b1oartM8Jm2Ka63IUk4oqmtyy7itzqSHzHqCKQPFm2hgx+T8
	 SqpraNrKuWqa8t/+IN/v3lu6PgRzzgNFwWzL7pvV/n1Ks2ikAefsIMUa2jBr36zmdLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928418;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=5HahoKnp86rPvbFLa3eV3RxzIULGfQm7/UXeVLJGlos=;
	b=mfdmnqc8IvSo/Sa8q6QMemZFgKa0v2KLUiKnWOzbSc8qWqVa58YucvTfxxXrAR8bLYTV
	 ni5brwJHDqA8IpsJzXMNxPEEVbQjMHTKGmKo1bBnZ9GxhDbZ4jQOLsNdjna72t2s9xbAH
	 qkqHdHTQkgx2obPP8gtje2HHlHDCQdtkiFTvKYA+LOvcPr7LSMZ84q+l44J0PAeTDuLvW
	 RV4kCvnjhq0g/1NHOc0d1HpePlJV5gdptbM6l4jjILZmSnEQkAu7cHw+JRTyTOaOZT35P
	 5L4yFVDLuJ/RIEX0ySZe2Tbo5XvlcDgL5HwN7zs3o4lvVEA43ppKUaO9Gcf54q4G0PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HctrP2w1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.10
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010010.outbound.protection.outlook.com [52.101.84.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1C0606A31A;
	Tue, 22 Dec 2026 08:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=HctrP2w1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kx+6jacGxRunYzOlt9mXqvs1O79JHsT1POSjqBfjd+AMUVDcWHWOnPczjSoryp5IxTPSDmkeTiP9gEEc4KKWhvGkd+hWRpe2R/mIYGBi9C820E+Oxq4lphvqKFu1QnVl8SXVIypBxPoNgyBDu56ACY+6bNaFLJoAzKzAnHNRi7mrq+9MzCU9rWAs/Ks9DChymPJLQCHNuBtvAqUjr3VzxLc91hMgtahjByGfeCSo9GZzkrwv/6mKt9bvlVcvoASl7rerYm4P9iZEtlpCffKHDDD/MPmEtlOYaJ9arzcIeVP24EOGTAF6DMrGlDz+TK5dIf8BDcR4lhGIiU7U9o04Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5HahoKnp86rPvbFLa3eV3RxzIULGfQm7/UXeVLJGlos=;
 b=mVFxZOFi/xx56KOqhLw5R9eYVKJF9y4aSSzyUpVAzCZeA8hXQqFTybdWrCFB0YlirI4kprdn493Ybd8LWVvqaxHvLbpKLiqJ71chRncA5DaEhAkQxG+hVK9i6EaxXE6qOJxbFYzAiNBEnDkqyAey8Rc9FCa0arS8rkD1ToHHlCzex7Wi0stdd97qP3bA7NvkrZSJYtKazfRZHKp6TxVb3YCRTztKxcOUCT9p+YvVpRV93w+6Q8Zcu/gtSwBnCSA37ROaW6mV4HSsZ/zx8THYdUaMAPxFPSdideEcJSTJzQjYGpGf5GHYy9SumQ69ru3VG8R00l+mIeXnmBrwawPOFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5HahoKnp86rPvbFLa3eV3RxzIULGfQm7/UXeVLJGlos=;
 b=HctrP2w1T7vxe9UvQPTk8VPgYezh4OA4aSBWTJMuGWHln81GBl3fq8bw0TwVt75UCAl5jnUpkkyWe9cDu2N5TuHVFI9oC0g66cBIA7IDQ+av/0AshK5Q6mqcJ0XHVSqSbf2gioUSecjdNlJTCKHcbtgdsjStXzW6W6LL8vcksqMqdBTLYQpgjR63cDzU+iy1Xq/X2DOgyZKzSXRt/SzeYG/HbPP9zfpchWJyYNoq3LCcvORSWNhwCt3nXHIWtdeEezO1jIvdWk0SkvYSTULf6pasRcxGYP767BdQ+iZfYkOw0SPTVrk+qmDA5QQp01qUCUx8pJvd+PKIgewAbcnaSQ==
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com (2603:10a6:20b:42f::13)
 by DB9PR04MB8378.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 08:33:34 +0000
Received: from AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb]) by AS8PR04MB8820.eurprd04.prod.outlook.com
 ([fe80::35d2:bfbc:a06e:fcb%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:33:34 +0000
From: Bough Chen <haibo.chen@nxp.com>
To: Frieder Schrempf <frieder@fris.de>, Adrian Hunter
	<adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, Frank Li
	<frank.li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel
 Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Chris Ball
	<cjb@laptop.org>, Shawn Guo <shawn.guo@linaro.org>
CC: "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Frieder Schrempf
	<frieder.schrempf@kontron.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] mmc: sdhci-esdhc-imx: Clear eMMC boot mode on uSDHC init
Thread-Topic: [PATCH] mmc: sdhci-esdhc-imx: Clear eMMC boot mode on uSDHC init
Thread-Index: AQHdke1p3/TrnALQNUWQ9n0o63j3wbdoueoQ
Date: Tue, 22 Dec 2026 08:33:34 +0000
Message-ID:
 <AS8PR04MB8820C983F2E50E7273EC593F9058A@AS8PR04MB8820.eurprd04.prod.outlook.com>
References:
 <20261222-feature-esdhc-imx-clear-mmc-boot-v1-1-518f4fde4c45@kontron.com>
In-Reply-To:
 <20261222-feature-esdhc-imx-clear-mmc-boot-v1-1-518f4fde4c45@kontron.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS8PR04MB8820:EE_|DB9PR04MB8378:EE_
x-ms-publictraffictype: Email
client-request-id: 93101c46-a026-409b-968e-b2686e92e335
request-id: 7a08838f-1144-4a74-0987-08df60064466
x-ms-office365-filtering-correlation-id: 7a08838f-1144-4a74-0987-08df60064466
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|19092799006|7416014|23010399003|376014|366016|38070700021|11063799006|56012099006|22082099003|18002099003|6133799003|10067099003|261009223027099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261022115727099003|261102123227099003|261026121527099003|261026140227099003;
x-microsoft-antispam-message-info:
 6Ctnxs7pnpIlmjHStYxjXGbo1KXqVrdaYUSt//bQIyNNr7IXfrArBhIKSb5Bc5xy1s9xpUqzF/iwTX0lZSqZH5FEOys6097Stg+tRWB/ud4z6OKCxw5N8WC1knVsvfdT40pBSjUs7QNwCv9cqcWMEUp3P6uZR4e2E4pPnkK8xvqjZV9LYtAtclq78F1e6pLxwZRmSCYkPuvcUgTv34izc9Dfe7rp63WmWNWu7BsaKn872Ha79Pw2iXLkGnw+GkGVGpXRS6Gvt2AH6GZiCWDj/hGheLxYe/yZqWcXzJvEf3KHB2G6c/OkjJ3j9T5EeqhoXGtCWFhPpuEv7pngx2eYmvDILENhEeHoSF1UvSwiNhv9Kq7stJMfJamEtw3Gs046gT702YOxNPRFf1E2hyrgDn1JD64ff0VS/fMP/3/UQgPziWCHmcRCLGE0zV0mTkHItM0udMDOx09Jw4WjbmjFn1+EhRkydP25KJpn2QhFKZk2pPqRTiF/uS6EkjpBiy7w9pIkEAzPT8R0OXHiz7v9Qntxhq+uR3hUjNkZlEqNps+zF25cwkQf/Z0E6xfamrVErRhVcn1VqZVoZFDMCRD0gBt7xJgkDLfMZ3nvowjJQ9YoFmrUQIF5KGY1+VQeL9yWoMDm/U1EraB0/urZs2esEWDOZ6Pd9XBy7QLqPzFtPkufOc1/HCKAYTg0LcTfFqFvVh2b+3iqV4aohb6bvUYsNNasM3vhp4Kx/C4TwNWmZp8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(23010399003)(376014)(366016)(38070700021)(11063799006)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261009223027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022115727099003)(261102123227099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RG1YaXg0aUFFQmc5eUxFNlNXUUVwc3NXdmdWZ3FzNFFUcFpHOHBrMTlvTWxp?=
 =?utf-8?B?WVdHZ1lxYVVxakpKU1E0REUwb2kzTGQzS0pPTjkzZ2VXWFNxNkdSbXEzV2FN?=
 =?utf-8?B?czdtOEp3TExyai9WVERZaHRKT1lZekdjQVcvMG90VEphMVhvZkl1dTF0c1Vx?=
 =?utf-8?B?U2E2SlhlN3pyMlMrOXkxV280Z1dxQTdVYXQyUmRuRjB2azRFUmV1cGdFRnVx?=
 =?utf-8?B?V2pId3Q3R25tV01SRGRsWXBOeXZVck5MN1JvdTQvQUpmZlVqMjB3bW5Vem9Q?=
 =?utf-8?B?TG1LWjAyRkpDU1o1OGFHR1ZydnJFUGcrblN4TkJSTDJTRWlaSktTNlVoV0Fw?=
 =?utf-8?B?ZWNueWtEcVhYOHR6YjVMZnI2MVBnc0dMTmlYYWh3WnlqVk91elJRdXk2STRk?=
 =?utf-8?B?WEM4TmRZRkE3c0RXRksvYXpnSHB2NHBabU5iRnIrNkczbEp1WExZSGk3VHlB?=
 =?utf-8?B?KzU0b1NXOTBFbUpIUnIxaUNjck9XbURlODBKSzFRY0lyVnlsQ1hyT1lCaGZY?=
 =?utf-8?B?VHdvMitJZU5zRTVNalVRYXgwVWpUTXQwZ0VjQlQ1cUhWamM2NjhWVWpWTGRV?=
 =?utf-8?B?T3pBTmpyTmtvb2UyTlBiUlVEWEdCQzZtMXp2U29qbytsLy9kQU84VUN2TGJV?=
 =?utf-8?B?L0lzeGd4cUQ2RXF2ZE12d0VvbWRBTTUzRWFZOHlUbko3N3kvdXY3dGpvSG82?=
 =?utf-8?B?b2dKWnN0RzJZN1E1VG1FZmc5UDJ0dGdIRmllL09QZ3NDQWhuZHJxRTAyWk1y?=
 =?utf-8?B?MnZrNllYR2NWeE9OR0daSE5IWXNNY01kUFp3SExHUXJQSFB6VmIycjVSaE92?=
 =?utf-8?B?YWMwZ056VDdQSWc2NmpRNlV4bGpqcER5bEhpUUhhdXIzVmxsUm83Z3VObjBM?=
 =?utf-8?B?ZWwxUHZJV2VKUnNUVVFZY1JSVktFN1crd0dnVGZ3VHRyWEJyeWNIeFFhNzhx?=
 =?utf-8?B?bWpFcmFoU2ZvdjVVU3NsWE1IUm9zbUxSUjVTZjYzVUdQcmFjVm1BT0llbUs5?=
 =?utf-8?B?MVFqUmFCTW9WSWprYWoxbUFQczdnN1krV29FM2dMMVdvWXFrWHExM1NqMVdN?=
 =?utf-8?B?aGYrKzhlUUlxYU1xUVdXZDdFY1hKRHc5NElPcFJ3aEFEbGVzRzZkVXFveUF1?=
 =?utf-8?B?elBGZGk3amphQWhtem1GQW15bjlDTGtnK2pzOVNoeDd2UDlhWGc0NmlDMW5V?=
 =?utf-8?B?VHhjL2Q1bGtmOFp3NWRvcEJXelNJZldoMCtIQmRtRE1JTGRJZ3UwYnJBZkxB?=
 =?utf-8?B?WFVuNmxSNERPTXU1MHA5Yk9xK2tsQldsTzZiakVMdmduZmpsbGVmYUZLaEIr?=
 =?utf-8?B?Q3FEZ3k0OXkwS1REQlFXWms1UlcrQTRsVzlaRnduRG5YZWQvMFFCZTJIakg1?=
 =?utf-8?B?R1ptcTlZUVRwMmVZT3F1Y1FPQUdLeG54U2ZXblRZOWhvZ1RxbW1hUDVXYnc2?=
 =?utf-8?B?Si9ucGhMMDNBSDJ2c3MvZVFqdnUzTndCdlU4ZmNNaUVzY1ZaL1dxeXVvcWEy?=
 =?utf-8?B?TVNDd3FFbzArYU4xSWpZQWlNUURUSmJTRmJlMWp6RXpCK0tmRVpMbHl4STRo?=
 =?utf-8?B?aFBkaWJ5MlREWHRZZWhzRmZ5WWp6c0tpTDV1ZHRLVGo1VnpTMFBzQjVid1I5?=
 =?utf-8?B?dG1XQkcwbnhSKzBrdjlTcG1kSWlKQzJHcWtaM2pGWVdzdEhkQUd2SzNkcFBN?=
 =?utf-8?B?L3NLZzFmMWRGRkhQbUZLQlFsMDVKNmpYZ1RnVnJXVThjRWVqTDloRzlSSVZ5?=
 =?utf-8?B?SDYzS0lmR1FNeDh3MDZvNDdJS2RaVldRRmNSRi9vVkpiWWFCbnpmSWkwZG5x?=
 =?utf-8?B?NFhvSTVWZ2JmTTBiNWVZZnBxTVplK3BEWWNsczF3NHFVYldMWkYzS0phUDI0?=
 =?utf-8?B?eHpPWGtpVFRsWDRNdVZlbUF2Mm9JcUh4c3oraFZXMktFWUFvZyt3WWpHWHMw?=
 =?utf-8?B?S2xqL3BWQ0g0REYxbnErM3VLNDVWR20zSk15by9rV3U1b1BWYVhML0FCTWNq?=
 =?utf-8?B?MmdQSFU1OS9WR3ZDMHo1MkNTQkdITkVsaXg3bFZMWW83akRzU0NVY3pVMVlV?=
 =?utf-8?B?VXhRa0tvMHN0Z3Z5M1NJZmw5NlhHV2pyYVJlY3cxRXJzNzBiMnBJTWhDTlNF?=
 =?utf-8?B?Qk93bG52dDZmdUgrcXhvQXo4amt2VXNpa1lTMjlicW5sVXVVQlBuRlJreEJ4?=
 =?utf-8?B?aFRqZnMzS1JWbEpMNWtSbHh1aVZ4MERBV0wzR0w1aEZoMGZNem1QRFJKOXVz?=
 =?utf-8?B?MTJ0aGRFQTJuVi9pVmxXaUtreTExdlJSK1ErZEhJMG9vVVEzRzFyVDNjU0lC?=
 =?utf-8?Q?hmC7AYID25SFreXTYK?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a08838f-1144-4a74-0987-08df60064466
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:33:34.3475
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NXT4Um7IcHtf0M+K7V166YsYsneyvF6De4zlXN65twZjQWHNgxh1hT+Zq8SbYhPx2Z5n6jULpcVdR2yQ8GWIhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8378

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBGcmllZGVyIFNjaHJlbXBmIDxm
cmllZGVyQGZyaXMuZGU+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDIyLCAyMDI2IDQ6MjEg
UE0NCj4gVG86IEFkcmlhbiBIdW50ZXIgPGFkcmlhbi5odW50ZXJAaW50ZWwuY29tPjsgQm91Z2gg
Q2hlbg0KPiA8aGFpYm8uY2hlbkBueHAuY29tPjsgVWxmIEhhbnNzb24gPHVsZmhAa2VybmVsLm9y
Zz47IEZyYW5rIExpDQo+IDxmcmFuay5saUBueHAuY29tPjsgU2FzY2hhIEhhdWVyIDxzLmhhdWVy
QHBlbmd1dHJvbml4LmRlPjsgUGVuZ3V0cm9uaXgNCj4gS2VybmVsIFRlYW0gPGtlcm5lbEBwZW5n
dXRyb25peC5kZT47IEZhYmlvIEVzdGV2YW0gPGZlc3RldmFtQGdtYWlsLmNvbT47DQo+IENocmlz
IEJhbGwgPGNqYkBsYXB0b3Aub3JnPjsgU2hhd24gR3VvIDxzaGF3bi5ndW9AbGluYXJvLm9yZz4N
Cj4gQ2M6IGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc7IGlteEBsaXN0cy5saW51eC5kZXY7IGRs
LVMzMiA8UzMyQG54cC5jb20+Ow0KPiBsaW51eC1hcm0ta2VybmVsQGxpc3RzLmluZnJhZGVhZC5v
cmc7IEZyaWVkZXIgU2NocmVtcGYNCj4gPGZyaWVkZXIuc2NocmVtcGZAa29udHJvbi5jb20+OyBz
dGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFtQQVRDSF0gbW1jOiBzZGhjaS1lc2Ro
Yy1pbXg6IENsZWFyIGVNTUMgYm9vdCBtb2RlIG9uIHVTREhDIGluaXQNCj4gDQo+IEZyb206IEZy
aWVkZXIgU2NocmVtcGYgPGZyaWVkZXIuc2NocmVtcGZAa29udHJvbi5jb20+DQo+IA0KPiBXaGVu
IHRoZSBpLk1YIGJvb3QgUk9NIHRyaWVzIGFuIGVNTUMgZmFzdCBib290IG9uIGEgdVNESEMgYW5k
IHRoZW4gZmFsbHMNCj4gYmFjayB0byBhbm90aGVyIGJvb3QgZGV2aWNlLCBpdCBsZWF2ZXMgdGhl
IGVNTUMgYm9vdCBtb2RlIGVuYWJsZWQgaW4gdGhlDQo+IE1NQ19CT09UIHJlZ2lzdGVyLiBJbiBi
b290IG1vZGUgdGhlIGNvbnRyb2xsZXIgZG9lcyBub3QgY29tcGxldGUgYW55DQo+IGNvbW1hbmQs
IHNvIGV2ZXJ5IGNvbW1hbmQgZW5kcyB3aXRoICJUaW1lb3V0IHdhaXRpbmcgZm9yIGhhcmR3YXJl
IGNtZA0KPiBpbnRlcnJ1cHQiIGFuZCB0aGUgZU1NQyBpcyBuZXZlciBkZXRlY3RlZC4gVGhlIHNv
ZnR3YXJlIHJlc2V0IGRvZXMgbm90IGNsZWFyDQo+IE1NQ19CT09ULg0KPiANCj4gVGhpcyBoYXBw
ZW5zIGZvciBleGFtcGxlIG9uIGkuTVg4TU0gYm9hcmRzIHdpdGggdGhlc2UgYm9vdCBmdXNlczoN
Cj4gDQo+ICAgQlRfRlVTRV9TRUwgICAgICAgID0gMSAgICBib290IGNvbmZpZ3VyYXRpb24gZnJv
bSBmdXNlcw0KPiAgIEJPT1RfQ0ZHWzE0OjEyXSAgICA9IDAxMCAgYm9vdCBmcm9tIE1NQy9lTU1D
DQo+ICAgQk9PVF9DRkdbMTE6MTBdICAgID0gMDAgICBVU0RIQzENCj4gICBCT09UX0NGR1s3XSAg
ICAgICAgPSAxICAgIGZhc3QgYm9vdA0KPiANCj4gSWYgdGhlIGVNTUMgY29udGFpbnMgbm8gdmFs
aWQgYm9vdCBpbWFnZSwgdGhlIHByaW1hcnkgYm9vdCBmYWlscyBhbmQgdGhlIFJPTQ0KPiBmYWxs
cyBiYWNrIHRvIHRoZSBTRC9NTUMgbWFudWZhY3R1cmUgbW9kZSwgd2hpY2ggYm9vdHMgZnJvbSB0
aGUgU0QgY2FyZCBvbg0KPiBVU0RIQzIuIFVTREhDMSBzdGF5cyBpbiBib290IG1vZGUsIGFuZCB1
bmxlc3MgdGhlIGJvb3Rsb2FkZXIgaW5pdGlhbGl6ZXMgdGhlDQo+IGVNTUMgY29udHJvbGxlciwg
TGludXggY2Fubm90IHVzZSB0aGUgZU1NQy4gVS1Cb290IGNsZWFycyBNTUNfQk9PVCBpbiBpdHMN
Cj4gdVNESEMgaW5pdCBzaW5jZSBVLUJvb3QgY29tbWl0IGY1MzIyNWNjZTQwNg0KPiAoIm1tYzog
ZnNsOiByZXNldCB0byBub3JtYWwgYm9vdCBtb2RlIHdoZW4gZU1NQyBmYXN0IGJvb3QiKS4NCj4g
DQo+IENsZWFyIE1NQ19CT09UIGluIHNkaGNpX2VzZGhjX2lteF9od2luaXQoKSB0b2dldGhlciB3
aXRoIHRoZSBvdGhlciByZWdpc3Rlcg0KPiBzZXR0aW5ncyB0aGUgUk9NIGNvZGUgbGVhdmVzIGJl
aGluZC4NCj4gDQo+IEZpeGVzOiA5NWEyNDgyYTliYWEgKCJtbWM6IHNkaGNpLWVzZGhjLWlteDog
YWRkIGJhc2ljIGlteDZxIHVzZGhjIHN1cHBvcnQiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVs
Lm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBGcmllZGVyIFNjaHJlbXBmIDxmcmllZGVyLnNjaHJlbXBm
QGtvbnRyb24uY29tPg0KDQpHb29kIGNhdGNoIQ0KDQpSZXZpZXdlZC1ieTogSGFpYm8gQ2hlbiA8
aGFpYm8uY2hlbkBueHAuY29tPg0KDQpSZWdhcmRzDQpIYWlibyBDaGVuDQo+IC0tLQ0KPiAgZHJp
dmVycy9tbWMvaG9zdC9zZGhjaS1lc2RoYy1pbXguYyB8IDEwICsrKysrKysrKysNCj4gIDEgZmls
ZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9t
bWMvaG9zdC9zZGhjaS1lc2RoYy1pbXguYyBiL2RyaXZlcnMvbW1jL2hvc3Qvc2RoY2ktDQo+IGVz
ZGhjLWlteC5jDQo+IGluZGV4IGU5NzJkZTQyYjQ0NDcuLjgzZjJlMGI3MDJiOGEgMTAwNjQ0DQo+
IC0tLSBhL2RyaXZlcnMvbW1jL2hvc3Qvc2RoY2ktZXNkaGMtaW14LmMNCj4gKysrIGIvZHJpdmVy
cy9tbWMvaG9zdC9zZGhjaS1lc2RoYy1pbXguYw0KPiBAQCAtNTEsNiArNTEsNyBAQA0KPiAgI2Rl
ZmluZSBFU0RIQ19ERUJVR19TRUxfQURNQV9TVEFURQkJNQ0KPiAgI2RlZmluZSBFU0RIQ19ERUJV
R19TRUxfRklGT19TVEFURQkJNg0KPiAgI2RlZmluZSBFU0RIQ19ERUJVR19TRUxfQVNZTkNfRklG
T19TVEFURQk3DQo+ICsjZGVmaW5lIEVTREhDX01NQ19CT09UCQkJMHhjNA0KPiAgI2RlZmluZSBF
U0RIQ19XVE1LX0xWTAkJCTB4NDQNCj4gICNkZWZpbmUgIEVTREhDX1dUTUtfREVGQVVMVF9WQUwJ
CTB4MTA0MDEwNDANCj4gICNkZWZpbmUgIEVTREhDX1dUTUtfTFZMX1JEX1dNTF9NQVNLCTB4MDAw
MDAwRkYNCj4gQEAgLTE2MTIsNiArMTYxMywxNSBAQCBzdGF0aWMgdm9pZCBzZGhjaV9lc2RoY19p
bXhfaHdpbml0KHN0cnVjdCBzZGhjaV9ob3N0DQo+ICpob3N0KQ0KPiAgCQkvKiBkaXNhYmxlIERM
TF9DVFJMIGRlbGF5IGxpbmUgc2V0dGluZ3MgKi8NCj4gIAkJd3JpdGVsKDB4MCwgaG9zdC0+aW9h
ZGRyICsgRVNESENfRExMX0NUUkwpOw0KPiANCj4gKwkJLyoNCj4gKwkJICogUk9NIGNvZGUgbGVh
dmVzIHRoZSBlTU1DIGJvb3QgbW9kZSBlbmFibGVkIGFmdGVyIGFuDQo+IGVNTUMNCj4gKwkJICog
ZmFzdCBib290IGF0dGVtcHQsIGUuZy4gd2hlbiBpdCBmYWxscyBiYWNrIHRvIGFub3RoZXIgYm9v
dA0KPiArCQkgKiBkZXZpY2UuIEluIGJvb3QgbW9kZSB0aGUgY29udHJvbGxlciBkb2VzIG5vdCBj
b21wbGV0ZSBhbnkNCj4gKwkJICogY29tbWFuZC4gVGhlIHNvZnR3YXJlIHJlc2V0IGRvZXMgbm90
IGNsZWFyIHRoaXMgcmVnaXN0ZXIsDQo+ICsJCSAqIHNvIGNsZWFyIGl0IGhlcmUuDQo+ICsJCSAq
Lw0KPiArCQl3cml0ZWwoMHgwLCBob3N0LT5pb2FkZHIgKyBFU0RIQ19NTUNfQk9PVCk7DQo+ICsN
Cj4gIAkJLyoNCj4gIAkJICogRm9yIHRoZSBjYXNlIG9mIGNvbW1hbmQgd2l0aCBidXN5LCBpZiBz
ZXQgdGhlIGJpdA0KPiAgCQkgKiBFU0RIQ19WRU5EX1NQRUMyX0VOX0JVU1lfSVJRLCBVU0RIQyB3
aWxsIGdlbmVyYXRlIGENCj4gDQo+IC0tLQ0KPiBiYXNlLWNvbW1pdDogODdiNjk3NTVjZmQzMGYw
MjhmOGY4ODIyYTdmMWVhODgwMzZmN2Q4OA0KPiBjaGFuZ2UtaWQ6IDIwMjYxMjIyLWZlYXR1cmUt
ZXNkaGMtaW14LWNsZWFyLW1tYy1ib290LTc3MzM2ZmEzNGUwNQ0KPiANCj4gQmVzdCByZWdhcmRz
LA0KPiAtLQ0KPiBGcmllZGVyIFNjaHJlbXBmIDxmcmllZGVyLnNjaHJlbXBmQGtvbnRyb24uY29t
Pg0KDQo=
