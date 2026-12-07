Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796613893;
	b=0vNihdSRca7ZA7LyMlHljHmjFgIyRWsQaja1TH3QdHinU4aXb/kQtpsxqrVwGsghMtoL
	 2mg8deVuNKSquD2mIaY6mT3Ed7BjzEJCJQCwDY8LcK3QUNaxAqNvxAbkL3+3WyA6yVmbg
	 2aLmvNr0qwS1YrVM0/pesFVxPm35LE3RdWYPJJ02LgtNA3JOtt4FCvruGGY3uxzsfUJW3
	 uSZyxIUQmXhn9BUoOuG2vnqa3pTIOr4lEZLVQuDHpwR3SBE9AlzY9XZrW3Pf9IZ7QYo/9
	 IsTHBxe5f9k/0Wc/Ya94k+sH6a9rDtFBGHp7gVY87c8UB+JX4nNVkADBE8LE5GkcO4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613893;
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
	bh=CDiUWOkMYVB2nwtEPRqG5yDNYq3oLNf7B14OEHHIh1Q=;
	b=mxYhR3NspuZZyCXuKrmich0ftz5ZZOtGXMVaCdGPjfyDt2KBULdYnUcwEngoJ6wbqr67
	 bphzoz6M6n7orHX8tIq6wtOqU07cJ/sTMb0FfM7dXvPBxrmC4sWxn3ir8LnuG4W/947Lj
	 v++y+V0GNsQEm7JAlndlhdoT8FSlKmfCE8hUqzGO6113GR9OXwVwvOWDVsEO7TwLqEUDD
	 2nMbSVFkh7wugC0ZNa3RGYsBXwPkoS5Y8FiLopP2rcFJUZGZkBseF2Rts3WPKHCwRYZVc
	 WBupdmc/pWppjHcvvJZl8hqFRxrual+3LZv8wMVzqKNgV4m8UNNLFTRO6x1oZJuWHNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=genesyslogic.com.tw;
	spf=pass smtp.mailfrom=genesyslogic.com.tw;
	dkim=pass header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=OcBgR+uF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.82
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022082.outbound.protection.outlook.com [40.107.75.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7A8606A31D;
	Mon,  7 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=OcBgR+uF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FGMlu0gzWkfoBkfI5XW/2RG8zVjBKpgStl+jLVp1QhTw7W+rV6BZI8E4XvR4IMvFjOWBItq+SzCEqtLPDOHvu34KEqSs24A9RicW1QLsXx28X2DRV7r3vKuY87k//79w2Smb2njvyMz1gyXpZNUdMT8/GojWBHl3Qf6qGR3TCER2jPOXmKQa1KVmqdjl/PDq2UFrU4ptMzpecaZ8s0SSV3Rzd/6fZ9LMyLq9Te1aUBZSNCYJGiN8Q/hqx9XmFg/O/hoR/IUUhNT144ZD/JcwN4Bic27z2N78DWszwV0HS7+bYh7aLFMAvc5CkJGeQi11sPtfg6/gRVXDdoXSc508EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CDiUWOkMYVB2nwtEPRqG5yDNYq3oLNf7B14OEHHIh1Q=;
 b=XUd31UIxSR6mR0ZR189IKyGnSkQYeN5XaaamwD8onHoK1SkmRmqn7MXL2boftW6OYTuIh02gJduC+Koi8ZVCPgbdnxozVCD0+I5B6RuH3yAE0XSoBcqYXMsRM1Ihjc/ULCyBKilAaDjV2Dj9kyTucknYryk0bIIVst6+MuV/ydpPY+j0OHLrMuDWG8yxgYnC7AhqFoFtcyHNBn0kpABBzln/loCsTCr7IQV3waRLSEVVeqtXrvIK+srvVaq4AfZ8DRdlpYnYvhD4EDYLgM7j4kLm6c6/shOcamOMp31Qc8nHyS7beOIa/h1KEb2OGEecyAPfmF8j/Xij9Tb7l44YFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=genesyslogic.com.tw; dmarc=pass action=none
 header.from=genesyslogic.com.tw; dkim=pass header.d=genesyslogic.com.tw;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=genesyslogic.com.tw;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CDiUWOkMYVB2nwtEPRqG5yDNYq3oLNf7B14OEHHIh1Q=;
 b=OcBgR+uFmD899uu9yvGZTV9yxZp6Ts+jqFTj3cXasCI+y2XeYIrCt07Ki0XDyR38voUgpcouYzPFBoInCEM2F4aDKJKNDTBeOTRxgkO5aNt9C8PqCylLO5sOIkV7ZSzo0wplQRvwpxoBx+TrbUnNeheDtbX8vofqLDOjJfnyrejPnTABSRcjNjpYymCu3xXIfD28GO+vrYav4XTVbQP+wm3ne1yXEIdKxe0MbS9h6fJX9EvWpoOIXCSlhdOzuNbcTvUvOgBuqYeWvvhSdA9GgTO4F8IFDF52ZRdnvguia1asUCGYbL/WzIdtL+9is1Y81c2rK/6zFDGLUdRLw9RaDA==
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 (2603:1096:400:1c0::6) by TYSPR01MB5704.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Mon, 7 Dec 2026 03:24:48 +0000
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272]) by TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 03:24:48 +0000
From: =?utf-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?=
	<Ben.Chuang@genesyslogic.com.tw>
To: Athira Palliprath <palliprath@chromium.org>
CC: Adrian Hunter <adrian.hunter@intel.com>,
	=?utf-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook
	<svenva@chromium.org>, Tomasz Figa <tfiga@chromium.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter
	<seth.coulter5@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Subject: RE: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Topic: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
Thread-Index: AQHdgWZbxeZO61pux0KQpGc1vaRj0LdJQxHAgAMrrQCABHdSkA==
Date: Mon, 7 Dec 2026 03:24:47 +0000
Message-ID:
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
In-Reply-To:
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=genesyslogic.com.tw;
x-ms-traffictypediagnostic: TYZPR01MB4260:EE_|TYSPR01MB5704:EE_
x-ms-publictraffictype: Email
client-request-id: 578ac1aa-60b6-4668-9db4-cfca519bbb3d
request-id: d8bc046c-7716-4417-e3ee-08df5411a5ad
x-ms-office365-filtering-correlation-id: d8bc046c-7716-4417-e3ee-08df5411a5ad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|38070700021|56012099006|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|5023799004|4143699003;
x-microsoft-antispam-message-info:
 PXzbvabYsFQ3sfZ5TMWjuQEe3A5Gm+Yfv3N+E6qe+VfvUklk0WoCPKe3JTkVMt54ZH1jlzqzQUIs7yrU8mCYt8R94jj/hMfRyixWdpD7hzUWhJUR/q5RN6vpF/+lGfWAwAqyuvanh1r1cXQKXbmEyEMsxEmRFdNK3YSQxHMYr3yYfRrwhVHmvmFKdYRDnvzPB/nI6p06wsAaMlLeowlMtTFTsInbpzabYfFsdU9jz3kwW3r3//X14+M8miJ4B5f1S9c3Faf99c2oRiWBooZvWCBdx8h5OEqN0/g+yREqss8YQEe3kUd1nPdTrQ8fZ5yfwM8tbacTDYsSV0HRbPMs8jIt8czR0f1Cx6LUODKDdD9owNxZwvWUcsxOA6nMr7CXNG7BD92bpQG97akp08j7qxrA5Yjce/FzoOOSh7yeCtAi7RRGZf+1COf+NocE4WDChWpVDhcgfEDRi/omZCtojzvVdGF7reYp8aw4IEhz2+FdNXnsKPc7Xwk7AnuulecS89k4uOqqWiIlm49/Qp1r3FwHHpas8M/bLK9Iarz/qSqnq0QRJnVnrot2GSCMRWukBLgih7DPw419YaZ4jPbEhOgh2b9cqAumGKulWguN/cZ90YuNxAX6+FuCFhBXFr5eB/fZa+kYo8FLep3YY8mpOOSbvgFf1fJNtqh2VfbrLfr1Dy6X+pjhdD/aV0QaoBi0s5oVQEslWxubzglOex6iaiuixWQbhdvCHUMWanBp3KA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(38070700021)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(5023799004)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OHoxMEsvRTBLbTI1Q2JRQk5iL3UxKzNUdmN2L242ZjlEMHZnWm9BMTNzaGNt?=
 =?utf-8?B?WlBJVFRpSzYvdUVJS0I2bDkzbTRWc1VvNno2amloNUdDUFZDV0lwQ3hNVHVv?=
 =?utf-8?B?K1N0bVQ5Y3ZpR2MwY25nQWhmY09NWVl1UWs5NGVuS28yejNNUDNwVUF2c2Q3?=
 =?utf-8?B?QWhKalE2ZXVXNGpEL0xrUXgyeEt2ZkY0SGUrYTl4MSt2L09TYXoybXoyWjBw?=
 =?utf-8?B?Y3N3cjFoZEhKWk0xQ0xyeHcwTlhRdWNpbVdHUnlqRm1zSTFYVG9jWjIxcHR6?=
 =?utf-8?B?dnUxOXQzeFVERVlLWjJ2ckw1Y0ZZei9IODVNUE1vOTFpaUxySlZHb1NLQXR5?=
 =?utf-8?B?WkF0MDBkdjYvUlRzSjJndUt5bFhnUE8wcERtTE9oSE40YS9kc0dHMG9wUmc4?=
 =?utf-8?B?WGR5L1cvdS83OVhGdXVUYmVFblZkZGV1NEw0azlzTjlsSnNQZUVVc251UEw0?=
 =?utf-8?B?S0EvcGNnb2NIeCthL0hqSU16K1U2eHpucCtXR3pWb1FZTUNHUEpKdEFmZjJq?=
 =?utf-8?B?NUFVeENsM3NBUERXczlkNWw2VnN3cmM4cGZCWDlWU253T3NsaUZpcDV2ZlZw?=
 =?utf-8?B?aGcwaTNBVFFhcm1kdEpHSnZjcGEyTGFiai93MWJ4Mkt1b1EwdzIwcmEyVTN4?=
 =?utf-8?B?VnRSV1hUMlRjNnZOSHg1cE9xL1J5SXkwWEhyd1poWGFOdnJ6OFNpblFZcmhs?=
 =?utf-8?B?QnpUcFBweWJhTlFpeWNSZkVwcWNQeUxOOFhFblVudFVYYmZBVUZobFErTDF4?=
 =?utf-8?B?QWRJeGNDTWYxcmRkQnJVZXl6czNNSGptdmJxSEp4NmZhZVNQbFNvaFZVckw5?=
 =?utf-8?B?T3hmWTFmWkFNbmx0MWlGWGtrdVZkZFVjbTNTWjRNeDVTU0hGRk45U0luUVZC?=
 =?utf-8?B?SmJtcXVISU4yZGI1SjhxdkZRTUIxd2c0R1VaVlJtdG5YRWQvd0xRdXJ1UFdv?=
 =?utf-8?B?U2pscTlSUkdYUXBOTkVqa0FnZFJ0bC96TE16aWV0R2J6R1JlOWQ4TGN5K2JJ?=
 =?utf-8?B?UW5Id3BsektkMklPQlRyaFZySHMyVDVwM3RxL2pGZHZYb1VkTmlpUGwrQm94?=
 =?utf-8?B?UENlT0wrQlFISENqNHJwcEFnWWtYMmdFWG5xTmxPckp1M040MUxPQXZNNlBD?=
 =?utf-8?B?MkJ6eXFrL3lMa1BxeWl2THBBdnM5bWk4NDBzV1lqTkxMbWlPQTYyVU8yODQw?=
 =?utf-8?B?WEFyZWFUV2VMU3NMZlZ5bW45TTZ0MDZVZjZ2YmpKQmE1bzBxcVNEdWFjT25o?=
 =?utf-8?B?TnY4cGJCSjFvUlhodDNKR2ExaDYxL29mUEg3NVFTUWhvM04yNExlbERqdDdF?=
 =?utf-8?B?eS9aa3ZzcURvbjF5VFlmemZzbzF4YmJ5RkwwYjVSODAxVDMrZTFJYi9SU0Fm?=
 =?utf-8?B?OEFKbWYxRU54QXp1eG05ck1FbFRTYitiWjJTQ1l0cGV1S3JJdEJ3eGNVck83?=
 =?utf-8?B?K2pSMGpCTm96WnM5eTh6eFFHNklQWVY3TW8wY0MxMjBmMHdzS1V1S29lRmds?=
 =?utf-8?B?OUV4RDJqWWpMZUJuemNKcTBZbjVkRll0T2xhckU1ZHJLVFVvV3JVWkJuN1Zy?=
 =?utf-8?B?QTF4cHJCVXNZZHFDTXJMRkQvb3Q1YUZTdUplNm5FVVpYeUZtNnFteHZ1N0U0?=
 =?utf-8?B?QjJUd09pNDNwQTdwWlN3NXAveUdXT2haQ3RFUkFjWGprOUhsdUcycXZMMDlL?=
 =?utf-8?B?WDBocHMyc05WV1VxY1BnYVI2c3ZMOWdDN0dNUmY2RDc5U3N2VGUvLzd6dWZk?=
 =?utf-8?B?a2M3MWJyYis1OWpveXVRMjZZZW81V2t3M01jc1lkOU9ES1V5cnFjSU13ajNp?=
 =?utf-8?B?d1E1R2hTK1VvMUJ1Y3VOQ1puNWt1endtL1ZyaURhamNSTERWYjdmVHBOVEll?=
 =?utf-8?B?c1R0VWdsdXhkVGlkT0hRY0JPS1hNc3NucE5DTnR2Vy9FaWpXbm8xL1p6SEtn?=
 =?utf-8?B?M1haeU9OM1Nwbk1vekxaSVVFVjdOMk1xTTREODlzV1B3aDZJRzdNS1Vva0k1?=
 =?utf-8?B?NEx1VlRtWVhRa2tCRlFKY3hic3RiWHhMdGcrRU1aU0kxWkRBWC9TY1VrY2Ir?=
 =?utf-8?B?eGk4RzBIVms0RmU5VG9RR0YzNkxBNzFMQnIyVEZMU1BlUzVMMnhYN1lWejhu?=
 =?utf-8?B?TSsvMythN0syTUYvWWZpSzQ2U0tacUR3UDY4d1JJbXlDN2w3U2Z0blBwTDJ0?=
 =?utf-8?B?aXdwZldLeGFOaUN1aU5DSkVBRXNSeStKL1ZPb0haZTVGNW45KzNNZkl4dk5Y?=
 =?utf-8?B?WnlkdnFzTDRkM0VSb252eTBRV0ZuaW1NcmkySXBHZnlrbVBYL2ZyNjQ4c1Ar?=
 =?utf-8?B?UjFzbXVqSW9XM1Nib2xoMXFsTndJTXRsL3prckNkTyt3VVNyVzBlbEtPK2VN?=
 =?utf-8?Q?lHYXyUDnMzdFkHNo=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d8bc046c-7716-4417-e3ee-08df5411a5ad
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 03:24:48.0332
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e753840-bf6b-40a1-9645-185818deeb52
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NomSFjeZiNodIH+uZaOD43pn1vkdH5yYJ/D801KCiSxW9lJnKy/uhVHcXThMh+l6J94ILiStbLEDWqvvln6kVGZFp3/w/u60/yp/WRn51dQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR01MB5704

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEF0aGlyYSBQYWxsaXByYXRo
IDxwYWxsaXByYXRoQGNocm9taXVtLm9yZz4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciA0LCAy
MDI2IDI6MjkgUE0NCj4gVG86IEJlbkNodWFuZ1vojormmbrph49dIDxCZW4uQ2h1YW5nQGdlbmVz
eXNsb2dpYy5jb20udHc+DQo+IENjOiBBZHJpYW4gSHVudGVyIDxhZHJpYW4uaHVudGVyQGludGVs
LmNvbT47IFNlYW5IWUNoZW5b6Zmz5a6j5LuwXSA8U2VhbkhZLkNoZW5AZ2VuZXN5c2xvZ2ljLmNv
bS50dz47DQo+IGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc7IFN2ZW4gdmFuIEFzaGJyb29rIDxz
dmVudmFAY2hyb21pdW0ub3JnPjsgVG9tYXN6IEZpZ2EgPHRmaWdhQGNocm9taXVtLm9yZz47DQo+
IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc7IFNl
dGggQ291bHRlciA8c2V0aC5jb3VsdGVyNUBnbWFpbC5jb20+OyBVbGYgSGFuc3Nvbg0KPiA8dWxm
aEBrZXJuZWwub3JnPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBtbWM6IHNkaGNpLXBjaS1n
bGk6IEdMOTc2M0U6IEZpeCBMUE0gb3JkZXJpbmcgYW5kIHJlc3RvcmUgaHcgc2V0dGluZ3Mgb24g
cmVzdW1lDQo+DQo+IChSZXNlbmRpbmcgaW4gcGxhaW4gdGV4dCBmb3IgdGhlIG1haWxpbmcgbGlz
dHMuKQ0KPg0KDQpIaSBBdGhpcmEsDQoNCj4gSGkgQmVuLA0KPg0KPiBUaGFuayB5b3UgZm9yIHJl
dmlld2luZyB2MiBhbmQgY29uZmlybWluZyB0aGUgTFBNIG9yZGVyaW5nIG9uIGJvdGggdGhlDQo+
IHJ1bnRpbWUgYW5kIHN5c3RlbSBzdXNwZW5kL3Jlc3VtZSBwYXRocywgYXMgd2VsbCBhcyBzaGFy
aW5nIHRoZSBlYXJsaWVyDQo+IHRocmVhZCBjb250ZXh0Lg0KPg0KPiBPbiBUaHUsIERlYyAzLCAy
MDI2IGF0IDc6MjIgQU0gQmVuQ2h1YW5nW+iOiuaZuumHj10NCj4gPEJlbi5DaHVhbmdAZ2VuZXN5
c2xvZ2ljLmNvbS50dz4gd3JvdGU6DQo+ID4gSW4gZ2w5NzYzZV9ydW50aW1lX3N1c3BlbmQoKS9y
ZXN1bWUoKSwgdGhpcyBhcHBlYXJzIGNvbnNpc3RlbnQgd2l0aCB0aGUNCj4gPiBpbnRlbmRlZCBM
UE0gb3JkZXJpbmcuDQo+ID4NCj4gPiBUaGUgb25seSBkaWZmZXJlbmNlIEkgc2VlIGlzIHRoYXQg
cnVudGltZSByZXN1bWUgbm93IHJlc3RvcmVzIHRoZSBIVyBzZXR0aW5ncw0KPiA+IGFzIHdlbGwu
IFRoaXMgbWF5IHNsaWdodGx5IGluY3JlYXNlIHRoZSBEM2hvdCByZXN1bWUgdGltZS4NCj4NCj4g
VGhlIHJlYXNvbiBmb3IgY2FsbGluZyBnbDk3NjNlX2h3X3NldHRpbmcoKSBpbiBnbDk3NjNlX3J1
bnRpbWVfcmVzdW1lKCkNCj4gYXMgd2VsbCBpcyB0aGF0IFBDSSBydW50aW1lIFBNIGNhbiBhbHNv
IHRyYW5zaXRpb24gdGhlIGRldmljZSBpbnRvIEQzY29sZA0KPiAobm90IG9ubHkgRDNob3QpIG9u
IHBsYXRmb3JtcyB3aGVyZSBydW50aW1lIEQzY29sZCBpcyBlbmFibGVkLiBXaGVuDQo+IHdha2lu
ZyBmcm9tIHJ1bnRpbWUgRDNjb2xkLCBwY2lfcmVzdG9yZV9zdGF0ZSgpIHJlc3RvcmVzIHN0YW5k
YXJkIFBDSQ0KPiBjb25maWcgc3BhY2UgYnV0IG5vdCB0aGUgR0w5NzYzRSB2ZW5kb3IgcmVnaXN0
ZXJzIChBWElfUkVRLCBMMURMWSwNCj4gSFM0MDBfUlhETFkpIG9yIHRoZSBBRVIgcmVwbGF5LXRp
bWVyLXRpbWVvdXQgbWFzaywgYW5kIGdsOTc2M2VfcmVzdW1lKCkNCj4gaXMgbm90IGNhbGxlZCBv
biB0aGUgcnVudGltZS1QTSBwYXRoLg0KPg0KPiBTaW5jZSBnbDk3NjNlX2h3X3NldHRpbmcoKSBv
bmx5IHBlcmZvcm1zIGEgc21hbGwgbnVtYmVyIG9mIFBDSSBjb25maWcNCj4gYWNjZXNzZXMgd2l0
aCBubyBkZWxheXMgb3Igc2xlZXBzLCB0aGUgYWRkZWQgb3ZlcmhlYWQgb24gRDNob3QgcnVudGlt
ZQ0KPiByZXN1bWUgc2hvdWxkIGJlIG1pbmltYWwgKG1pY3Jvc2Vjb25kcyBjb21wYXJlZCB0byBE
M2hvdCAtPiBEMCBhbmQgU0RIQ0kNCj4gY2xvY2svUExMIHN0YWJpbGl6YXRpb24pLg0KPg0KPiBJ
ZiB5b3Ugb3IgQWRyaWFuIHdvdWxkIHByZWZlciBhdm9pZGluZyB0aG9zZSBjb25maWcgd3JpdGVz
IG9uIEQzaG90DQo+IHJlc3VtZXMgKGZvciBleGFtcGxlLCBjaGVja2luZyB3aGV0aGVyIHRoZSBz
ZXR0aW5ncyBhcmUgYWxyZWFkeSBpbnRhY3QNCj4gYmVmb3JlIHJlcHJvZ3JhbW1pbmcpLCBJJ20g
aGFwcHkgdG8gYWRqdXN0IHRoYXQ7IG90aGVyd2lzZSBrZWVwaW5nIGl0DQo+IHVuY29uZGl0aW9u
YWwgaXMgc2ltcGxlciBhbmQgZW5zdXJlcyBydW50aW1lIEQzY29sZCBpcyBhbHdheXMgY292ZXJl
ZC4NCg0KSGkgQXRoaXJhLA0KDQpUaGFua3MgZm9yIGNsYXJpZnlpbmcgdGhlIHJ1bnRpbWUgRDNj
b2xkIHJhdGlvbmFsZS4NCg0KT25lIG1vcmUgdGhpbmc6IEkgdGhpbmsgbWFpbGJveCByZWdpc3Rl
ciAweDg4OA0KKFBDSUVfR0xJXzk3NjNFX01CKSBtYXkgYWxzbyBuZWVkIHRvIGJlIHJlc3RvcmVk
IHdoZW4gcmVzdW1pbmcgZnJvbQ0KRDNjb2xkLg0KDQpPdGhlciB0aGFuIHRoYXQsIEkgaGF2ZSBu
b3RoaW5nIGVsc2UgdG8gYWRkLg0KDQpUaGFua3MsDQpCZW4gQ2h1YW5nDQoNCj4NCj4gQmVzdCBy
ZWdhcmRzLA0KPiBBdGhpcmENCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQoNCkdl
bmVzeXMgTG9naWMgRW1haWwgQ29uZmlkZW50aWFsaXR5IE5vdGljZToNClRoaXMgbWFpbCBhbmQg
YW55IGF0dGFjaG1lbnRzIG1heSBjb250YWluIGluZm9ybWF0aW9uIHRoYXQgaXMgY29uZmlkZW50
aWFsLCBwcm9wcmlldGFyeSwgcHJpdmlsZWdlZCBvciBvdGhlcndpc2UgcHJvdGVjdGVkIGJ5IGxh
dy4gVGhlIG1haWwgaXMgaW50ZW5kZWQgc29sZWx5IGZvciB0aGUgbmFtZWQgYWRkcmVzc2VlIChv
ciBhIHBlcnNvbiByZXNwb25zaWJsZSBmb3IgZGVsaXZlcmluZyBpdCB0byB0aGUgYWRkcmVzc2Vl
KS4gSWYgeW91IGFyZSBub3QgdGhlIGludGVuZGVkIHJlY2lwaWVudCBvZiB0aGlzIG1haWwsIHlv
dSBhcmUgbm90IGF1dGhvcml6ZWQgdG8gcmVhZCwgcHJpbnQsIGNvcHkgb3IgZGlzc2VtaW5hdGUg
dGhpcyBtYWlsLg0KDQpJZiB5b3UgaGF2ZSByZWNlaXZlZCB0aGlzIGVtYWlsIGluIGVycm9yLCBw
bGVhc2Ugbm90aWZ5IHVzIGltbWVkaWF0ZWx5IGJ5IHJlcGx5IGVtYWlsIGFuZCBpbW1lZGlhdGVs
eSBkZWxldGUgdGhpcyBtZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMgZnJvbSB5b3VyIHN5c3Rl
bS4gUGxlYXNlIGJlIG5vdGVkIHRoYXQgYW55IHVuYXV0aG9yaXplZCB1c2UsIGRpc3NlbWluYXRp
b24sIGRpc3RyaWJ1dGlvbiBvciBjb3B5aW5nIG9mIHRoaXMgZW1haWwgaXMgc3RyaWN0bHkgcHJv
aGliaXRlZC4NCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQoNCkdlbmVzeXMgTG9n
aWMgd2lsbCBwYXJ0aWNpcGF0ZSBpbiBDRVMgMjAyNyAoSmFudWFyeSA2LTksIDIwMjcpLiBWaXNp
dCBvdXIgYm9vdGggYXQgMzYxMjMgaW4gdGhlIFNvdXRoIEhhbGwgMiwgTGFzIFZlZ2FzLg0KX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCg==
