Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347212;
	b=GmdQME7NH/cNG6a/VOcNPU9/jgWKVZUMdf6VvcbCc5DDsV+ffpzqnGUmw0Jr3Vl5KWyc
	 1S67SiwIMiV07qCLkbBg7pXzhwHHpQmQo+whm9ZOcbVdl3YZO85EQJ6cJMJ5GtdLZfFbQ
	 fALLqAK/jsFPTSj1S0Mhca5RvyTpxoGSS9RCHP+pukW1HIb3+i1ui3cDu96lhGLa1QtLG
	 FTKgVw+Pj8GiLuYVa5xYY8U8xJrTba4SuStBLs4LLfqljUSpMkaWnu/STehmbiU/tRaIv
	 JrJyNMkxRwkB6tH6sqqjCcw840pgcG07lpEKrX2+XxrB2dxLDtgi1klJ/BNt9ayHCoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347212;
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
	bh=LWcdK3XotTt5lVxTX/v+Jd/1jfbXfiQTH90pLfkjUrg=;
	b=V4fVWmbbdfvhk+C0+r4ZkbpaC88gTypX88c+x8V70aSBwO8uWiYjy2K9LE0ZW10FFmQP
	 03eW12SlXGtITZXCTzJL/GJ59Mk2MZqgq/9AGvpZwBgS9sKaA5/2EnBcc8RcONp0t4YBl
	 JPliEIx8fGBBxoLmJM0X04wo8UIn47b+4HbN8raGFTwT18NWwODCkW4ebgjcePamwWr4m
	 3Musg3LR1S31CzJFVJ1G5kgHEu9qtZ6CiLtEA9rj4+tgkWvZRbj07h3kPyoJMuYuGMiyD
	 6420dVahW9OaWCsVlL9MzBdDprnsJMStj6KG18euLcyEGIQmh4NMl0ikISZyNTLvCCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=genesyslogic.com.tw;
	spf=pass smtp.mailfrom=genesyslogic.com.tw;
	dkim=pass header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=Xhb9YQJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.83
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023083.outbound.protection.outlook.com [52.101.127.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E743606A322;
	Fri,  4 Dec 2026 01:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E743606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=Xhb9YQJJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a8r4PoGGw9GxxirurdcEdtuWYHWfnKoCSfmMHvz/ujXJONkAej8sqLFagX/BuYUO5BX/F9fWdbfaHUTUTH8D/jrnuWcv/yMe0+dRAy1YLxHsRV7ivGxX/M2e+R6+sOV01DNyThRrfe0BLK1IezZNJVLFexgwC/uoL1CDdkZVTG+h3lBEzL1bd2CJGMFAgvlcp+Wn0dWuUxxgSp54vIfxA+jwAVWvpnLiCUen2bbvAV8kzek1B5VLRrvVtOCaJMWvz0RItlqGCejR6+SItYNikC3NnFkZlLQt2jch94G8U3vkaoRlDSGSRnRWAcQZP/nmqldSD7RCEzbf0iBjoSEluA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LWcdK3XotTt5lVxTX/v+Jd/1jfbXfiQTH90pLfkjUrg=;
 b=G4vmLRcAOsB3d/1qgnfWo6KQdcIH1hL+izFEsbTFOXqBGaiXzm3FUI6AXNzXz4MHE8/N1lIHa6liwuFCzna+sarQFE5F7oX9dY54I664g+Wp35cCTvkgkACkSv5XkDHc3jzi23xmLsGfu12w3to+Bj5mLcA5TkLr1N74APll4P6789D3j6CK6ZYcyYGcWsma60W60Erhu+UVjs0RgL1NDjGisFlGolAwvQZ1KxZWmQJYpnMPRHyg8yTXHV8Zken5uJfFT0ysZrUDgdXJF2LxW+Z91pFDXV5GhmLPFZ89XR6OVR2c1NtuQWiFpO812jM3ncEcfk39guxHCL6lWmISgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=genesyslogic.com.tw; dmarc=pass action=none
 header.from=genesyslogic.com.tw; dkim=pass header.d=genesyslogic.com.tw;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=genesyslogic.com.tw;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LWcdK3XotTt5lVxTX/v+Jd/1jfbXfiQTH90pLfkjUrg=;
 b=Xhb9YQJJg8i2pkg/HkpHWuhni8CcjEmtFhO1VRmV+WW1cP2bcgh4WfbDvGx0DdyfCNOEiFUZytgZEhmzjNnVUportME5dm7Ta6MrPg8m64pZmb4dOy4lmomznnaigARnQtjkDAb68HBx85x2dy81v3+IcLu1ZVNe9kTf1P68loMGSVro6LV/3KIbt/IGdiFPNnXFfXaJpmQXTpFnWl6Wg9YWibi88gynAwu9v0RjRD5p/vsBCab33jlpN0wL6JUsb2Ym88vo1Mf+y2w4UVEx6LzCyMCBQVq7lQ3J7t8j5o5Q4JoKDasH4gOq6u5xHdoc+J935iIumt6dvuBFQudkjQ==
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 (2603:1096:400:1c0::6) by TYUPR01MB5332.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Fri, 4 Dec 2026 01:20:05 +0000
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272]) by TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 01:20:05 +0000
From: =?utf-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?=
	<Ben.Chuang@genesyslogic.com.tw>
To: Seth Coulter <seth.coulter5@gmail.com>
CC: Adrian Hunter <adrian.hunter@intel.com>, Bjorn Helgaas
	<bhelgaas@google.com>, =?utf-8?B?SWxwbyBKw6RydmluZW4=?=
	<ilpo.jarvinen@linux.intel.com>, Ulf Hansson <ulf.hansson@linaro.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>
Subject: RE: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13
 laptop/tablet
Thread-Topic: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13
 laptop/tablet
Thread-Index: AQHddg8J7DwLZsDh9UmskbH3nJOKGrdFUYyAgAbcj2A=
Date: Fri, 4 Dec 2026 01:20:05 +0000
Message-ID:
 <TYZPR01MB426023F7DB8EE0A212DF891CD74A2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
References:
 <CA+4QHAyUNUiye3G1AZgCjM31_uiXKFQYCOXTKwwY=FH=+MW_xA@mail.gmail.com>
 <21079bde-2195-4762-8b30-f2fcfd4e1f6d@intel.com>
In-Reply-To: <21079bde-2195-4762-8b30-f2fcfd4e1f6d@intel.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=genesyslogic.com.tw;
x-ms-traffictypediagnostic: TYZPR01MB4260:EE_|TYUPR01MB5332:EE_
x-ms-publictraffictype: Email
client-request-id: 57b6d69b-4e58-495d-bda5-c30f85eecc18
request-id: 42d05b4b-3b40-43e1-6539-08df51a4ba7c
x-ms-office365-filtering-correlation-id: 42d05b4b-3b40-43e1-6539-08df51a4ba7c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|261009223027099003|38070700021|260925021911599003|261021121427099003|10067099003|261022113327099003|56012099006|260925022911599003|261021133027099003|261102123227099003|261021135927099003|261021130227099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261026135527099003|260925021311599003|261026130827099003|261028144727099003|261022115727099003|261026121527099003|18002099003|22082099003|4143699003|6133799003|3023799007|4133799003;
x-microsoft-antispam-message-info:
 6slIUU9IdXKYMobBZXqTHpLVX05tmmMMnQZAJHLrpbx72PeyUlk6F4XmRAsLnDyEfs407ieYRjjBM+0j21wR5iWnr97y8IW3Gj3oX3X9tDJThwa72vCtgmACwvWSEcHRBPHp83v74DQysTCUGfNWSc1EYbCubZIPNzmAG3ojDCTzHzu5dU+EhTuNjL4mZYyn+hlvfqhXvpL5dS+f9kV14wOmx50m6KVxLwqq98OWJMrxcYp9xEoklOVpySlizWHxdJ3x/uyROgQF7JW58GxCpkSu7DQrnSI6hILk7qqlVGpl8tLPvkU//mQwPdepf/SfTc1VWbkdTQMYnjlKsSwsVEu+MX65PJqHgciydtisaf0c/5FcC5OvG2RLNkW12NWd4CdQvu6X7GwqG308lYWu6jKh7AhshPAl0AH6DBP3IZx9L9uC2l9EXLiheCcGnAvzJhZEhTuiEFjrVXlAVWhRpYJ8vU1a8QLd53J8/3v3bGzNw5YPEALnW6qb5Xedt1VRHsLLiFbLXc9IX5IaJRM6dP+SfgSs/uPRW29vy4xlJA0+DTFEUCC87es/PK6Z37JN1blDMSY9wQVP/lHK5KW3GWR7eTO0zH2SBXtJs+g1CLjWCcvAKrJpNJLODIdjP1abAz3/+MulOdqHFDW+wRviE2B2LIoSMV1sCaQz0jG4+Z8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261009223027099003)(38070700021)(260925021911599003)(261021121427099003)(10067099003)(261022113327099003)(56012099006)(260925022911599003)(261021133027099003)(261102123227099003)(261021135927099003)(261021130227099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026135527099003)(260925021311599003)(261026130827099003)(261028144727099003)(261022115727099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007)(4133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?STI3WXp6NXduVnl6V3czSThuWm9mWUZQY3FFUWVicXJGTlhPL2tMbFRHa082?=
 =?utf-8?B?eWNzNXFtRG1sTFFmVmJvSnVld0VwbUUwV0Vsa1lGZ2RUSkxwb2FReU4xNkZ5?=
 =?utf-8?B?R0NtRGFKYktoRmU2cCtKcDdJb0puZlF1RjdxUFJGcUtVcHloT1ZBYXFUK0ps?=
 =?utf-8?B?WlJuc0tRdFFWaDMwQ2xaVTBSMS91NzA1bjJDNlloY2ZnNXZwU295dDE5NnFN?=
 =?utf-8?B?S2g2M0lrQ0FmK2RleExaODBDTm41YjRtRllDVmFxbXVZWnpzWXYwSVZ4dE5K?=
 =?utf-8?B?QUVoc2Z2Nk4xZ1BWeUYxLy8zMzllNkx2WUxtSzUwSXlrNEd6M2xtVy9zVjNZ?=
 =?utf-8?B?RWhobHlVUHpBTHYxQlV1emFSbC9aYnVSbUx4aXM0dG0vc1YyMGhGbEtCYUM3?=
 =?utf-8?B?bThXYURTSG9qdlZwQnhtaitzMitMQ1hzUWM0RG9KbGtqS1BReENNdWEwTjU0?=
 =?utf-8?B?MzE0YzRSbTZXTjVNT01ZczFXYWRkNDBmNktvVWorRy83ekRoY0pzRi9GbkRU?=
 =?utf-8?B?SkMwS3k4UFY5RWFJYkJtUTM5RGZWUG5SWXl6N2o3Znh1UTk5WGJ5elFQcW1s?=
 =?utf-8?B?d1NuUkhlL3k0UTlGQmRqTllvbGN4K016WmhoTFM4byt0SU42WlpaZmhTOUZS?=
 =?utf-8?B?L0dueGpIendyMC9FSEtwSkplYnQ3bEZ4ZVJKbzg4c1BPQytqd2JXWllCbFdF?=
 =?utf-8?B?T2pyS290Mldwb0FsMnJ1Ly9nK3ArYWFlbEZkNXZWR2o3WUFBZWxic0J0NHVS?=
 =?utf-8?B?L284YmtyV0dEYkQ1cUhjQ3M3cDZHRlQ0QW80QUZ1UTE2QzdhNEI2amFWMDlm?=
 =?utf-8?B?UlpqVGMyck1IK3lHT21iMVYwT2xIVGhIUlZDMlMydUFkdEFKN2VMYVdtdWRZ?=
 =?utf-8?B?K2Uvd3grYWxkMFEweGE3aWRZTk44eHVRTjJUT2RCaTdQbTc2eVZUV3l1UU16?=
 =?utf-8?B?aklrakFDV2JiTno3N294L2RCR09nb21INnpXTTZKOFViL2wvYU5jVENhdjlw?=
 =?utf-8?B?ZlRIaDJxUTdOMGg1dkJjUDA0OHI4K2JOMFNJdE54MTFBYUVubXZXMXRCdmQw?=
 =?utf-8?B?NjF6WjUxZ2dxK3RXSlFWZzR1NmdHKzI3MEZtZzQxQkMwekFlVEZNNE1NeUZx?=
 =?utf-8?B?ZkNMbDlQM1Z2bGtjd0h2YUI2Q3hzTFV3Qlp6a2haaEdwUndPZk4wM2NwNjNk?=
 =?utf-8?B?TEUyV1dGa2JwdkdwandVaWtWNXhYNDRkNVNpQnFjSHRWbUFmSkNCOGNMQzJ3?=
 =?utf-8?B?ZmVUUXZBQ2JxUTRBV3grVTgra3dKdDBVR3hvSnc2UkRvNmFMQVBIbE5BRlQ2?=
 =?utf-8?B?T0RZY0sycmVSd1hBUHNnMC85S3VCNmxyeEJPQ09ZSEpiUFcxRDg5a0xJeW0v?=
 =?utf-8?B?dDVvLzlBekhZeWpHWUVCa2FXaTZxZGJnaEhYVXBJZzRQRTBUeGFVUkQ4UUYz?=
 =?utf-8?B?NzZmUFZDUXhuZG5SemRFYVp2dXNOU29Ed2dNdnNFZGtZUW1xRlA0SzcrTmpi?=
 =?utf-8?B?VkxPRjkraVZ1eHllck0wQ01oelNKUDZMZlpTNngxYzdSTHRwWlZpbXZRbTNj?=
 =?utf-8?B?UWF6Q0t1QVVKbXNhM1F4MWF2NWpPQUtEeG9mQm04QW5ra1BwUnVtUGRZYjFn?=
 =?utf-8?B?b1BianhhcE54bnpHRVZsOWRvc0RSUmdFVi9kQ1ZhOFZsL2hERzRlZVhYdVpi?=
 =?utf-8?B?Q3NzcFY0YTJFTVRyQUpKeFpoZ1NlZzk2N3dUcnY4ajVVM2hiTnlMSWg3eHM4?=
 =?utf-8?B?dE1LQzdtNk9tV3FzbVRvQzh6RjRjYXF0YitGbURmdE9PcXNPY01xRjV3SXVj?=
 =?utf-8?B?Wm55L1hINHA4SjZPNzdnbXV1czBCb1FMVURmQThKMUxvcWpSQWdTOTkxN1hu?=
 =?utf-8?B?bDd6cnRxRXA5aHAwQTRneHdBMHNlL09GOVZ2YzE0S0JnTDVqL2V1SjUwUEdj?=
 =?utf-8?B?SWxoL1d6RmE2M0hzdXpMSjJWTzg5Yms3cndRTkx1TE1vWldLSk1lb1ZIWWxz?=
 =?utf-8?B?ZVlpVzBjdkVrSk9kSXlxYUYxK25XMTZicWovNk1mQ1oyRWhmaEVrMjV5cHpC?=
 =?utf-8?B?LzVadHYrOHc1Ykhpc2c0Ykwrc0NoQWFFcXNXK1BrSFB1ZGhUMDJKZlpFL1dY?=
 =?utf-8?B?QS9TdnNKUnBXQ0FnQ2RHUWVyRzd1c2RCclZwTE1nNnpUQXN6VFJyUU5xbnlH?=
 =?utf-8?B?a0xJNk1JUUtGRWE4Y2dGUTB2enQ3ZGZFYlV0Tyt5WFE2d1d3dGVXamV2amIx?=
 =?utf-8?B?NUVuVlVCOEZhNXF3YXhGUVUxcUVsd3V4MkczMXJQS1g1OVd2UGFyS05HeFEr?=
 =?utf-8?B?Q3FUQjlzWXBxQytrV1hPcFdHSDZJTU54K0Y5bUt1OGM0NDNjNXpHRjBQR0Nr?=
 =?utf-8?Q?cjjY3VA4uMqzx93M=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 42d05b4b-3b40-43e1-6539-08df51a4ba7c
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 01:20:05.4808
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e753840-bf6b-40a1-9645-185818deeb52
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4pjhzAoJo1p7gHha6tABfN2Fz21qXGDizyjxTYmrP47qGyoT8K38bMu8fw1iwt6NzdO/CJANinNWWCf1GFSH5FC+obx/J4MvQdhi8lB4UGQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR01MB5332

DQpIaSBTZXRoLA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEFkcmlh
biBIdW50ZXIgPGFkcmlhbi5odW50ZXJAaW50ZWwuY29tPg0KPiBTZW50OiBNb25kYXksIE5vdmVt
YmVyIDMwLCAyMDI2IDEyOjMwIEFNDQo+IFRvOiBTZXRoIENvdWx0ZXIgPHNldGguY291bHRlcjVA
Z21haWwuY29tPjsgQmpvcm4gSGVsZ2FhcyA8YmhlbGdhYXNAZ29vZ2xlLmNvbT47IElscG8gSsOk
cnZpbmVuDQo+IDxpbHBvLmphcnZpbmVuQGxpbnV4LmludGVsLmNvbT47IEJlbkNodWFuZ1vojorm
mbrph49dIDxCZW4uQ2h1YW5nQGdlbmVzeXNsb2dpYy5jb20udHc+DQo+IENjOiBVbGYgSGFuc3Nv
biA8dWxmLmhhbnNzb25AbGluYXJvLm9yZz47IGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc7IGxp
bnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogUmU6IG1tYzogc2RoY2ktcGNpLWds
aTogR0w5NzU1IGZhaWxzIGFmdGVyIHJlc3VtZSBvbiBST0cgRmxvdyBaMTMgbGFwdG9wL3RhYmxl
dA0KPg0KPiArIEJlbg0KPg0KPiBPbiAxNi8xMS8yMDI2IDIzOjEwLCBTZXRoIENvdWx0ZXIgd3Jv
dGU6DQo+ID4gU1VNTUFSWQ0KPiA+IHNkIGNhcmQgcmVhZGVyIGZhaWwgdG8gZnVuY3Rpb24gYWZ0
ZXIgd2FrZSxmaXggYmxvY2tpbmcgRDNjb2xkDQo+ID4NCj4gPiBQb3NzaWJseSBzYW1lIGFzICgy
MDI0LCB1bnJlc29sdmVkKQ0KPiA+DQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0FLZm1r
UEsrVDA4ODctdVFPUnhPemINCj4gY3otWnhCWSUyQndLTFlQUm9pUWlVZk5oZmZRQkVnJTQwbWFp
bC5nbWFpbC5jb20mZGF0YT0wNSU3QzAyJTdDYmVuLmNodWFuZyU0MGdlbmVzeXNsb2dpYy5jb20u
dHclN0MzYWUzNjU2DQo+IGUxZTU4NGI5NzczNzgwOGRmNGUzNjAyN2MlN0M0ZTc1Mzg0MGJmNmI0
MGExOTY0NTE4NTgxOGRlZWI1MiU3QzAlN0MwJTdDNjM5MzE1NjY2MDM2MDc5NTUwJTdDVW5rbm93
bg0KPiAlN0NUV0ZwYkdac2IzZDhleUpGYlhCMGVVMWhjR2tpT25SeWRXVXNJbFlpT2lJd0xqQXVN
REF3TUNJc0lsQWlPaUpYYVc0ek1pSXNJa0ZPSWpvaVRXRnBiQ0lzSWxkVUlqb3lmUSUzRCUzDQo+
IEQlN0MwJTdDJTdDJTdDJnNkYXRhPVhuSyUyQlp4UUFQbkt1cG1qNzJKMEslMkZmaHl4SE0ydkJP
Mks4MUslMkZPaXdHYkElM0QmcmVzZXJ2ZWQ9MA0KPiA+DQo+ID4gSEFSRFdBUkUNCj4gPiBMYXB0
b3A9Uk9HIEZsb3cgWjEzIEdaMzAxWkVfR1ozMDFaRQ0KPiA+IEJJT1M9R1ozMDFaRS4zMjEtMDQv
MTcvMjAyNQ0KPiA+IENoaXA9R0w5NzU1LiBJRCAxN2EwOjk3NTUuDQo+ID4NCj4gPiBESVNUUk8N
Cj4gPiBBcmNoIExpbnV4DQo+ID4NCj4gPiBLRVJORUwNCj4gPiBWZXJzaW9ucyB1c2VkPTcuMi4x
NC1hcmNoMS0xLCA3LjMuNC1hcmNoMS0xLCA3LjMuNC1hcmNoMS0yDQo+ID4NCj4gPg0KPiA+IFBS
T0JMRU0NCj4gPiBXaGVuPSB3YWtpbmcgZnJvbSBzbGVlcC4NCj4gPiBTbGVlcCBtb2RlPXMyaWRs
ZQ0KPiA+IFJlYWRlciBhZnRlciBmaXg9Tm8gZXJyb3JzIGFmdGVyIGQzY29sZCBydWxlIGNoYW5n
ZSArIGNhcmQgcmVhZCBhZnRlcg0KPiA+IHdha2UgNDJNQi9zDQo+ID4gTG9nPWxpbmsgcmV0cmFp
bmluZyBmYWlscywgcmVnaXN0ZXJzIHJlYWQgMHhmZmZmZmZmZg0KPiA+IEZyZXF1ZW5jeT0zLzMg
aW4gY29udHJvbGxlZCB0ZXN0IDQvNSBlYXJsaWVyDQo+ID4NCj4gPiBSRVBST0RVQ0UNCj4gPiBE
ZWZhdWx0IHNldHRpbmdzLg0KPiA+IDEuQm9vdA0KPiA+IDIuc3lzdGVtY3RsIHN1c3BlbmQNCj4g
PiAzLldha2UoZW50ZXIgb3Igc3BhY2ViYXIpDQo+ID4gNC4ic3VkbyBqb3VybmFsY3RsIC1iIC1r
IC1nICdyZXRyYWluaW5nIGZhaWxlZHxyZWd1bGF0b3Igb3V0cHV0IGRpZA0KPiA+IG5vdCBiZWNv
bWUgc3RhYmxlJyINCj4gPiBFeHBlY3RlZD1ubyBlcnJvcnMuIFJlYWRlciBzdGlsbCB3b3Jrcw0K
PiA+IEFjdHVhbD1saW5rIHJldHJhaW5pbmcgZmFpbHMgcmVnaXN0ZXJzIHJlYWQgMHhmZmZmZmZm
Zi4gfjMwIHNlY29uZHMgb2YgcmV0cmllcy4NCj4gPg0KPiA+IFRFU1RTDQo+ID4gTDEuMiBvZmY/
IEZpeGVkPyBOby4gMy8zIGZhaWxlZC4NCj4gPiBEM2NvbGQgb2ZmPyBGaXhlZD8gWWVzLiA2LzYg
Y2xlYW4uDQo+ID4gTG9uZyBzbGVlcCB0ZXN0ZWQ/IFllcy4gMTYgbWludXRlcy4NCj4gPg0KPiA+
IFdPUktBUk9VTkQNCj4gPiB1ZGV2IHJ1bGU9QUNUSU9OPT0iYWRkIiwgU1VCU1lTVEVNPT0icGNp
IiwgQVRUUnt2ZW5kb3J9PT0iMHgxN2EwIiwNCj4gPiBBVFRSe2RldmljZX09PSIweDk3NTUiLCBB
VFRSe2QzY29sZF9hbGxvd2VkfT0iMCINCj4gPg0KPiA+IEFMU08gU0VFTg0KPiA+IEZhaWxzIGF0
IGJvb3Q9c29tZXRpbWVzDQo+ID4gRXZlcnkgYm9vdDoNCj4gPiAgICAgICAgIHBjaSAwMDAwOjMx
OjAwLjA6IGNhbGNfbDEyX3B3cm9uOiBJbnZhbGlkIFRfUHdyT24gc2NhbGU6IDMNCj4gPiAgICAg
ICAgIHBjaSAwMDAwOjAwOjFjLjA6IG1hc2sgUmVwbGF5IFRpbWVyIFRpbWVvdXQgQ29ycmVjdGFi
bGUgRXJyb3JzIGR1ZSB0bw0KPiA+ICAgICAgICAgICAgICAgICAgICAgICAgIDAwMDA6MzE6MDAu
MCBoYXJkd2FyZSBkZWZlY3QNCj4gPg0KPiA+IEFUVEFDSEVEDQo+ID4gZ2w5NzU1LWxzcGNpLnR4
dA0KPiA+IHJvb3Rwb3J0LWxzcGNpLnR4dA0KPiA+IHJlc3VtZS1mYWlsLnR4dA0KPiA+DQoNClRo
aXMgbG9va3Mgc2ltaWxhciB0byB0aGUgcHJldmlvdXNseSByZXBvcnRlZCBHTDk3NTAgaXNzdWUu
DQoNCkNvdWxkIHlvdSBjb2xsZWN0IHRoZSBmb2xsb3dpbmcgaW5mb3JtYXRpb24gZnJvbSBhIGZy
ZXNoIGJvb3Qgd2l0aCB0aGUNCmRlZmF1bHQgQVNVUyBST0cgQklPUyBzZXR0aW5ncz8NCg0KVGhl
IEJERnMgYmVsb3cgYXJlIGJhc2VkIG9uIHlvdXIgbG9ncyAoR0w5NzU1OiAzMTowMC4wLCBSb290
IFBvcnQ6DQowMDoxYy4wKS4gSWYgdGhleSBhcmUgZGlmZmVyZW50IG9uIHlvdXIgc3lzdGVtLCBw
bGVhc2UgdXNlIHRoZSBjb3JyZWN0DQp2YWx1ZXMuDQoNCkdMOTc1NQ0KDQogICAgc3VkbyBsc3Bj
aSAtcyAzMTowMC4wIC1ubnZ2diA+IGdsOTc1NV9ubnZ2di50eHQNCiAgICBzdWRvIHNldHBjaSAt
cyAzMTowMC4wIDgwMC5sPTENCiAgICBzdWRvIGxzcGNpIC1zIDMxOjAwLjAgLXh4eHggPiBnbDk3
NTVfY2ZnX3NwYWNlLnR4dA0KDQpSb290IFBvcnQNCg0KICAgIHN1ZG8gbHNwY2kgLXMgMDA6MWMu
MCAtbm52dnYgPiByb290cG9ydF9ubnZ2di50eHQNCiAgICBzdWRvIGxzcGNpIC1zIDAwOjFjLjAg
LXh4eHggPiByb290cG9ydF9jZmdfc3BhY2UudHh0DQoNClBDSWUgdG9wb2xvZ3kNCg0KICAgIHN1
ZG8gbHNwY2kgLXR2ID4gcGNpZV90b3BvbG9neS50eHQNCg0KQUNQSSB0YWJsZXMNCg0KICAgIHN1
ZG8gYWNwaWR1bXAgLW8gYWNwaWR1bXAub3V0DQoNCkJlc3QgUmVnYXJkcywNCkJlbiBDaHVhbmcN
Cg0KPiA+DQo+ID4gQUkgdXNlZCB0byBoZWxwIHZlcmlmeSBwcm9ibGVtIGFuZCBmaW5kIHJlcGFp
ci4NCj4gPg0KPiA+IEhhcHB5IHRvIHRlc3QgcGF0Y2hlcw0KPiA+DQo+ID4gU2V0aCBDb3VsdGVy
DQoNCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQoNCkdlbmVzeXMgTG9naWMgRW1h
aWwgQ29uZmlkZW50aWFsaXR5IE5vdGljZToNClRoaXMgbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRz
IG1heSBjb250YWluIGluZm9ybWF0aW9uIHRoYXQgaXMgY29uZmlkZW50aWFsLCBwcm9wcmlldGFy
eSwgcHJpdmlsZWdlZCBvciBvdGhlcndpc2UgcHJvdGVjdGVkIGJ5IGxhdy4gVGhlIG1haWwgaXMg
aW50ZW5kZWQgc29sZWx5IGZvciB0aGUgbmFtZWQgYWRkcmVzc2VlIChvciBhIHBlcnNvbiByZXNw
b25zaWJsZSBmb3IgZGVsaXZlcmluZyBpdCB0byB0aGUgYWRkcmVzc2VlKS4gSWYgeW91IGFyZSBu
b3QgdGhlIGludGVuZGVkIHJlY2lwaWVudCBvZiB0aGlzIG1haWwsIHlvdSBhcmUgbm90IGF1dGhv
cml6ZWQgdG8gcmVhZCwgcHJpbnQsIGNvcHkgb3IgZGlzc2VtaW5hdGUgdGhpcyBtYWlsLg0KDQpJ
ZiB5b3UgaGF2ZSByZWNlaXZlZCB0aGlzIGVtYWlsIGluIGVycm9yLCBwbGVhc2Ugbm90aWZ5IHVz
IGltbWVkaWF0ZWx5IGJ5IHJlcGx5IGVtYWlsIGFuZCBpbW1lZGlhdGVseSBkZWxldGUgdGhpcyBt
ZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMgZnJvbSB5b3VyIHN5c3RlbS4gUGxlYXNlIGJlIG5v
dGVkIHRoYXQgYW55IHVuYXV0aG9yaXplZCB1c2UsIGRpc3NlbWluYXRpb24sIGRpc3RyaWJ1dGlv
biBvciBjb3B5aW5nIG9mIHRoaXMgZW1haWwgaXMgc3RyaWN0bHkgcHJvaGliaXRlZC4NCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fDQoNCkdlbmVzeXMgTG9naWMgd2lsbCBwYXJ0aWNp
cGF0ZSBpbiBDRVMgMjAyNyAoSmFudWFyeSA2LTksIDIwMjcpLiBWaXNpdCBvdXIgYm9vdGggYXQg
MzYxMjMgaW4gdGhlIFNvdXRoIEhhbGwgMiwgTGFzIFZlZ2FzLg0KX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18NCg==
