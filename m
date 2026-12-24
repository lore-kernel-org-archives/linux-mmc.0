Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798094168;
	b=1Bt4x0TeU048Mfgjy/k4PpqLWvFBBXAwSjitjkfHNy8z8ZE55lq6g6ZmVGC16d55I9L2
	 ZCEdjQgukdQPITn0kHbogOIUM8Z7vfCSGaMYmlmUiGfWuKAj1bn55Dre3o+ApC5cU0+ve
	 z5pV0IIx0MZZTeJSSZ9b+o18VNWsr+JVfx5LTWDfnsgKueOetJcJ1hK/UClWkDqZfFNyG
	 g4E9Dy1Yu4Z+9daQFCdW3Bh/vsP2Yoev+opOiE4PnVc6RjMFuPRtrbiGtd4/0AcJRdOd6
	 NMtT7p0KOfotFm8O33qRLHlqSw9ZacuFbg+m33q7mUpTF62ib4nH3Q5rqMtGgT0mdFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094168;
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
	bh=4XRAfrlCXvMTxlUcf6wj45hwy+q6Iy3nofOocQgC2Zk=;
	b=LNc/9WJbjeWWlqz2KJlUsgNtYxYkb6uhMXouW5EWEvG25jeR5M5P7BnU0H6doW+Kbt0h
	 DMOPJfFxTro1PwtiPVR4aZIWvHjXA8/GbkXcdZREgaGqWFEE3Sa3C+Kke+C+hYOAw1ENd
	 Z8cSHyIHIEW0df49HQaOn/OWK5USPaqonGa7xoHQL6I5ZG7FPH1Jq0i1NKvsKZA7mG6fk
	 4S/QdtasxETc8VWnQjaHjjmJXyVZ8Wxk9AHea/7K1ZbkoYkPE9iG4qCbfZKTAWm+6I/6Z
	 54jUHKAYhD1YbT/5AWOEVW2XfeGWEqmBzP7gIJNFC09wq60335CHQLWhpqqk6RW9BAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=genesyslogic.com.tw;
	spf=pass smtp.mailfrom=genesyslogic.com.tw;
	dkim=pass header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=G72xs3gq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.122
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023122.outbound.protection.outlook.com [40.107.44.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13690606A31A;
	Thu, 24 Dec 2026 06:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13690606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=G72xs3gq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U8LOjurBHZd8YCKeS6qMhjKeEvb5mCKlLGE1zUpUPgfH+PIzjXmXgtJJ8OIs0CMGGXe3QyE0LM6AN3GZE6rSgSPnIv597K7G6AlT+WgiHQvLVa/guIS7WgR2Eabk1uOaaLrDPdz1dp8xBl+k/SW6wd8ElrMzkY3wpWU9boqoYvf6KiLCxx9yY9TiY8TDYuYJIpI6Bd2F9CJdFG34OIa7plhCHQBkstGo+tjPsrP9ilHPTgAt9T+/0FYI9gPu0v6vRiEZ/mPDw1fk7zWbc3YC0ThH+Hj+jRZT5yJTNxmRkvMp9o0fGdebiqyeuRjrWhn8TnHQIYZeeOCJGEFvv8wvsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4XRAfrlCXvMTxlUcf6wj45hwy+q6Iy3nofOocQgC2Zk=;
 b=V/4Egn5xSus3ndGCc+g3yNIqEiIwU8dbUmYbAZcrvt7w+eKsUWg/JjIWKSQ+kwP2rUuDU/YhubAdHrnyHYDO2d39LobvmwkGyB7PWp5qlh69qga+kLUT4MnjEKPrS5UEIJb1jVgKRp6HQZbHkSYVLge2OktuUhygXxfjX3ZO/aFZasyFP2XbcCwxkZch0h5/URxR019abSPmLDStl/EsRajRgHkk2nxobe0Yl7NV4x2FaFSpZmBAkx7FOnx3YGpgOo8nYvDUZT4g37lUumjJWS3Pl92fg8riN+Jk3RsipfB0vRAZp9AuO9A3PvIArjvk2JDOwR+2vzAeyLnrFbYZCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=genesyslogic.com.tw; dmarc=pass action=none
 header.from=genesyslogic.com.tw; dkim=pass header.d=genesyslogic.com.tw;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=genesyslogic.com.tw;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4XRAfrlCXvMTxlUcf6wj45hwy+q6Iy3nofOocQgC2Zk=;
 b=G72xs3gq94yzpCHgAYpJs3gf/7RjApzx/wzQmuSwpyzYTZPzcMZQZROolH3qWY5bo6W7mU8jKfsOFr766hgSkwvOYjc0449G+Z9EyrLbcUov6t8xDvGVQz10+cNNuILvj5IMujbDcxjgNS3NIWlbryc4+g8q4Pw2weMAgky1wWJEKaqWaDa3AtOw9VLg/vex7aezxdBn11XkmrnHBUaDPAIsmHsvgSWv1TaKbkmCGQu8mTmONTIKz2AQutnBgF09sL7vbXiNr4ZTQBkM1yo64MHjwFhWIdZgaqGLtDLKjKqVECyxhuVAuHA1H/GYzD1SeWWC8K1CnrN+x+JAsimefQ==
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 (2603:1096:400:1c0::6) by PUZPR01MB4691.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Thu, 24 Dec 2026 06:36:02 +0000
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272]) by TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 06:36:02 +0000
From: =?utf-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?=
	<Ben.Chuang@genesyslogic.com.tw>
To: Athira Palliprath <palliprath@chromium.org>
CC: Adrian Hunter <adrian.hunter@intel.com>,
	=?utf-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook
	<svenva@chromium.org>, Tomasz Figa <tfiga@chromium.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter
	<seth.coulter5@gmail.com>, "ulfh@kernel.org" <ulfh@kernel.org>
Subject: RE: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Topic: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Index:
 AQHdgWZbxeZO61pux0KQpGc1vaRj0LdJQxHAgAMrrQCABHdSkIAAHLCAgAHW9PCAAUpAAIAXbl7AgABHs/A=
Date: Thu, 24 Dec 2026 06:36:02 +0000
Message-ID:
 <TYZPR01MB4260DFCDDD97AF15F820D0D2D726A@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
 <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCMzPm3WeEj5XVtK3q2fFdB3EU3=RC50423szfjWexieBw@mail.gmail.com>
 <TYZPR01MB4260ECA60B323AB785030D8BD726A@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To:
 <TYZPR01MB4260ECA60B323AB785030D8BD726A@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=genesyslogic.com.tw;
x-ms-traffictypediagnostic: TYZPR01MB4260:EE_|PUZPR01MB4691:EE_
x-ms-publictraffictype: Email
client-request-id: 5b9dd9d5-5487-4c71-ac92-809429cc89f8
request-id: 436d3950-bb33-4f87-8702-08df61882dcd
x-ms-office365-filtering-correlation-id: 436d3950-bb33-4f87-8702-08df61882dcd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|376014|366016|22082099003|18002099003|38070700021|261028144727099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|6133799003|4143699003|56012099006|5023799004;
x-microsoft-antispam-message-info:
 5dUABGBvpA+7iGYlcknxpTzlQtblmO/nX92wCT9ZMLVXJn2BjV4LS+C0EzKwj7wZzXnEi0hA5u/kVKES+2j2EioCszqZF1yRBgD73CNYqoPjYaKbtZ4SzOcITa6FtW9+GFT/r0IepAHezA1edmK0q/S5jQvnRyYeB9gSXyaKWSOvzGU3y+efEgpRlToEPDpO54czwxDQjNTqJrujc35J4LNPnSvMtff5buumFr4FwZBJ8+axGIXas/Ph3xTbwzEknpHpeiHJCU2mzt1pI/4oyvyhFvEy5ZjkpTnOMoL2Jj/gWmsCJJw1go43BNGhJw8jFNxAcYgXqhW2ZtMaK8NbXuMEb3pKsdAYRBLmSrRtDAVsdnDRA9lzGqccS8d/ux1cEkdgAUfJAl6jEoivBcybhQbi0xF07/YHQFMUk+8LX22vuQOh+ov7fpmQZMbtJZv50O7lNb7R5XUcAdEYCN3iGun3GwXpjYG4zo1twWvuj4z6aKVVqnXFLaqmTN0ArXvoWLlQJtRi7QSZ0GwN6UbRRadknhyolLcUvujPcbxXClRJYcQtcWPCV9BP9RR4XO1gV8H2440COGxh1XsQS/9OpKfQzNsyxIbUaR6c3j/eXA8OisQ8Vv3aGXtn/LXFCuGT+frz9uCw7yq/fdFo/luZos/iCZBXLAEGpoHwSCXUpIo605uESNtF8W0g4b0byikyOwRZSrtwMgNIRWvlWHNx+miG3bN6CcuCXw5XgAmFEEI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(38070700021)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(6133799003)(4143699003)(56012099006)(5023799004);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?V1FnbWdwVncwVnU3Y1UyQ2s0VTdiV3kvK1BvN2ErT01CVVJseGdybEpFYWJK?=
 =?utf-8?B?Y21vakdHRzVDeHp0b3JWUGozaVlRM0JTMlYvanFZUjRwRXlYbTFPZWVrMVpk?=
 =?utf-8?B?MWk2Y2wvQVJ2YS9kUEhFUmhxd0RmMmZCVzNsK0lVUGRsNlZWNEN6enhoc3pF?=
 =?utf-8?B?U2RYcWtzWkRUZDI5U3NHNjdUcUhhdzRQUENoNzdyZllyTzdvR0JSMjNYTlVj?=
 =?utf-8?B?OHVYeEVPbGs1M1d0OEY4eDMxbThoeUtrTlpadHRQeXN3eUJKTU5uSytyMjJC?=
 =?utf-8?B?bUVkSHZQYUVSUUxDWmh2TjRqZDNNVmliZFVadlNLWlJzeVowdnlVSXkxRkYr?=
 =?utf-8?B?YjdXL3o2a21CbHAxdVFCcjhFUTN5cFBuYkROVzhwVVIwanR5eEtuN05FMWFy?=
 =?utf-8?B?K2dwdG9ZaXd0cU9naklvVWN4TFJsQXVQNnVaL1N4L0JQempic09OWE1uazVR?=
 =?utf-8?B?SjIyaDQwRzNVR1EzWUpYZEFFc25FNlRCUVV6dFNJZVJmNXB6UWcrKzVESXN6?=
 =?utf-8?B?Z1Z4U3R6OUxRenRaRi9TRWp3aUxOVXdzWU00Y29SbWpoNy9sSFJXQlFPbWcz?=
 =?utf-8?B?RmdIR21OaisxQURkOUpCb1NuRjFKZlE0NDh3TEY3Tm1NSVdwQnpod0tXbzh1?=
 =?utf-8?B?SVBKT056UGdYb2l6WHRId3VoMjdJNGUvSm1kOXA4REJ0My9Oa041LzY5OXM0?=
 =?utf-8?B?ZXNMcEVCWkgvUWRjOUNzVnhieUt1L3h1L25Sdk5BWEhTSnJ2TzFYSXhoWTJS?=
 =?utf-8?B?Qk9nVHZFbVhUcjRlNGhlQjJSUDBscVRVYmo3UDFhTnJFdWNSQy9EQWd2NFBH?=
 =?utf-8?B?TXZSS0pYK2RSQ1A3aFJmbFFoamR5d1RmZUptZjRZL29GbWRJOGlxUUJUaEZo?=
 =?utf-8?B?VkI1Z3R6Q1JmR1pvclZRVDBYTzNsYWE1NW5ldWM4N2pvS21kREtUZWZ0NEhr?=
 =?utf-8?B?RXEvQ2w5T0lhQnNNTlBnTS9teDVtenl2dlZUNXdnSk9scElHWTFGZGNJMVAy?=
 =?utf-8?B?THFud2k1VDFsb1VOcmFQMW43c1dMVm9RYU1pRXRaR3MrTkVPZ1Zhdncyd0VF?=
 =?utf-8?B?SEdYL0RrajZkdmNiUytHQ0RuK3huQWJlZlhqQkh2MGlnNFNuNnI0YzRramRM?=
 =?utf-8?B?Unp5Slh0YVRYaEpxNm5vUzZteVVWTFJDbCttSXE5V1NTSEJVYlZSWVBtK2N4?=
 =?utf-8?B?QTVrd0k2bDdaaWh5VGRyQ1lpU3hWaHNkVkdTZ0I4V1h4K2o0eFhXek9MQm9u?=
 =?utf-8?B?VXNpckI0clY2NlVTTkRHUUU4N0dpOGJOczlsQzRFQWRFaUVOdGQ4c0FvYkMz?=
 =?utf-8?B?N2JGNmFmTkVSajY5bUt6RzNQclVXSEtnVXg5S3F3NUhhTUNXcFlONzNSY294?=
 =?utf-8?B?dlJ6UC9JZlRRby9FelhNSGJYVkJ4KzJRZzg0SEVzQnh5V0FSNWRhaG84dUxm?=
 =?utf-8?B?STNqWStVN0FaRDM1T01ncTl1c3FRR0N1QitBVGNxY1NCSE0vT09SRmFxaytE?=
 =?utf-8?B?dEtZV3RaTjl2L2daSzBHa2ZrNGhseXhkYjZrd2luZFVuT2FMYWp0aEpJZlFl?=
 =?utf-8?B?V1lQd1Z1TTk4NFJpRWJ3QkE0bG1ObXlPYWRqZExOT2xqc3NXeFRhWVlaSjg0?=
 =?utf-8?B?bDJkR2ZPeTVOQW5Ta2h2V1lOMGlYSWtCRy9iQ1llSGdGL0grVDIrd2NVNGV4?=
 =?utf-8?B?TXQwaDR5dFVEWUIrQ0xjMlZBU08vOXgvclhXcENBZFRKZERTYUtYU3N5citF?=
 =?utf-8?B?Mjd2NEhjOXBLdTJ1dVl3aVVvNzZWb0QxVmhJQWpyQmVSOVFKUysvdG5yVXY2?=
 =?utf-8?B?cjZKQlhPME5EZTUyQXhDblhxWTZCVmo2UjBQRTdRUXdGZURVbnhRd3Z5NTI4?=
 =?utf-8?B?K0FQZkVyT1FGNGZuNGdOZk1ubTg3ODRaZlBMM255ZDl6YzYwMWVUN0Fmb2dF?=
 =?utf-8?B?b0RwU3hxYTRNNEhYZVZFRTJNRzNBcGJleDRua0ZWMVpOc2taVllIRDdsMk1K?=
 =?utf-8?B?anVPb3FTUFoxR2gxTUdyTmZUUlNWeDVzeTRHMjlmZnFhdVZQUGdFc3dpV1dE?=
 =?utf-8?B?OUsyWEQxc0M3RnZFN0ZGbjdMV1BveS9YcWNJaWtLV1lDWTJSRzZmNjF6aXR4?=
 =?utf-8?B?NXNxMGJLZGxINzVNblBsVlY4MWFKWER6OUhWVWNXUStMTEovSWkxQ0twNjM0?=
 =?utf-8?B?aWJXbk9veHpVWi9hbnVIZy9OTDNzdkRWRkY2MjY2cEsyd28vSGdKTWt3WWFq?=
 =?utf-8?B?ZU1kQmxiY2lTTHpHb0N0MWU2Y1hGVUpqaXg2d0tKV0lwblJacEVPTFY5UXdp?=
 =?utf-8?B?VU8rbldCbnFGL1k4ekxxVDgwL1FwRkdEeXViVUc2bGExeTZhUEhtL3ByYU4x?=
 =?utf-8?Q?CsiKSK+ojG69iHoY=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 436d3950-bb33-4f87-8702-08df61882dcd
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:36:02.1584
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e753840-bf6b-40a1-9645-185818deeb52
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Bnjpwrr4MgIiIt1EsKrJBufCxBTkH96GwO/oLjLQ+/ZGsgNsPLEdN+v6LhkpkZqz6TavYQN3zMzNP/TbuHHBqEBA51lLej2VOUndgOGPhTI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR01MB4691

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQmVuQ2h1YW5nW+iOiuaZ
uumHj10gPEJlbi5DaHVhbmdAZ2VuZXN5c2xvZ2ljLmNvbS50dz4NCj4gU2VudDogVGh1cnNkYXks
IERlY2VtYmVyIDI0LCAyMDI2IDEwOjAzIEFNDQo+IFRvOiBBdGhpcmEgUGFsbGlwcmF0aCA8cGFs
bGlwcmF0aEBjaHJvbWl1bS5vcmc+DQo+IENjOiBBZHJpYW4gSHVudGVyIDxhZHJpYW4uaHVudGVy
QGludGVsLmNvbT47IFNlYW5IWUNoZW5b6Zmz5a6j5LuwXSA8U2VhbkhZLkNoZW5AZ2VuZXN5c2xv
Z2ljLmNvbS50dz47DQo+IGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc7IFN2ZW4gdmFuIEFzaGJy
b29rIDxzdmVudmFAY2hyb21pdW0ub3JnPjsgVG9tYXN6IEZpZ2EgPHRmaWdhQGNocm9taXVtLm9y
Zz47DQo+IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmc7IFNldGggQ291bHRlciA8c2V0aC5jb3VsdGVyNUBnbWFpbC5jb20+OyB1bGZoQGtlcm5lbC5v
cmcNCj4gU3ViamVjdDogUkU6IFtQQVRDSCB2Ml0gbW1jOiBzZGhjaS1wY2ktZ2xpOiBHTDk3NjNF
OiBGaXggTFBNIG9yZGVyaW5nIGFuZCByZXN0b3JlIGh3IHNldHRpbmdzIG9uIHJlc3VtZQ0KPg0K
Pg0KPiA+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+ID4gRnJvbTogQXRoaXJhIFBhbGxp
cHJhdGggPHBhbGxpcHJhdGhAY2hyb21pdW0ub3JnPg0KPiA+IFNlbnQ6IFdlZG5lc2RheSwgRGVj
ZW1iZXIgOSwgMjAyNiAxMjoxMiBQTQ0KPiA+IFRvOiBCZW5DaHVhbmdb6I6K5pm66YePXSA8QmVu
LkNodWFuZ0BnZW5lc3lzbG9naWMuY29tLnR3Pg0KPiA+IENjOiBBZHJpYW4gSHVudGVyIDxhZHJp
YW4uaHVudGVyQGludGVsLmNvbT47IFNlYW5IWUNoZW5b6Zmz5a6j5LuwXSA8U2VhbkhZLkNoZW5A
Z2VuZXN5c2xvZ2ljLmNvbS50dz47DQo+ID4gbGludXgtbW1jQHZnZXIua2VybmVsLm9yZzsgU3Zl
biB2YW4gQXNoYnJvb2sgPHN2ZW52YUBjaHJvbWl1bS5vcmc+OyBUb21hc3ogRmlnYSA8dGZpZ2FA
Y2hyb21pdW0ub3JnPjsNCj4gPiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBzdGFibGVA
dmdlci5rZXJuZWwub3JnOyBTZXRoIENvdWx0ZXIgPHNldGguY291bHRlcjVAZ21haWwuY29tPjsg
dWxmaEBrZXJuZWwub3JnDQo+ID4gU3ViamVjdDogUmU6IFtQQVRDSCB2Ml0gbW1jOiBzZGhjaS1w
Y2ktZ2xpOiBHTDk3NjNFOiBGaXggTFBNIG9yZGVyaW5nIGFuZCByZXN0b3JlIGh3IHNldHRpbmdz
IG9uIHJlc3VtZQ0KPiA+DQo+ID4gSGkgQmVuLA0KPiA+DQo+ID4gVGhhbmtzIGZvciBjb25maXJt
aW5nIHRoZSAweDg4OCBiZWhhdmlvciBhbmQgZm9yIGJlaW5nIG9rYXkgd2l0aCBoYW5kbGluZw0K
PiA+IGl0IGluIGEgc2VwYXJhdGUgZm9sbG93LXVwIHBhdGNoIQ0KPiA+DQo+ID4gT24gVHVlLCBE
ZWMgOCwgMjAyNiBhdCAzOjI4IFBNIEJlbkNodWFuZ1vojormmbrph49dDQo+ID4gPEJlbi5DaHVh
bmdAZ2VuZXN5c2xvZ2ljLmNvbS50dz4gd3JvdGU6DQo+ID4gPiBJIGhhdmVuJ3Qgbm90aWNlZCBh
bnkgb2J2aW91cyBpc3N1ZXMgd2l0aCB0aGUgdjIgY2hhbmdlcy4NCj4gPiA+IENvdWxkIHlvdSBh
bHNvIGNvbmZpcm0gd2hldGhlciB0aGUgUENJZSBjb25maWd1cmF0aW9uDQo+ID4gPiBzcGFjZSBo
YXMgYmVlbiB2ZXJpZmllZCB0byBiZSBwcm9wZXJseSByZXN0b3JlZCBhZnRlcg0KPiA+ID4gRDNj
b2xkIHJlc3VtZT8NCj4gPg0KPiA+IE9uIGJvdGggc3lzdGVtIHJlc3VtZSAocGNpX3BtX3Jlc3Vt
ZV9ub2lycSgpKSBhbmQgcnVudGltZSByZXN1bWUNCj4gPiAocGNpX3BtX3J1bnRpbWVfcmVzdW1l
KCkpLCB0aGUgUENJIGNvcmUgcnVucyBwY2lfcG1fZGVmYXVsdF9yZXN1bWVfZWFybHkoKQ0KPiA+
IC0+IHBjaV9yZXN0b3JlX3N0YXRlKCkgdG8gcmVzdG9yZSBzdGFuZGFyZCBQQ0kvUENJZSBjb25m
aWcgc3BhY2UgKEJBUnMsDQo+ID4gUENJX0NPTU1BTkQsIFBDSWUgY2FwYWJpbGl0eSwgTVNJLCBl
dGMuKSBiZWZvcmUgZ2w5NzYzZV9yZXN1bWUoKSBvcg0KPiA+IGdsOTc2M2VfcnVudGltZV9yZXN1
bWUoKSBpcyBpbnZva2VkLiBPdXIgcGF0Y2ggdGhlbiByZXN0b3JlcyB0aGUgR0w5NzYzRQ0KPiA+
IHZlbmRvciBjb25maWcgcmVnaXN0ZXJzIChBWElfUkVRLCBIUzQwMF9TTE9XLCBMMURMWSwgSFM0
MDBfUlhETFkpIGFuZCB0aGUNCj4gPiBBRVIgcmVwbGF5LXRpbWVyLXRpbWVvdXQgbWFzayB2aWEg
Z2w5NzYzZV9od19zZXR0aW5nKCkgcmlnaHQgYWZ0ZXINCj4gPiBkaXNhYmxpbmcgTFBNIG5lZ290
aWF0aW9uLg0KPiA+DQo+ID4gT24gaGFyZHdhcmUgKGJyeWEvdGFuaWtzIENocm9tZWJvb2sgd2l0
aCBkM2NvbGRfYWxsb3dlZD0xKSwgSSB2ZXJpZmllZA0KPiA+IGFjcm9zcyAxMHggczJpZGxlICsg
MzIgTUIgZGlyZWN0IEkvTyBjeWNsZXMgdGhhdCBQQ0llIGNvbmZpZyBzcGFjZSwNCj4gPiAweDhh
MCwgMHg4ZTAsIGFuZCB0aGUgQUVSIHJlcGxheS10aW1lci10aW1lb3V0IG1hc2sgcmVtYWluIGlu
dGFjdCB3aXRoDQo+ID4gemVybyBJL08gZXJyb3JzLiBUbyBiZSBjb21wbGV0ZWx5IHRyYW5zcGFy
ZW50LCBvdXIgYnJ5YS90YW5pa3MgdGVzdCB1bml0DQo+ID4gdHlwaWNhbGx5IHN0YXlzIGluIEQz
aG90IGR1cmluZyBzMmlkbGUgcmF0aGVyIHRoYW4gY3V0dGluZyBWY2MgaW4gdGhlIGxhYiwNCj4g
PiBzbyB3aGlsZSBzdGFuZGFyZCBzMmlkbGUgYW5kIHJ1bnRpbWUgRDNob3Qgd2VyZSB0ZXN0ZWQg
ZGlyZWN0bHkgb24NCj4gPiBoYXJkd2FyZSwgdGhlIGZ1bGwgVmNjLW9mZiBEM2NvbGQgcmVzdG9y
ZSBwYXRoIGlzIHZlcmlmaWVkIGJ5IGluc3BlY3RpbmcNCj4gPiB0aGUgUENJIGNvcmUgKyBkcml2
ZXIgcmVzdW1lIHNlcXVlbmNlIGFib3ZlLg0KPiA+DQo+ID4gQmVzdCByZWdhcmRzLA0KPiA+IEF0
aGlyYQ0KPg0KPiBIaSBBdGhpcmEsDQo+DQo+IFRoYW5rcyBmb3IgdGhlIGRldGFpbGVkIGV4cGxh
bmF0aW9uIGFuZCBmb3IgY2xhcmlmeWluZw0KPiB0aGUgRDNjb2xkIHRlc3Rpbmcgc2NvcGUuDQo+
DQo+IEkgaGF2ZSBubyBmdXJ0aGVyIGNvbW1lbnRzIG9uIHRoZSB2MiBjaGFuZ2VzLg0KPg0KPiBC
ZXN0IHJlZ2FyZHMsDQo+IEJlbiBDaHVhbmcNCg0KSGkgQXRoaXJhLA0KDQpIZXJlIGlzIG15IFJl
dmlld2VkLWJ5IHRhZzoNCg0KUmV2aWV3ZWQtYnk6IEJlbiBDaHVhbmcgPGJlbi5jaHVhbmdAZ2Vu
ZXN5c2xvZ2ljLmNvbS50dz4NCg0KQmVzdCByZWdhcmRzLA0KQmVuIENodWFuZw0KX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18NCg0KR2VuZXN5cyBMb2dpYyBFbWFpbCBDb25maWRlbnRp
YWxpdHkgTm90aWNlOg0KVGhpcyBtYWlsIGFuZCBhbnkgYXR0YWNobWVudHMgbWF5IGNvbnRhaW4g
aW5mb3JtYXRpb24gdGhhdCBpcyBjb25maWRlbnRpYWwsIHByb3ByaWV0YXJ5LCBwcml2aWxlZ2Vk
IG9yIG90aGVyd2lzZSBwcm90ZWN0ZWQgYnkgbGF3LiBUaGUgbWFpbCBpcyBpbnRlbmRlZCBzb2xl
bHkgZm9yIHRoZSBuYW1lZCBhZGRyZXNzZWUgKG9yIGEgcGVyc29uIHJlc3BvbnNpYmxlIGZvciBk
ZWxpdmVyaW5nIGl0IHRvIHRoZSBhZGRyZXNzZWUpLiBJZiB5b3UgYXJlIG5vdCB0aGUgaW50ZW5k
ZWQgcmVjaXBpZW50IG9mIHRoaXMgbWFpbCwgeW91IGFyZSBub3QgYXV0aG9yaXplZCB0byByZWFk
LCBwcmludCwgY29weSBvciBkaXNzZW1pbmF0ZSB0aGlzIG1haWwuDQoNCklmIHlvdSBoYXZlIHJl
Y2VpdmVkIHRoaXMgZW1haWwgaW4gZXJyb3IsIHBsZWFzZSBub3RpZnkgdXMgaW1tZWRpYXRlbHkg
YnkgcmVwbHkgZW1haWwgYW5kIGltbWVkaWF0ZWx5IGRlbGV0ZSB0aGlzIG1lc3NhZ2UgYW5kIGFu
eSBhdHRhY2htZW50cyBmcm9tIHlvdXIgc3lzdGVtLiBQbGVhc2UgYmUgbm90ZWQgdGhhdCBhbnkg
dW5hdXRob3JpemVkIHVzZSwgZGlzc2VtaW5hdGlvbiwgZGlzdHJpYnV0aW9uIG9yIGNvcHlpbmcg
b2YgdGhpcyBlbWFpbCBpcyBzdHJpY3RseSBwcm9oaWJpdGVkLg0KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18NCg0KR2VuZXN5cyBMb2dpYyB3aWxsIHBhcnRpY2lwYXRlIGluIENFUyAy
MDI3IChKYW51YXJ5IDYtOSwgMjAyNykuIFZpc2l0IG91ciBib290aCBhdCAzNjEyMyBpbiB0aGUg
U291dGggSGFsbCAyLCBMYXMgVmVnYXMuDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Xw0K
