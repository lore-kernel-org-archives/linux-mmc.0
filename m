Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796723930;
	b=mobm+gfD8uhfvQOWGRqBOZmjt38C+80dyhvnRHh567yLGiFxcU8kT1ou3h4phcAA/DQa
	 s0A8+knPoEpePeLfO8VcTZnkSbEEUeZzPbAu1WzzhSJpP61BUT/l/3yPS4kGbrzwTx4im
	 Xv2wnJOs9IWUpoNNAHie506xvkvGeTq6BoqhXBWtEzqzbAvKvaAahdHuPeNjsgZI7PxMa
	 RV0rCc751GkkDit3MuHcvzOHsFYurSTrZZMdFbXjyZXBkOQ7xLW3z7QgcWkS8fMtNOrfU
	 m2jkPc/zfd83dZZBF4k0MjNYuKK3Ch6kOW/j9wxoDuCWbv4Q6bn7nTcb2GS8w43UIUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723930;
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
	bh=lojQNtxcUQaae3BDRh7dGkHV++5gZ6Y4gX6iG2/Q2UI=;
	b=N8YdOoLVuVHYomlgEKlgh1N5HbKGAP7BF6W4zKry4Zhnk9bgfPfAWLte5uhT9ElxaadL
	 jmL5dPVcO+ZET8tTTFkAgnUqqV7H7RC127ZrlOv5jvE3op/ZFmJNhn7wXvYR0txAK34LQ
	 h/TlFb9OaMhgYMdewrJtG9ZxCdgignNbnWgtQJCz95MwNmB4TnsWv1/EXdiI24Ogxwjk9
	 tR+uHYyp1/1BGala84YtnF1UckLCkkEmDgeLITcIFkjwgIQ3Pi6v+qvui7iprbGC5jb0m
	 /8cQqda0TBCuYyFzCzURB63d66zMGZhO+4Hc2Stg79H3MxoO3MFQGFVxON2P/6Oau8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=genesyslogic.com.tw;
	spf=pass smtp.mailfrom=genesyslogic.com.tw;
	dkim=pass header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=npce9sHJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.135
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022135.outbound.protection.outlook.com [52.101.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD75606A33E;
	Tue,  8 Dec 2026 09:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD75606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=npce9sHJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wbp6RhYw/FLZUKf6k2tSQHD9QzsU0R0zxtIlxX5AFuWJp9Vmw7ywvqryLamVlhk1nhTbO8CIuxlLOzw2PM3FP/+iQK4CdOrCTvQQEWbghl+uKqTNIhg/SBK2LHXe2oq9brOq/4o0vKbTy9YIgsz1H7vzBBwwP+JVYShRKsEIthbAbeLyIOgrT/sH8hxe1iVo8jD5I1yq7MibzWeiBQyiaiv2YMQEQ04I1620pOumrkgXEk+pgzdwVO4cilXAMB3mT8yDGJ+dNvG/GjPMgwjv1xoIb3/5ZJwib2JaNn8teRxsT/jl8uwh/Pmy9pOlr00QSsYuudEjrqSayIWF7iXsWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lojQNtxcUQaae3BDRh7dGkHV++5gZ6Y4gX6iG2/Q2UI=;
 b=SnFT9Zh6PEWcKIwhHDHbFUBREBKWznUcq2m5iOUxl4guordDXZBgjIMpXv6WFcyGicV7xsiKDxxnkbjewWzJwHGAxhm3LPIFdcmgKx5N5FEva6+J6tqwT86MccEzcKX9r97dMDu0OqnKOuIO1P6H2ET/YkeTx51Vsdz6DwjYIdCX1wTHrpvgwDM+8o4LYWHQDZCnVTqXR1y31LBHvJQSMFRLvOjD9IIn43fJhBbu0iRTNWDbqwxAb5S5SDwZiEsRoYrXm60Jd2GY9jsOCFU44PubzULa+M24HqdxJnitvu/wibp7MIiTo23EskY6qnu7YVQAP+A7sUOItsbm1sjV2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=genesyslogic.com.tw; dmarc=pass action=none
 header.from=genesyslogic.com.tw; dkim=pass header.d=genesyslogic.com.tw;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=genesyslogic.com.tw;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lojQNtxcUQaae3BDRh7dGkHV++5gZ6Y4gX6iG2/Q2UI=;
 b=npce9sHJOPE7x87how3OQXc1LUMz+HGM/ulxC7wt+qXIIePqniJ4E2917OLDrgXsVGEd9f48BIOFZ+1CPdvn4xVf5rMg0h6Zg5lBC8N0j+5WAU/1yx1j9i2ZI3sRzWRJ1jtBjqzNfzqh1pTTwaVcefighEzl75dsbY0134DPTiCl/ixjATplJ2hwZglUxn4DJtzhLPEQ9o5LwLfiBvWROI5TcdWizmvEtRg9QKy5DoRy/PT52LWjthclEEeyKqk87pPKCZKVFtk+4d4BqAJJpYzd7C9v4s1MATpa7bYhYkPYH0b9vuQ8nEVIOoaSGeRfn/AjfsroclfG40IJW3Tw7g==
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 (2603:1096:400:1c0::6) by TYZPR01MB4481.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 8 Dec 2026 09:58:45 +0000
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272]) by TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:58:44 +0000
From: =?utf-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?=
	<Ben.Chuang@genesyslogic.com.tw>
To: Athira Palliprath <palliprath@chromium.org>
CC: Adrian Hunter <adrian.hunter@intel.com>,
	=?utf-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook
	<svenva@chromium.org>, Tomasz Figa <tfiga@chromium.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter
	<seth.coulter5@gmail.com>, Ulf Hansson <ulfh@kernel.org>, "ulfh@kernel.org"
	<ulfh@kernel.org>
Subject: RE: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Topic: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Index: AQHdgWZbxeZO61pux0KQpGc1vaRj0LdJQxHAgAMrrQCABHdSkIAAHLCAgAHW9PA=
Date: Tue, 8 Dec 2026 09:58:44 +0000
Message-ID:
 <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
In-Reply-To:
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=genesyslogic.com.tw;
x-ms-traffictypediagnostic: TYZPR01MB4260:EE_|TYZPR01MB4481:EE_
x-ms-publictraffictype: Email
client-request-id: 54b27573-203a-4409-8e8d-0fb50805131e
request-id: 40b39b63-7700-43b0-3386-08df5511d89e
x-ms-office365-filtering-correlation-id: 40b39b63-7700-43b0-3386-08df5511d89e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|5023799004|6133799003|261009223027099003|38070700021|18002099003|22082099003|56012099006|261028144727099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003;
x-microsoft-antispam-message-info:
 qACkkxWpnU/Gzkj0eCbgXxV8m2IyJ1DTmtKTDlPls9TKrKoNpg0/QVRv3ZXqoPey2S0oIn3kDMcpIz6UVx0PyZTVSsviU/ayFDGoEIB3tJi+y0cH+M3ijvtHuao+2HPiFb+EAE9m9hN+KrIUc0C+MTtyD0D+YhDK0tWDDhQwLweV2eCUCL/JZ9qRi3P3jmwa201DPl5oByevLyO8MpsR2a7D4sY/x+5xTDRCVKmT+yphKd5pCSr/Em54dUMfaypDNSJMtahcehDOFDHM9ncBGi5+FpPYYlqdjVLWqyLI9viDDu+jeX+sJpwgcGhKSncTIDDE+dO3UYBc3qtFfO34PFSaqnpAWs2/emulH7YhPPVlw+0skO2QB3Sz8w9xckEqZKDFtD6pUlOC4EtVN5Y5ql3wQK0bZxezpGba6MCon289evsc2dhx7uH+pnURrSrpLhoM7s5M9Grd+H2sbEYyobj6dIVwjSyAKBnOsOkdsimr2wnFpg6h9kTQDflbGIGPRLnDLjiC34K3FksW46aA3SUxljo4c+kMwLDJbT/gkn6K6EiXxjrgBs2iuKG5qx4ANwTBoEcx3t6pC+muhg0SV3DmW6rrMw8NLKVZxgcU4DCQLTSDJM6ll5Laugg8RZdHV/VqnAOk8W8rJfKNmSoIYJLW6lMLJAN/zw8OP59ONcWfYHpqn3lbLNPO5kcMawKhJCkKQ0jX1HyU0WAT/UZZilZXvLOIQwPpinWU0xXq/xc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(5023799004)(6133799003)(261009223027099003)(38070700021)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NU5RR1hPSFR0V2NGb0VKZzJJSk42N1ZYME10aE5Jd1Urak9saVJVQ1VWcGpC?=
 =?utf-8?B?aGp4cVpQODNRU0pPK29Gd2VBRFJiN3RrR0JINnhXcElMM3UzYnVQOTQ0cWw2?=
 =?utf-8?B?SFpCOTA5ejRxQW5raHVsTC96SklmSDl3SWpiMUIvWkhFNmoyUWJPSEJqY2hl?=
 =?utf-8?B?Z09wd3pVN1N3djFKYStwVnFUeUVGaFRzKzNYQTZTRmxYVDAwblJzV3EzREZH?=
 =?utf-8?B?Qi9NVHRmWFRRZEsyTFRMYVdjY0NMdTNPYjYxY3VRL2xDQ0w5aGJFdDRzMjdP?=
 =?utf-8?B?UmI4aHl4RlRwNlVQbDYzVmlpNXBPTzFiRTFBTTkxRXpLQldRTGJ1ZXdyZnRv?=
 =?utf-8?B?aU5OelZQL1RDM0o3TVhSOWZlaTdnd0lJTXFSWDB1ekNqM0ZjM2RBUGNJMll4?=
 =?utf-8?B?Z3pncFZXSHdkQUpmczdLT2tnVGcvNTYyNzNrSnlsalV3eVFFSzZIcHhpeTZS?=
 =?utf-8?B?RDJxSkFMQmpHOWMxZTBaZVhyamRzRFVYOGN5Z29IanA4YlRYbExjWjdRa2Y1?=
 =?utf-8?B?bmd4aVBpMzYwZGxFdWs0dEVTdGRSQ0N5MnNJcWo1cnVTRnhoVi9mT2Jld1Ru?=
 =?utf-8?B?NmVLTEs5UWREbmVNS2VOeForUmhqRVoyODFBMWZnS3pnalVwNlJvSTNCVUNY?=
 =?utf-8?B?RGxQWDFranh4Vmp4ajFzRGdRM0ttSmNVUWh6dXNUUUZ5QjFHS1VtYkNQcG9H?=
 =?utf-8?B?Z0xuYzZ4dHY2QjJCLzlFZTFXak1QM1YyNWFoanJucDIwSlV0U1E2L1FtMkpJ?=
 =?utf-8?B?ZldKL1pxSUppbTlXWC9STnAwZ3dWSVlLL283YUtWU2ZTcnQzY3QyR1NTdE8r?=
 =?utf-8?B?RDdkNlAyVHlQTDl5U1pDdUtsUnp3N2JpZHNPSjZSSG1hMFhaKzJCYWJpYzdF?=
 =?utf-8?B?UnRieS91RFpWQ3FSVVM0ZW43ekVzUFQwajdOazRzLzU0SlM2emxkRjk4V2RF?=
 =?utf-8?B?WURpQ3k2UmM3QXYzSlV2eXZaeHM3Z1psRDNXaEgrZWdnR2N1SEZUTHVOak4w?=
 =?utf-8?B?ZUhQQ1g2eGUycnZTMmJmMW4zTVR1c3d0MEdSOEZ6STRRK2xwSUlzUGVCNTE0?=
 =?utf-8?B?UklVVndsWEdqN2JtdUVZMlI2dytSY21XZmk2WGdqRktwWUVBTnMvMzNNdWZp?=
 =?utf-8?B?VnBWVm9sVUpOTmRPcGJ6d0EzUDBkMlU5eVc0RUxZMkdaYnhsekJPcDQ0WUlh?=
 =?utf-8?B?b2NiYUFjaHJ2ZitZaFM4TVVmeUhuQ0lNcjBpa2Fua1RIVWg4aGs1eWZ6NUoz?=
 =?utf-8?B?UisxZTZmWEE1d1NnRm1EUjRScU5sWXlXU1RRckVvWk8wVGFCSFVraGJLN1F1?=
 =?utf-8?B?QkdweHNtcXZLRXRoVjA4VnFhRmE5bFhLRzVrMXpyb2RjcEZRNGdvblBZMkky?=
 =?utf-8?B?N0ZOQW9iQlBQVkczSWlrLzJnUU5DOUtHQTVCWThKSzduNmZ3TFJjeG93TjRy?=
 =?utf-8?B?ZURaVzloZUN6anRmOW5pNnBwMjR2YjY0ZHBLTTZMK3NWdk5CcGxlK0oxdjJ0?=
 =?utf-8?B?UjB6U3lOeXdHQjFpY1BNQXc3dkhIakVsNkxoSWtCRG5iczBCVkZJeGRIU2g0?=
 =?utf-8?B?N0N6UjViM2szWlhQN1ZtWWtQY1J4emRxVDVxMDR2RVhwdkZEbTRrc3IvTmVM?=
 =?utf-8?B?R3lGZ2l4YytwTXpvVkZNd2dJdXhEN1ROTHN0VCtnOUZocUhYN1Y2RmVsTkJr?=
 =?utf-8?B?TWJWa0F3SWxCVkd3QUcwRDQ4VTFLWGVidUhJeWFEejdMWTB3K3h2VFdhNGNq?=
 =?utf-8?B?Nmo4bk5oUFNRR2RuQjVWM1gwUFBjR24ydW5NdEZNNzJ4a0dKbS8vRWw1a0Fq?=
 =?utf-8?B?ZEVXTHNSQ01aL0lMNFZPYlJpRzJkck40ZW5vSUk4TUo4WE91dHJrdzFnVVZS?=
 =?utf-8?B?QUxFa2I5NnhwZ0JUbUx1L3dEY2VyeXgzVzBnNmxFSmR6aWE0NlJNN1Mzc0dl?=
 =?utf-8?B?YWpGK0tNWUpSaU5NQ0ZHV3A0d1hhUkE2T1gvZmpheVg5QnlOQzFMYnlzV2Yw?=
 =?utf-8?B?bVZEYTQ1dzdHV3hoSFFZWklYUlBTeWlwMU4zTEZ0TjRlQ2hWWklna01WZkZ1?=
 =?utf-8?B?TzIzU1VyaHNSb3hZeVY5ZkdoWnpWMXgrdVNuRW1LWm15Y0IyRFlrc1A0bncv?=
 =?utf-8?B?ODl6OXdha1N5ajFkSDBmTVhudURzUGxNODYwMW5qT3pydmlIVDVzWFFicVJi?=
 =?utf-8?B?UjM3ZmIwWi9PY0ZLaTZEb1VtcE8wYzA1WXp3Wk1zSVZ6Uk1ybW5nUUdrQzBh?=
 =?utf-8?B?bjNHa3lKdVVHUVBobmpJdksyVDhwQnArYTZuVC9DZzI1b1FNc2ZMZ1VBKzJh?=
 =?utf-8?B?eStKV3U3VkJNbmE2cVQyakJwcllKSlJQbnhXM3lJeGdjNG56dlJHMm1MUE9n?=
 =?utf-8?Q?gT5Ho922EeTlmQvk=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 40b39b63-7700-43b0-3386-08df5511d89e
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:58:44.6646
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e753840-bf6b-40a1-9645-185818deeb52
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OVwSd26Ur2EqyxkbLVL9xPSgBw0b+aOAp522Oo5yjf/S29YKhp0+ccA5YlQxB6cIllDOyVd1txzrkMT9Dp3R8V8U0oS9oAUbtMRX1vDIy9I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB4481

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQXRoaXJhIFBhbGxpcHJh
dGggPHBhbGxpcHJhdGhAY2hyb21pdW0ub3JnPg0KPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDcs
IDIwMjYgMTI6MjQgUE0NCj4gVG86IEJlbkNodWFuZ1vojormmbrph49dIDxCZW4uQ2h1YW5nQGdl
bmVzeXNsb2dpYy5jb20udHc+DQo+IENjOiBBZHJpYW4gSHVudGVyIDxhZHJpYW4uaHVudGVyQGlu
dGVsLmNvbT47IFNlYW5IWUNoZW5b6Zmz5a6j5LuwXSA8U2VhbkhZLkNoZW5AZ2VuZXN5c2xvZ2lj
LmNvbS50dz47DQo+IGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc7IFN2ZW4gdmFuIEFzaGJyb29r
IDxzdmVudmFAY2hyb21pdW0ub3JnPjsgVG9tYXN6IEZpZ2EgPHRmaWdhQGNocm9taXVtLm9yZz47
DQo+IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc7
IFNldGggQ291bHRlciA8c2V0aC5jb3VsdGVyNUBnbWFpbC5jb20+OyBVbGYgSGFuc3Nvbg0KPiA8
dWxmaEBrZXJuZWwub3JnPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBtbWM6IHNkaGNpLXBj
aS1nbGk6IEdMOTc2M0U6IEZpeCBMUE0gb3JkZXJpbmcgYW5kIHJlc3RvcmUgaHcgc2V0dGluZ3Mg
b24gcmVzdW1lDQo+DQo+IEhpIEJlbiwNCj4NCj4gVGhhbmtzIGEgbG90IGZvciB0aGUgcmV2aWV3
IGFuZCBmb3IgcG9pbnRpbmcgb3V0IFBDSUVfR0xJXzk3NjNFX01CICgweDg4OCkhDQo+DQo+IE9u
IE1vbiwgRGVjIDcsIDIwMjYgYXQgODo1NCBBTSBCZW5DaHVhbmdb6I6K5pm66YePXQ0KPiA8QmVu
LkNodWFuZ0BnZW5lc3lzbG9naWMuY29tLnR3PiB3cm90ZToNCj4gPiBPbmUgbW9yZSB0aGluZzog
SSB0aGluayBtYWlsYm94IHJlZ2lzdGVyIDB4ODg4DQo+ID4gKFBDSUVfR0xJXzk3NjNFX01CKSBt
YXkgYWxzbyBuZWVkIHRvIGJlIHJlc3RvcmVkIHdoZW4gcmVzdW1pbmcgZnJvbQ0KPiA+IEQzY29s
ZC4NCj4gPg0KPiA+IE90aGVyIHRoYW4gdGhhdCwgSSBoYXZlIG5vdGhpbmcgZWxzZSB0byBhZGQu
DQo+DQoNCkhpIEF0aGlyYSwNCg0KPiBTaW5jZSB0aGUgZHJpdmVyIGN1cnJlbnRseSBvbmx5IHJl
YWRzIFBDSUVfR0xJXzk3NjNFX01CIGR1cmluZw0KPiBnbGlfcHJvYmVfc2xvdF9nbDk3NjNlKCkg
KHRvIGNoZWNrIENNRFFfT0ZGIC8gRVJQX09OKSBhbmQgZG9lcyBub3QgY2FjaGUNCj4gYW55IHBl
ci1zbG90IHNhdmVkIHJlZ2lzdGVyIHN0YXRlIHlldCwgd291bGQgaXQgYmUgb2theSB0byBoYW5k
bGUgc2F2aW5nDQo+IGFuZCByZXN0b3JpbmcgMHg4ODggaW4gYSBzZXBhcmF0ZSBmb2xsb3ctdXAg
cGF0Y2ggb24gdG9wIG9mIHRoaXMgb25lPw0KDQpJJ20gZmluZSB3aXRoIGhhbmRsaW5nIHJlZ2lz
dGVyIDB4ODg4IGluIGEgc2VwYXJhdGUgZm9sbG93LXVwIHBhdGNoLg0KDQo+DQo+IFRvIG1ha2Ug
c3VyZSBJIGltcGxlbWVudCB0aGUgZm9sbG93LXVwIHNhZmVseSwgY291bGQgeW91IGNvbmZpcm06
DQo+IDEuIFNob3VsZCB0aGUgZHJpdmVyIGNhY2hlIHRoZSB2YWx1ZSBvZiAweDg4OCByZWFkIGR1
cmluZyBwcm9iZSBhbmQgd3JpdGUNCj4gICAgaXQgYmFjayBpbnNpZGUgdGhlIEdMSV85NzYzRV9W
SFNfUkVWX1cgd2luZG93IG9uIHJlc3VtZT8NCg0KWWVzLiBUaGUgdmFsdWUgb2YgMHg4ODggc2hv
dWxkIGJlIHNhdmVkIGR1cmluZyBwcm9iZSBhbmQgcmVzdG9yZWQNCnRocm91Z2ggR0xJXzk3NjNF
X1ZIU19SRVZfVyB3aGVuIHJlc3VtaW5nIGZyb20gRDNjb2xkLg0KDQo+IDIuIElzIHdyaXRpbmcg
dGhlIHNhdmVkIDB4ODg4IHZhbHVlIGJhY2sgb24gYSBEM2hvdCByZXN1bWUgKHdoZXJlIHBvd2Vy
DQo+ICAgIHdhcyBub3QgbG9zdCkgc2FmZSwgb3IgZG9lcyAweDg4OCBjb250YWluIGFueSB3cml0
ZS0xLXRvLWNsZWFyIC8NCj4gICAgYWN0aW9uLXRyaWdnZXIgYml0cz8NCg0KSXQgZG9lcyBub3Qg
Y29udGFpbiBXMUMgb3IgYWN0aW9uLXRyaWdnZXIgYml0cy4gSXQgaXMgb25seSB1c2VkDQp0byBw
cm92aWRlIGluZm9ybWF0aW9uIHRvIHRoZSBkcml2ZXIuIFdyaXRpbmcgYmFjayB0aGUgc2F2ZWQg
dmFsdWUNCm9uIEQzaG90IHJlc3VtZSBpcyBhbHNvIHNhZmUsIGFsdGhvdWdoIGl0IGlzIG5vdCBu
ZWNlc3NhcnkuDQoNCj4NCj4gQWxzbywgaWYgeW91J3JlIGhhcHB5IHdpdGggdjIgYXMtaXMsIHdv
dWxkIHlvdSBiZSBva2F5IHdpdGggYWRkaW5nIHlvdXINCj4gUmV2aWV3ZWQtYnkgb3IgQWNrZWQt
YnkgdGFnPw0KPg0KPiBCZXN0IHJlZ2FyZHMsDQo+IEF0aGlyYQ0KDQpJIGhhdmVuJ3Qgbm90aWNl
ZCBhbnkgb2J2aW91cyBpc3N1ZXMgd2l0aCB0aGUgdjIgY2hhbmdlcy4NCkNvdWxkIHlvdSBhbHNv
IGNvbmZpcm0gd2hldGhlciB0aGUgUENJZSBjb25maWd1cmF0aW9uDQpzcGFjZSBoYXMgYmVlbiB2
ZXJpZmllZCB0byBiZSBwcm9wZXJseSByZXN0b3JlZCBhZnRlcg0KRDNjb2xkIHJlc3VtZT8NCg0K
QmVzdCByZWdhcmRzLA0KQmVuIENodWFuZw0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18NCg0KR2VuZXN5cyBMb2dpYyBFbWFpbCBDb25maWRlbnRpYWxpdHkgTm90aWNlOg0KVGhpcyBt
YWlsIGFuZCBhbnkgYXR0YWNobWVudHMgbWF5IGNvbnRhaW4gaW5mb3JtYXRpb24gdGhhdCBpcyBj
b25maWRlbnRpYWwsIHByb3ByaWV0YXJ5LCBwcml2aWxlZ2VkIG9yIG90aGVyd2lzZSBwcm90ZWN0
ZWQgYnkgbGF3LiBUaGUgbWFpbCBpcyBpbnRlbmRlZCBzb2xlbHkgZm9yIHRoZSBuYW1lZCBhZGRy
ZXNzZWUgKG9yIGEgcGVyc29uIHJlc3BvbnNpYmxlIGZvciBkZWxpdmVyaW5nIGl0IHRvIHRoZSBh
ZGRyZXNzZWUpLiBJZiB5b3UgYXJlIG5vdCB0aGUgaW50ZW5kZWQgcmVjaXBpZW50IG9mIHRoaXMg
bWFpbCwgeW91IGFyZSBub3QgYXV0aG9yaXplZCB0byByZWFkLCBwcmludCwgY29weSBvciBkaXNz
ZW1pbmF0ZSB0aGlzIG1haWwuDQoNCklmIHlvdSBoYXZlIHJlY2VpdmVkIHRoaXMgZW1haWwgaW4g
ZXJyb3IsIHBsZWFzZSBub3RpZnkgdXMgaW1tZWRpYXRlbHkgYnkgcmVwbHkgZW1haWwgYW5kIGlt
bWVkaWF0ZWx5IGRlbGV0ZSB0aGlzIG1lc3NhZ2UgYW5kIGFueSBhdHRhY2htZW50cyBmcm9tIHlv
dXIgc3lzdGVtLiBQbGVhc2UgYmUgbm90ZWQgdGhhdCBhbnkgdW5hdXRob3JpemVkIHVzZSwgZGlz
c2VtaW5hdGlvbiwgZGlzdHJpYnV0aW9uIG9yIGNvcHlpbmcgb2YgdGhpcyBlbWFpbCBpcyBzdHJp
Y3RseSBwcm9oaWJpdGVkLg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCg0KR2Vu
ZXN5cyBMb2dpYyB3aWxsIHBhcnRpY2lwYXRlIGluIENFUyAyMDI3IChKYW51YXJ5IDYtOSwgMjAy
NykuIFZpc2l0IG91ciBib290aCBhdCAzNjEyMyBpbiB0aGUgU291dGggSGFsbCAyLCBMYXMgVmVn
YXMuDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXw0K
