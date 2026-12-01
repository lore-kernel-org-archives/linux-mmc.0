Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796086674;
	b=Yc8IQo89cE8ZWwKXgNcjzvlQ5Odypn9i4p+gop2vFBcTVRKoKhvHM2+30uXZnBQaOlUo
	 8k3//BLj0rimoOz/4qpcWqCvCy5ZY7Rw6fWTzEkkpvON0LwDBgMMcGO04Kkirg4fZueNM
	 DW7s5nO6c04uZj8fPqhBgf60ETPIQdAL5UCjEM/wN/qljkTQcniewwecRVInRn3xuS5bn
	 Bx7S/e35NbBcNgC6mlr//6ti32JhAWXsX2aTF+SNXXuXfXJ6nClNcjOxG4PABQ851fbx1
	 3Z1s/3I8DPX7RageRmBFb8G5gOmRvb59P1nnEY1F0ntAcWJghowY0BnWPpci7vqPrZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086674;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=NCVDvz0TmEjv97UcThugs/Diwex9cVvUr8JBg2jpds4=;
	b=1rewJbq/wm0mOaajmKGSVbYJn5bjxeqzk28mrPa/PQCLyCJ4h7VRpM2asKlLCducG1pA
	 cSRrwhMasICAgKJwjjsKEUno0+zICLEXcdRv5EM8lVCImP3JYmW6hB2/anziQyYW6tMWN
	 4INlDPlbOoQFgqkaDQE2TwSxiRSlNOm5DMZb37VCXJ6F4lbJfciu4UMbzjPlLavXbcdt4
	 dsllAr2AhXbHxKTjiAn1cSCm+KaWd2a+8l6ycHd8RplE+bSGghGnScROl3mcoDa6jc0dQ
	 NySbM9HrkQhzgQW4g0l/rVW3kZk+Q8czNH5/TTotbx8wxQJw168t3uEOX3JIyXGCVMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=genesyslogic.com.tw;
	spf=pass smtp.mailfrom=genesyslogic.com.tw;
	dkim=pass header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=QgsxsS3M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.73
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022073.outbound.protection.outlook.com [40.107.75.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A16A606A31A;
	Tue,  1 Dec 2026 00:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A16A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=QgsxsS3M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zihiy/2Rp1YWFK75S+YqpyEJFRQdgSrIODZ4xbK0f6J35Oi8XDB+v9SPcvEjKNKFnZLDtxY/o9aoYUyW39j5bsbr2z2tf035RCjdyHMDC8AEBhIv5wiM8l3dq8OaiW1ux8VYuIBXO7UyGJjulGkorSm3UQXw3HBbI0EncILiUrmweonOEbBsfoMKhoUwkSMzszBTIkbC9ExnjMVnrn+r9gfqAw/vbU762cJN//pZu0+opCbOiOSCzea9exQRCtIlNBq/644PE4CDdtL84cJWsJq5U1FwRqfTyQK25BOtfMk6QtSF7JzTK/DJZ+W2Ovh13LtX6UHaxBuTDCqDw3GDuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NCVDvz0TmEjv97UcThugs/Diwex9cVvUr8JBg2jpds4=;
 b=sbyjqTnjpdg65GA6T4h23kaU0jIlWKJ1OEKKMD5t9bqDJw4DWfZFGUfeAqzefOsAS0ZCoKkRsqZUaIbWX4h4+QUCJ1W9lm1kZcHDJ5p2zNuDvE+q0YnZcpL43UHG8POqxBC5opfOz5Kv3aWeq/q2xI/UZncx9HFfvP12+xAUanyHHFP1joOSQnig3rfZpZjKzwLSKmWY2YiW62jtwY3NWK4TZuBRt4sLCqrR6iC1LaK4Fjm3xa+UuU1dKntSJIgA+hJwEgntgfC+Dr1u1omdd8tbYPSlYxjnEzgXe3v3aPKndBViILb3daH1qb7ogJIh4tYL6KZ31jWfhIv5SfwLDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=genesyslogic.com.tw; dmarc=pass action=none
 header.from=genesyslogic.com.tw; dkim=pass header.d=genesyslogic.com.tw;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=genesyslogic.com.tw;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NCVDvz0TmEjv97UcThugs/Diwex9cVvUr8JBg2jpds4=;
 b=QgsxsS3MUaIBp0LsZd7bb3xI980oikCivgZ0eJangmeoLKKBVkSJ3vqW28SyLDlk2ZFvK+szf1jfNWIHqDO5iJOCJy+6R6zwbLrYZlZ0Oc/S+11y4w+QvG0cdtq3OR189Ls1AGfAZzUFfw+WtNwimuYJ323Lh4C9s0Ng8CxKa2Djd1M6i7xQKw57r+v3gvUwTUVhecYuD1kaqqpK9JiK9ac6GRECnO8vYnrYsq3srxOK5HayvGtK1lcDxgz1wwjMxVVwp280TUEUEj1RjChR6gvQh+9+Voph//+ZyGHtAU7+0kJ7TcL5BQLOxZjxTGXzZpVFrIVeL2LFx9pYzGKGlw==
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 (2603:1096:400:1c0::6) by SI2PR01MB4369.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 1 Dec 2026 00:57:49 +0000
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272]) by TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 00:57:48 +0000
From: =?utf-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?=
	<Ben.Chuang@genesyslogic.com.tw>
To: Adrian Hunter <adrian.hunter@intel.com>, "palliprath@chromium.org"
	<palliprath@chromium.org>
CC: "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook
	<svenva@chromium.org>, Tomasz Figa <tfiga@chromium.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter
	<seth.coulter5@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	=?utf-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>
Subject: RE: [PATCH] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and restore
 hw settings on resume
Thread-Topic: [PATCH] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Index: AQHdfYUrzf5gaqGUFUSzcWD1WLOjd7dFRF6AgACrhBCAAHASgIAA/Tkw
Date: Tue, 1 Dec 2026 00:57:48 +0000
Message-ID:
 <TYZPR01MB4260DF684C1ABC872E34EA0CD74D2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
References: <20261126-gl9763e-lpm-ordering-v1-1-71ce1b4edb89@chromium.org>
 <e48e5228-2aac-43a9-ae55-a53d0d7f2807@intel.com>
 <TYZPR01MB42603774188A7659735525F1D74E2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <659248ef-d0b5-414e-9f77-4f9eff3e4622@intel.com>
In-Reply-To: <659248ef-d0b5-414e-9f77-4f9eff3e4622@intel.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=genesyslogic.com.tw;
x-ms-traffictypediagnostic: TYZPR01MB4260:EE_|SI2PR01MB4369:EE_
x-ms-publictraffictype: Email
client-request-id: 8358c1a6-5b0e-4d26-b7cd-6daafc3369b2
request-id: 57ef3f50-cd03-4b48-89f1-08df4f461e88
x-ms-office365-filtering-correlation-id: 57ef3f50-cd03-4b48-89f1-08df4f461e88
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 oykXtPaahPSlBemxt1JHzytmIDfYxOtBIKv+vJRu3pox4iqhGmbIm3tBylzKTdlGmYQOyssawAtfo/u+1zU98/bn3kqccPseRkP8+hUI1fYfzvlO70TVUHNOTmr+HvfgxbWIiE0CBN4uLFbJQAp6aeEuKX+RM8ipvjRbdHy1p9B234Hyjcg6A2V6L4njfC8sl8qHolmqubKsmS1/GI2Lccp/knwWfNmiYhKB8nApJPNxBSOUnIu/dIHesynb47C3uavIDhOvCf6R/p/d/4RsHWEolzufB8QldAm1ANqTjo5JwPSvnSer7WPhoMICOvQkkzn3ieg+rTEFPcWnKdhfULun+OwTutSicyWnKkecIjv/HeyavbQFdQNCejD0dPQxpQEzbFzvtblw3uA2nxd+kan9LhQjhLpm6UTTq0v/Lo8D+gLkmTD0Y5beYpqfrIYhsieKoPCyZicaMv5cd3PgWhjF2nbVdr7c9XqFFOA7dr/SMqYwRjGm8xcp0IRj+nDV5Uv7+50cG3NN82sFIpYpO6fTCiKUeeopGm3hDNdvCrq4Q2o1ZMJOdP8MSg5SjPdN1fREjycapWzYsTb5ZIcua0x9/pekATqpNy7obo5h5hQr+jrCOHHuH4VXbvh5TP30YV12ocwG2ZUZ/+ZPkG5C66Qpanrmeexw7ZJ5GhKU4LpPQ9N0mB05y492JOBr6tZUG1FsA46Ee9uEcnXxKlhhAxVmiRoH5Gl8CID8L8dS8kk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c3ZVaXpYbnhtenhjNlJxVFVYTFVLZXR5SitzUENYOGxPRGRIYTFmWnRTK0Z6?=
 =?utf-8?B?VDBTUHVERmVaY2F2U1EwMGU4Z0k3ZGI3aThCVnJxMEIvbXRDTlBxbGdpa1Bz?=
 =?utf-8?B?WE9qbXpwWnA0UDJwZlB5T3Z6SkVWRTNFc1UwdVlmaTh6ell4a242cVJXYk1G?=
 =?utf-8?B?WlJNMjZDU0hrbHZBdEIybUF1U2R6SWU3QTlWeHVLOXNrcm4yaXRic3lKYUVw?=
 =?utf-8?B?VmdXeUJEdklaZ0Jzek11SUdhd2NvZ3BlbzN5U3hUUlJGRWJVb3ZTNW1kQS9n?=
 =?utf-8?B?UGtLTmtxTU5GWTZVZU9tT3JKYk44azdoNkkxbGJxejBZaWl2YXhQek4wcVhC?=
 =?utf-8?B?VTIyNFdNOGNWSHp1ZnMwbTlZU21YUHlaZWRXL0YvcVY2THkxSjVsRG9NUGNC?=
 =?utf-8?B?dTgyN3FTTEpnaG16VVJ1WEVERndJSnlDaTFkM1hLbERnVk4xTkRlSWJSSkFP?=
 =?utf-8?B?UWZkZW5FYWhxb1lzNTAxVFRSRTNXQ2pncU0xai9sSUJSTmI1SWpDcVpCT05Y?=
 =?utf-8?B?NXUwbkpra3BoU1dlcnZiRk9lNTkxcmtkSmRCV1F3aDFISDdjcEhmYnNDdnJ0?=
 =?utf-8?B?Y3NiVzNEM25NNGUzdGxrbmV0Umg4bndqZnZXUHQyT2h2akU4WVZVNGtwT3g1?=
 =?utf-8?B?UCtmYnVGWEhEL3hnRUlvaElzSkZTUi9aWDQrMUlnUlpJYmhZSXU5NzBIZUJk?=
 =?utf-8?B?S2phQWRmNGNHc1EzWU1kamppRjB4em1mWkIweHRLUk15NzZUbTFGaGxRNnE5?=
 =?utf-8?B?RllQSXBZekdlVWQ1dVZSNHRFQkxnUDRUcGhjVjMvc3B0SWhhZDc5Q1R4bTVw?=
 =?utf-8?B?SFFEbjJ5RmJ4TGhDcWVoNlIrUmk0VE1UeGlLNW1keHhmWTFvWVc5ZWIrczk0?=
 =?utf-8?B?NDc4bnUxb2pNMStObGN3cy9ONUtrM0ZzOHV5aGV2eXFYL1lTSHViMUxmbCtz?=
 =?utf-8?B?c0hUcWU5L0xTMWJ5ZkQxUlJGbEQ3NDlaWUl5OW9oQ1J4bWh4aHlrd1VCY29R?=
 =?utf-8?B?dURFNjNhN01HSVkydkRsbG13dlZIQkRkaURjTU9kbzRCTG9SUXlhRVpQaVZG?=
 =?utf-8?B?TjdMWnN0czZRd2F0NHVyRWk0bytlTkF6SEJpblRvZjBBdVVqQS96UWZrR2o1?=
 =?utf-8?B?SlNVdXdmY0NXeTRyakNZZHlrOGQwbVB2Wml0MEttOXA0S3dZRXZkbmxZWE1q?=
 =?utf-8?B?WWsxMWRRbFovNzlkV1UzQXI5L3lqZXZqZmRxMGYxS25DWkljRjJSdHYyN2RE?=
 =?utf-8?B?Um1BUjRKYjBmOHpxRGJLSVJiSHFUenIzbDJ5cnRPTHFWVWJJc2JrOENnNjFQ?=
 =?utf-8?B?RWk3SzNJR2FFT21KM2lSaSsrOS9nY0c5WnFxQitHS24yL2VuL1NpN1E1Zmwv?=
 =?utf-8?B?SGlhM1FPZXVxcGREL01Fck43K05sMm94N2tEQnI2ZFgwZzNWUjZabzg2TnVy?=
 =?utf-8?B?K0Q0OG0rcDU5TFZaL0pJUGRYRmlBUzRWb2c2eXFjK1A1MkZDUXArbHRjRlhZ?=
 =?utf-8?B?eEFlYW9tejZCQW5EQlR5SnA2WnZCNmJEWmlEOCtNWnVTb04vRktsVmtwZnl4?=
 =?utf-8?B?a3EyRWpORDNLQ3dEdTB2NklOQk0wMTJOT1c2VlZHZlZlNnpEWkQ1dHJlL3J4?=
 =?utf-8?B?VUtYVHlmbkl5V0hnUU1KSmI4QUJDWTRqTkNkSHNnUnFSeHA3dUlzOWFSWkg4?=
 =?utf-8?B?VTQyTkhZVWpKcXQ4S1Y1Snc3VVk0UktJbzA4RFl2b1lBaUZyVlB0SkF6RnUr?=
 =?utf-8?B?ZEpYVVBuNUxKM1VwYkdNRG5CdTRBZVU0ZUVpbUt4QnJibW1nWnlkcGZ1b2ZJ?=
 =?utf-8?B?QzMzMS9NY2dkbU1xWGEydWt3aWExZjg1Ny9QK2swTUttM3dqRHR6WitsaUQ5?=
 =?utf-8?B?RkFJLytOM1AvRWUwZFlwOXAvN2FCNWVxVURqSG1JWENFdE9NSmtMTk12eGdv?=
 =?utf-8?B?OVF4QkR5R254eWFWTkhPbDhQNmVkVG44M0ZMaHY2YzJxK0IwcjVxVnh6TFFr?=
 =?utf-8?B?N3dPUlVYUU41dzAvd1FGY0RDeFJCL2dnM0RmK3NwZVpiSnB5bDcrc2lJdk8r?=
 =?utf-8?B?VXNScUllL3BjdnZnZE5WbC9reWEzdFhIRHZ5L29rRHVsbTV2L25QSFVVSWVL?=
 =?utf-8?B?VUVvenAvdU9BM2YvU2NjampKV1pWMGJmalNBL0VVT3RDTUFqcjgrN0RvNXh4?=
 =?utf-8?B?RGptczRRTzNtZ0ZqdGRJNUV4UnYvc0lZZGx4R3BxaUZLOHFRaTUrZDdDeVJV?=
 =?utf-8?B?Tk9SdUhDWjZSc3pxazFiUEJ4bmFPV0o0TkpSdFlLdklsVFUyeVRWNnFLV2pt?=
 =?utf-8?B?SGpiNW9RWTBQZ0JhZ2ZyUFFlWGJhY2xnSnpCL3VmZG5WZFJoZEdtSVZRaEVK?=
 =?utf-8?Q?RDsjxdCdfKeBHUok=3D?=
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
X-OriginatorOrg: genesyslogic.com.tw
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR01MB4260.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57ef3f50-cd03-4b48-89f1-08df4f461e88
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 00:57:48.8050
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e753840-bf6b-40a1-9645-185818deeb52
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UTd+9OSIFU6UEWoq378k4iyyGfM3j2+SFO9Z9aoA2LkiR4q4D0u8RbyZOcWYCg5GE88aYvyzdJZDnNsKkYL9OK3sLfXF91SdGaLnvCzyGF4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR01MB4369

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQWRyaWFuIEh1bnRlciA8
YWRyaWFuLmh1bnRlckBpbnRlbC5jb20+DQo+IFNlbnQ6IE1vbmRheSwgTm92ZW1iZXIgMzAsIDIw
MjYgNTozMSBQTQ0KPiBUbzogQmVuQ2h1YW5nW+iOiuaZuumHj10gPEJlbi5DaHVhbmdAZ2VuZXN5
c2xvZ2ljLmNvbS50dz47IHBhbGxpcHJhdGhAY2hyb21pdW0ub3JnDQo+IENjOiBsaW51eC1tbWNA
dmdlci5rZXJuZWwub3JnOyBTdmVuIHZhbiBBc2hicm9vayA8c3ZlbnZhQGNocm9taXVtLm9yZz47
IFRvbWFzeiBGaWdhIDx0ZmlnYUBjaHJvbWl1bS5vcmc+Ow0KPiBsaW51eC1rZXJuZWxAdmdlci5r
ZXJuZWwub3JnOyBzdGFibGVAdmdlci5rZXJuZWwub3JnOyBTZXRoIENvdWx0ZXIgPHNldGguY291
bHRlcjVAZ21haWwuY29tPjsgVWxmIEhhbnNzb24NCj4gPHVsZmhAa2VybmVsLm9yZz47IFNlYW5I
WUNoZW5b6Zmz5a6j5LuwXSA8U2VhbkhZLkNoZW5AZ2VuZXN5c2xvZ2ljLmNvbS50dz4NCj4gU3Vi
amVjdDogUmU6IFtQQVRDSF0gbW1jOiBzZGhjaS1wY2ktZ2xpOiBHTDk3NjNFOiBGaXggTFBNIG9y
ZGVyaW5nIGFuZCByZXN0b3JlIGh3IHNldHRpbmdzIG9uIHJlc3VtZQ0KPg0KPiBPbiAzMC8xMS8y
MDI2IDA1OjEwLCBCZW5DaHVhbmdb6I6K5pm66YePXSB3cm90ZToNCj4gPg0KPiA+PiAtLS0tLU9y
aWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiA+PiBGcm9tOiBBZHJpYW4gSHVudGVyIDxhZHJpYW4uaHVu
dGVyQGludGVsLmNvbT4NCj4gPj4gU2VudDogTW9uZGF5LCBOb3ZlbWJlciAzMCwgMjAyNiAxMjoz
NiBBTQ0KPiA+PiBUbzogQmVuQ2h1YW5nW+iOiuaZuumHj10gPEJlbi5DaHVhbmdAZ2VuZXN5c2xv
Z2ljLmNvbS50dz47IFZpY3RvciBTaGloIDx2aWN0b3Iuc2hpaEBnZW5lc3lzbG9naWMuY29tLnR3
Pg0KPiA+PiBDYzogbGludXgtbW1jQHZnZXIua2VybmVsLm9yZzsgU3ZlbiB2YW4gQXNoYnJvb2sg
PHN2ZW52YUBjaHJvbWl1bS5vcmc+OyBUb21hc3ogRmlnYSA8dGZpZ2FAY2hyb21pdW0ub3JnPjsN
Cj4gPj4gbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZzsgc3RhYmxlQHZnZXIua2VybmVsLm9y
ZzsgU2V0aCBDb3VsdGVyIDxzZXRoLmNvdWx0ZXI1QGdtYWlsLmNvbT47DQo+IHBhbGxpcHJhdGhA
Y2hyb21pdW0ub3JnOw0KPiA+PiBVbGYgSGFuc3NvbiA8dWxmaEBrZXJuZWwub3JnPg0KPiA+PiBT
dWJqZWN0OiBSZTogW1BBVENIXSBtbWM6IHNkaGNpLXBjaS1nbGk6IEdMOTc2M0U6IEZpeCBMUE0g
b3JkZXJpbmcgYW5kIHJlc3RvcmUgaHcgc2V0dGluZ3Mgb24gcmVzdW1lDQo+ID4+DQo+ID4+IEhp
IEJlbiwNCj4gPj4NCj4gPj4gQW55IGNvbW1lbnRzIG9uIHRoaXM/DQo+ID4+DQo+ID4NCj4gPiBI
aSBBZHJpYW4gYW5kIEF0aGlyYSwNCj4gPg0KPiA+IEdMOTc2M0UgaGFzIGJlZW4gaW4gRU9MIHN0
YXR1cyBmb3IgcXVpdGUgc29tZSB0aW1lLg0KPg0KPiBNYW51ZmFjdHVyZXIgRU9MIGRvZXMgbm90
IG1lYW4gYW55dGhpbmcgdG8gdGhlIGtlcm5lbC4NCj4NCj4gPiBGcm9tIGEgY29kZSBsb2dpYyBw
ZXJzcGVjdGl2ZSwgdGhpcyBzZWVtcyBhY2NlcHRhYmxlLA0KPg0KPiBOby4NCj4NCj4gPiBhbHRo
b3VnaCB0aGF0IGRvZXMgbm90IGFkZHJlc3MgYW55IHBvdGVudGlhbCBwb3dlciBjb25zdW1wdGlv
biBpbXBsaWNhdGlvbnMuDQo+DQo+IFBsZWFzZSBjb25zaWRlciByZXZpZXdpbmcgdGhlIHBhdGNo
Lg0KDQpIaSBBZHJpYW4sDQoNCkknbGwgbmVlZCBzb21lIHRpbWUgdG8gcmVmcmVzaCBteSB1bmRl
cnN0YW5kaW5nIG9mIHRoZSBvcmlnaW5hbA0Kd29ya2Fyb3VuZCBhbmQgcmVsYXRlZCBjb2RlLg0K
DQpMZXQgbWUgdGFrZSBhIGxvb2ssIGFuZCBJJ2xsIGZvbGxvdyB1cCB3aXRoIGFueSBjb21tZW50
cyBJIG1heSBoYXZlLg0KDQpCZXN0IHJlZ2FyZHMsDQpCZW4gQ2h1YW5nDQpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXw0KDQpHZW5lc3lzIExvZ2ljIEVtYWlsIENvbmZpZGVudGlhbGl0
eSBOb3RpY2U6DQpUaGlzIG1haWwgYW5kIGFueSBhdHRhY2htZW50cyBtYXkgY29udGFpbiBpbmZv
cm1hdGlvbiB0aGF0IGlzIGNvbmZpZGVudGlhbCwgcHJvcHJpZXRhcnksIHByaXZpbGVnZWQgb3Ig
b3RoZXJ3aXNlIHByb3RlY3RlZCBieSBsYXcuIFRoZSBtYWlsIGlzIGludGVuZGVkIHNvbGVseSBm
b3IgdGhlIG5hbWVkIGFkZHJlc3NlZSAob3IgYSBwZXJzb24gcmVzcG9uc2libGUgZm9yIGRlbGl2
ZXJpbmcgaXQgdG8gdGhlIGFkZHJlc3NlZSkuIElmIHlvdSBhcmUgbm90IHRoZSBpbnRlbmRlZCBy
ZWNpcGllbnQgb2YgdGhpcyBtYWlsLCB5b3UgYXJlIG5vdCBhdXRob3JpemVkIHRvIHJlYWQsIHBy
aW50LCBjb3B5IG9yIGRpc3NlbWluYXRlIHRoaXMgbWFpbC4NCg0KSWYgeW91IGhhdmUgcmVjZWl2
ZWQgdGhpcyBlbWFpbCBpbiBlcnJvciwgcGxlYXNlIG5vdGlmeSB1cyBpbW1lZGlhdGVseSBieSBy
ZXBseSBlbWFpbCBhbmQgaW1tZWRpYXRlbHkgZGVsZXRlIHRoaXMgbWVzc2FnZSBhbmQgYW55IGF0
dGFjaG1lbnRzIGZyb20geW91ciBzeXN0ZW0uIFBsZWFzZSBiZSBub3RlZCB0aGF0IGFueSB1bmF1
dGhvcml6ZWQgdXNlLCBkaXNzZW1pbmF0aW9uLCBkaXN0cmlidXRpb24gb3IgY29weWluZyBvZiB0
aGlzIGVtYWlsIGlzIHN0cmljdGx5IHByb2hpYml0ZWQuDQpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXw0KDQpHZW5lc3lzIExvZ2ljIHdpbGwgcGFydGljaXBhdGUgaW4gQ0VTIDIwMjcg
KEphbnVhcnkgNi05LCAyMDI3KS4gVmlzaXQgb3VyIGJvb3RoIGF0IDM2MTIzIGluIHRoZSBTb3V0
aCBIYWxsIDIsIExhcyBWZWdhcy4NCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQo=
