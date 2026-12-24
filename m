Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798077809;
	b=InMaveg1bWXEbHAxe03+v5DDJmUDf3KXqEa/SVhpbUt9IoC9JhYNCruvKCwFgl5GiNwH
	 p0Bi+2/l2uCzzvV+1+N8cDdrNcRkLA+3x4MfqNrGhx8Yyplw7ougF7tjn/NGneB5B3Uq3
	 CaboGownDOomROCHsHoEF2iODx1IDTq9SIxhbaHMiq8HnFGxHo4X9xA1xM5mxLOklqLBI
	 wCIBuiiJ/LPr6gjrde/bdlt91Oh38lTUQ/HbfMvMBpVMQQNcJI3eB8XE5Ix+s2TLmdvVS
	 7TtWHg7RKzOnhBbZlUVu4MuuhtwtZeyasEl6X6cZLmaKGz16hsfZB8VRPlj+VROKfTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077809;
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
	bh=UZYqb3hlnebcZiKoTcCoKsFdBppWlZ1du6erXCQp2LU=;
	b=QY8je0r43ohaU5Mi0t+MZ6dM9iVC98IAVqj/wN3ayuFUQWy7Xs4ixNr/WANAAB1KoJTr
	 dMaUPvZUEFvEP8ey4aM0jlgaQr3SchAZkB2Ppshh9VcTzB1h5gCAW2uINfmArzyNVsRdX
	 5N1QZOKz+eBWoBPazmLepJZcPjxs4oU/wE7J7vOa636XsNpa0zVbUYmoXIWXWLc4RUefq
	 0Tb9gj+0aYIzoKeHYauw/z+pH0PcmbeKEBgzeiROQgvbSuTaUc26/Cc6r3sKbop5KXgrv
	 +RlBfsgUiscBj6Kp8EfdHlkMaI+7vFoUwY3Nls70ezTimv9dScVUFb9NlPgj5GEO3Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=genesyslogic.com.tw;
	spf=pass smtp.mailfrom=genesyslogic.com.tw;
	dkim=pass header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=l0ccjWue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.129
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022129.outbound.protection.outlook.com [40.107.75.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCBE606A333;
	Thu, 24 Dec 2026 02:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCBE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=genesyslogic.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=genesyslogic.com.tw header.i=@genesyslogic.com.tw header.a=rsa-sha256 header.s=selector2 header.b=l0ccjWue
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mIuJkiT8A4d0RoDUfri6Yc31dsmxmP6wz8Rsob9NhtLNP//qRing4bdvpp0oI+IB5sX/tt+IEPqnPNgW1s6uAoTt8ueb1HCg9we+A6SH7LJ/L6CS5rcMI3Ll/k3qWJpQUPHZYqBrlyc3LXb1OYaGyY9vkDOKWyqY+wwMVcwnsbR0gN41CuuFf0IOUN/D5fJ2zsfg5Al124hzKsq/hf3rPM9LOKmPLQpw4eplQX3K38YtuAQ+fRCu4pe92Qrlwjblx7lnJDsNxWN3V27roRgjKEc1epiRvJs32Ymnon2xz3iglNEJDtrvbVkgJzzUA8x6g7l2biG49K09Z+IyRJPIqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UZYqb3hlnebcZiKoTcCoKsFdBppWlZ1du6erXCQp2LU=;
 b=Xa36T38S6CpIXonukMag3+BSQXcHgjrZniu/IVuI43rDuk6wERxoiDvWKpIdBgsek/HQeSXtFbFPIslJjzZQ2Pk81xHkw7q6YdLEAqn2/kQrvlET9Ep91Nq152Aohme6HBmHf/8v+IpmdxQTmoho/+mYEQkJw0w7sOEzGQE6iUhpAs/GbBX+40ozCwfV6NpTYG6bH+/F2A68e+EV4YVH5k2m1x1KXPS/GylkrVj+NCserJE5YNeKeLBInwTc9eahLIOjK4D8mnRBgMqPElfd4pd7DJgnLxGUCQz1RY8KdNvQ4xnj/geTHW587e58+yILf3eZRR7Gv3iTOp3HgFGveQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=genesyslogic.com.tw; dmarc=pass action=none
 header.from=genesyslogic.com.tw; dkim=pass header.d=genesyslogic.com.tw;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=genesyslogic.com.tw;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UZYqb3hlnebcZiKoTcCoKsFdBppWlZ1du6erXCQp2LU=;
 b=l0ccjWuemClVs425ryW6v0uy7VVgkKpwWCzwtVvUr9BVl8QG4XMc9XaTEZS8o0DcdgzaL/jS+U8RDo6yxE+DsBuXUxFPthdvXLoVlSPxv+eE9nhs/YDyHJCEAgi4oVGI9CGneaRfy5eZ+VZnpKgSpKKKmvPD+yLru/MpbhW1BvZEJkxPXGcsldSElVd1XXIKb+wE5Pv54xTOVpTTainLpH0oJqMjpQiuWrKmVCtvXhDAQA/1nfx2A16ilCXuSvudzMX7/Gd8wqRjAArYfQAEKPCugXpu3qa+TsmnVT1I8RkQOf4K5D64Yx1mjKkAlQ76PHJFWb4WOqVnezB7vIo0TQ==
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 (2603:1096:400:1c0::6) by TYNPR01MB8112.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Thu, 24 Dec 2026 02:03:21 +0000
Received: from TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272]) by TYZPR01MB4260.apcprd01.prod.exchangelabs.com
 ([fe80::7c4:a145:8415:c272%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 02:03:21 +0000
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
 AQHdgWZbxeZO61pux0KQpGc1vaRj0LdJQxHAgAMrrQCABHdSkIAAHLCAgAHW9PCAAUpAAIAXbl7A
Date: Thu, 24 Dec 2026 02:03:21 +0000
Message-ID:
 <TYZPR01MB4260ECA60B323AB785030D8BD726A@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com>
 <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCMzPm3WeEj5XVtK3q2fFdB3EU3=RC50423szfjWexieBw@mail.gmail.com>
In-Reply-To:
 <CAMdUbCMzPm3WeEj5XVtK3q2fFdB3EU3=RC50423szfjWexieBw@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=genesyslogic.com.tw;
x-ms-traffictypediagnostic: TYZPR01MB4260:EE_|TYNPR01MB8112:EE_
x-ms-publictraffictype: Email
client-request-id: f93ea80c-51ce-4e52-bb06-afdb21237721
request-id: daf64d43-44a9-4a57-3c28-08df616215dc
x-ms-office365-filtering-correlation-id: daf64d43-44a9-4a57-3c28-08df616215dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|261022075727099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|261021123027099003|261028144727099003|261102123227099003|261026121527099003|56012099006|38070700021|4143699003|5023799004|6133799003|22082099003|18002099003;
x-microsoft-antispam-message-info:
 JDz4NI/vGLV+IXwjR+ydfgnFOkhGocCPO43m4ujQ5lu+NUv3U3naD9d8MWZu5PGkT8RRMmAQcStDZThSGhINawVHeMuFElESHNPGxKj7RkhzYUwA8hlspiatfohxLNAAs3Yqf8rnpiNWAmCxPFbKp9dF5DkY0TyS/rM9kOimdAfU5LYUaof/msvhNl4XVEDllUlG3C73ttNPdhkeaeuVEe0UpvrVF50T5NCT5pxcHH65s7YS2YIDHn1ORY494r8C8dK6JbxODrich3f0w5Z1VFwYzPHq1xCd8HPNoo/x+la6eWvR2ryFXZGlsgqZQHp+6kYDlYzvtWnMOYcCLxgrUA/DHM6wwxuKa0HpFDMlO8jdJ7uVcPcxPqCWJsVm99iKIVBGqWn+CFTdPWDyuFoLACMDxSy0ofLvdiM7ptuIxt67NV+rDUJa12UmOmFYM/GmMIWDHyb9tRDPiJwr5wVn11SELE+jurzH3DzQjW5Vma2invqWoxiM9LHy+ZVQ7CvGAvbf4rzW9368THLo1exydrnX5fEC6glxkRkCiOBAm6gJ3i0U4bF30yLVG1jWbugACYNnCYGoeBj+NSG9uyVAsFyy7CBm/BiCKFPstunFpHNvDTNWQCVtkfTnKlmqgyuX4YKyahUuh21Dyz148FDJsUitUbGQmAoOIJi+q/dSzje3sCj4gt2CT/QmYZYf5MqSZHWJgeQ/GHFkrAilnmRRLS46aoP069MjG2bPM48Z1SU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261022075727099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026121527099003)(56012099006)(38070700021)(4143699003)(5023799004)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UVIzL21KYkdwQWJpK1J0SkIvTWJqRXc1dnROU0kzZ0dRbndpQ0ROTU1YR1hP?=
 =?utf-8?B?VkhEUDZZYm5nZGJBTFNyUXN5d0hXMHA0VHRleVIzSVdVWXFrOW5pS3Q1NkxN?=
 =?utf-8?B?dkswVmxuVzB3ZDVOYkVIZ0JXd1ZkU001YmhRRkkzSGUvSkZHeCtrSm5LZW9L?=
 =?utf-8?B?UnBseVBsRERNVDBRVkNSOERVSjRzVTQ1NTR2cHN1TXF3Wm5UQ1dhOE5Qa2NT?=
 =?utf-8?B?Mzd2K1NEUldlellvSSt0VTZTanR1MkkzN3I1YStEMTBVblVyVDFnWENzaHo1?=
 =?utf-8?B?cnduNnJjMkd5UEpGV01GdEo0dFJ4cFJvZFozZm9KenloRlVXdXo5N1NGa1N3?=
 =?utf-8?B?Nlp2cXJ3ZE56QmdhWHNtVnhSTXFXTFhkUjVBTTg0czQ0UXVNRGd5SGpBRFFr?=
 =?utf-8?B?T3VldEpZRWpaVmRQNDJKdGRzUGxDMzZjT0dERDUxMmh1WHZFQk13NUtvMTlq?=
 =?utf-8?B?WXBsYVRUNUxjOWJjVDRWUDJuSVF3Q2lYS2Y0RzMzUVdSeWpEQjhQaC9NQzZB?=
 =?utf-8?B?bmhnYnl5VnJVeEI3clE5Vjd3c3hUK3FhdFFNcnVCdFV2TllPcWxNaHNrWVpT?=
 =?utf-8?B?aVR1a2Y4ZHNSNFFYcHVWL0hhVlJPZm1wbDZWVGxmZzdXOUdhRUY0T0MwbExy?=
 =?utf-8?B?a3lxR3ZyQ1Q5R0duM2Z5OWptTlZJZnRUbUNMTDg0S3lHTXZLRXJsYUwrSVRO?=
 =?utf-8?B?SlozR2p4aGRTcVM5QjcvUWswZWZLRnZzdGtSQ2EvRHB5T2d0NGxLdDVMdzI1?=
 =?utf-8?B?Mk1Pa2Vlc0h2ZllHYTZ3S25TUVc2alBzWkpmV2lkbzBwZyttN2w5a3BQVUJL?=
 =?utf-8?B?TDcxMGgwMUZjUURhUWh3SHdKaVFmdGdET1JtRGMyb25jem93RU05QWg0bEw1?=
 =?utf-8?B?NGcrK01SR2hQRVFyL0NqQTA4eGFjcFFzQTYrODlLSWwwWm5HOHVqWWJ5U3BQ?=
 =?utf-8?B?cDlFanowTzBiUElQRGY0OXQ0WE5QRUp5bFdVL1I3ejVvRzBGR2V5am9TdU14?=
 =?utf-8?B?dWJNbmRXQzJIUHRWelJVL0VIYXcxYldsSnZ5dUFaYTRTTHNrTWlYbVMrcDBk?=
 =?utf-8?B?dldVKzRuM2tVMzJENWduVEJ1cWVaZllNVWhOUTBhY1VkSkNKL1IyVVVpMWtJ?=
 =?utf-8?B?cUo3b2hjWml1YlhndWtIZ1BHYUw5WmdBZFNLMWRsZXdOZ2xzVE4xUlFYYU16?=
 =?utf-8?B?cHBEYVFVMFRLVzg0SjNOcENubzBLbjV4c3JYWkV4K1RLOUxHZkFHWVZ3dnI1?=
 =?utf-8?B?bUNzSkRwc2VBSHpzbndoK2dwNXE1Q05hUkJqQ3RhNmszUXFjb3dSSEtSMXZ4?=
 =?utf-8?B?Ti9uYnU5b3VkOEdDTUorTzZieDJndEpRMnowbi9IdWIvMFVpUTUzZjVoQi8z?=
 =?utf-8?B?KzM0Qy9zM04wbWV5VUhLWHNxb0ozRCt2NUFnL1RUSlA2b2ZqWkt5YWEvWDVp?=
 =?utf-8?B?Z2x1RUdXeENYcHlYbldvYzcwSWZ0MERFOXVHQ1hET3VLZHZkYkNBemNodjFt?=
 =?utf-8?B?NTNYNWVXTVJCSlBna2llYk1GZUhDanViQi92TS9nVHJOV3dnRUdicTJraXNi?=
 =?utf-8?B?cjZKWVExME5aQnpaZ3BoRlovZForYmhPcXFsNm1jRDBHaFU1Z3NvTnphQmdB?=
 =?utf-8?B?NkxHNFN5VXkveFY2Q3dkRGVuOTJ2bzRiU3QvbW8vNnVLSE5PNlhOZjRQQTJl?=
 =?utf-8?B?czJhZnN3YlFoRzhtRStNS25OZkdGYTN3ckZpcXhBZE1pTlpERGxmNWViZUhJ?=
 =?utf-8?B?bmpKWm04RzdVMGczTnZQK1FTUWQ1YnpwY3J4TG9xTXNNbEZTQUlEMEpzQnRa?=
 =?utf-8?B?V3hQTVZPVFhZR1dDN2U4bytoOVIwaGllU2JJT25MZ281d3NHSkE0WTlnR1VI?=
 =?utf-8?B?eGxncFF2bEhoMEYrNHY5WVNFbXN4UmZUTVNtZS83TUNMV3ltT085bmFvR2tz?=
 =?utf-8?B?b3Z5WGlCb2hXbTRjekgwY1l6VjVGZUR0dXZlM0xXeHRld2lraUtXNGs3aCtM?=
 =?utf-8?B?Y1dEZ2J6TkZTQzg2clhjVUlhMWJhRmRnaWdWWlNTQzY2elZnSXlZSDd5dDhE?=
 =?utf-8?B?WnRSbUJuTG9nY0o0eXNuN0ljQVRZWWFpK05aYjduRkk4c0tsOFZ6K0Y0Z3Bo?=
 =?utf-8?B?RHJNS1hYbXNPOHNIMnZaOWt6bGE2MVRGUXg3M2FFNmx4VW5PRUl4ZURUVzh5?=
 =?utf-8?B?dVMvNG8veXJpNllJUENra2ZPYUFWMkYyU0ovbWx5WnQveUNnMGJzYTZ4Sndl?=
 =?utf-8?B?bVo0R2w2Yy8xejFzZDZJZ2ZDRDk5QlptVUJ6SmFGSE5GaEFSTXczQWltdTZU?=
 =?utf-8?B?ZmpCMktlZktpS1RmaUluMzZNTWpVdHFNcVphZHlyZEFEZGYrOXJMN0E0RkY1?=
 =?utf-8?Q?CfGhat8i96bTkNoI=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: daf64d43-44a9-4a57-3c28-08df616215dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 02:03:21.0974
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e753840-bf6b-40a1-9645-185818deeb52
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vWq8VPV8/+5xuUaprJmgTZxXfIflRAseZ8lPRiTPOZ2860pI3S167JU8MNyNPicrVRKyyzSNZktONusco38Wdw15TIyKfckjS2cuD6Gx8RU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR01MB8112

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEF0aGlyYSBQYWxsaXByYXRo
IDxwYWxsaXByYXRoQGNocm9taXVtLm9yZz4NCj4gU2VudDogV2VkbmVzZGF5LCBEZWNlbWJlciA5
LCAyMDI2IDEyOjEyIFBNDQo+IFRvOiBCZW5DaHVhbmdb6I6K5pm66YePXSA8QmVuLkNodWFuZ0Bn
ZW5lc3lzbG9naWMuY29tLnR3Pg0KPiBDYzogQWRyaWFuIEh1bnRlciA8YWRyaWFuLmh1bnRlckBp
bnRlbC5jb20+OyBTZWFuSFlDaGVuW+mZs+Wuo+S7sF0gPFNlYW5IWS5DaGVuQGdlbmVzeXNsb2dp
Yy5jb20udHc+Ow0KPiBsaW51eC1tbWNAdmdlci5rZXJuZWwub3JnOyBTdmVuIHZhbiBBc2hicm9v
ayA8c3ZlbnZhQGNocm9taXVtLm9yZz47IFRvbWFzeiBGaWdhIDx0ZmlnYUBjaHJvbWl1bS5vcmc+
Ow0KPiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBzdGFibGVAdmdlci5rZXJuZWwub3Jn
OyBTZXRoIENvdWx0ZXIgPHNldGguY291bHRlcjVAZ21haWwuY29tPjsgdWxmaEBrZXJuZWwub3Jn
DQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjJdIG1tYzogc2RoY2ktcGNpLWdsaTogR0w5NzYzRTog
Rml4IExQTSBvcmRlcmluZyBhbmQgcmVzdG9yZSBodyBzZXR0aW5ncyBvbiByZXN1bWUNCj4NCj4g
SGkgQmVuLA0KPg0KPiBUaGFua3MgZm9yIGNvbmZpcm1pbmcgdGhlIDB4ODg4IGJlaGF2aW9yIGFu
ZCBmb3IgYmVpbmcgb2theSB3aXRoIGhhbmRsaW5nDQo+IGl0IGluIGEgc2VwYXJhdGUgZm9sbG93
LXVwIHBhdGNoIQ0KPg0KPiBPbiBUdWUsIERlYyA4LCAyMDI2IGF0IDM6MjggUE0gQmVuQ2h1YW5n
W+iOiuaZuumHj10NCj4gPEJlbi5DaHVhbmdAZ2VuZXN5c2xvZ2ljLmNvbS50dz4gd3JvdGU6DQo+
ID4gSSBoYXZlbid0IG5vdGljZWQgYW55IG9idmlvdXMgaXNzdWVzIHdpdGggdGhlIHYyIGNoYW5n
ZXMuDQo+ID4gQ291bGQgeW91IGFsc28gY29uZmlybSB3aGV0aGVyIHRoZSBQQ0llIGNvbmZpZ3Vy
YXRpb24NCj4gPiBzcGFjZSBoYXMgYmVlbiB2ZXJpZmllZCB0byBiZSBwcm9wZXJseSByZXN0b3Jl
ZCBhZnRlcg0KPiA+IEQzY29sZCByZXN1bWU/DQo+DQo+IE9uIGJvdGggc3lzdGVtIHJlc3VtZSAo
cGNpX3BtX3Jlc3VtZV9ub2lycSgpKSBhbmQgcnVudGltZSByZXN1bWUNCj4gKHBjaV9wbV9ydW50
aW1lX3Jlc3VtZSgpKSwgdGhlIFBDSSBjb3JlIHJ1bnMgcGNpX3BtX2RlZmF1bHRfcmVzdW1lX2Vh
cmx5KCkNCj4gLT4gcGNpX3Jlc3RvcmVfc3RhdGUoKSB0byByZXN0b3JlIHN0YW5kYXJkIFBDSS9Q
Q0llIGNvbmZpZyBzcGFjZSAoQkFScywNCj4gUENJX0NPTU1BTkQsIFBDSWUgY2FwYWJpbGl0eSwg
TVNJLCBldGMuKSBiZWZvcmUgZ2w5NzYzZV9yZXN1bWUoKSBvcg0KPiBnbDk3NjNlX3J1bnRpbWVf
cmVzdW1lKCkgaXMgaW52b2tlZC4gT3VyIHBhdGNoIHRoZW4gcmVzdG9yZXMgdGhlIEdMOTc2M0UN
Cj4gdmVuZG9yIGNvbmZpZyByZWdpc3RlcnMgKEFYSV9SRVEsIEhTNDAwX1NMT1csIEwxRExZLCBI
UzQwMF9SWERMWSkgYW5kIHRoZQ0KPiBBRVIgcmVwbGF5LXRpbWVyLXRpbWVvdXQgbWFzayB2aWEg
Z2w5NzYzZV9od19zZXR0aW5nKCkgcmlnaHQgYWZ0ZXINCj4gZGlzYWJsaW5nIExQTSBuZWdvdGlh
dGlvbi4NCj4NCj4gT24gaGFyZHdhcmUgKGJyeWEvdGFuaWtzIENocm9tZWJvb2sgd2l0aCBkM2Nv
bGRfYWxsb3dlZD0xKSwgSSB2ZXJpZmllZA0KPiBhY3Jvc3MgMTB4IHMyaWRsZSArIDMyIE1CIGRp
cmVjdCBJL08gY3ljbGVzIHRoYXQgUENJZSBjb25maWcgc3BhY2UsDQo+IDB4OGEwLCAweDhlMCwg
YW5kIHRoZSBBRVIgcmVwbGF5LXRpbWVyLXRpbWVvdXQgbWFzayByZW1haW4gaW50YWN0IHdpdGgN
Cj4gemVybyBJL08gZXJyb3JzLiBUbyBiZSBjb21wbGV0ZWx5IHRyYW5zcGFyZW50LCBvdXIgYnJ5
YS90YW5pa3MgdGVzdCB1bml0DQo+IHR5cGljYWxseSBzdGF5cyBpbiBEM2hvdCBkdXJpbmcgczJp
ZGxlIHJhdGhlciB0aGFuIGN1dHRpbmcgVmNjIGluIHRoZSBsYWIsDQo+IHNvIHdoaWxlIHN0YW5k
YXJkIHMyaWRsZSBhbmQgcnVudGltZSBEM2hvdCB3ZXJlIHRlc3RlZCBkaXJlY3RseSBvbg0KPiBo
YXJkd2FyZSwgdGhlIGZ1bGwgVmNjLW9mZiBEM2NvbGQgcmVzdG9yZSBwYXRoIGlzIHZlcmlmaWVk
IGJ5IGluc3BlY3RpbmcNCj4gdGhlIFBDSSBjb3JlICsgZHJpdmVyIHJlc3VtZSBzZXF1ZW5jZSBh
Ym92ZS4NCj4NCj4gQmVzdCByZWdhcmRzLA0KPiBBdGhpcmENCg0KSGkgQXRoaXJhLA0KDQpUaGFu
a3MgZm9yIHRoZSBkZXRhaWxlZCBleHBsYW5hdGlvbiBhbmQgZm9yIGNsYXJpZnlpbmcNCnRoZSBE
M2NvbGQgdGVzdGluZyBzY29wZS4NCg0KSSBoYXZlIG5vIGZ1cnRoZXIgY29tbWVudHMgb24gdGhl
IHYyIGNoYW5nZXMuDQoNCkJlc3QgcmVnYXJkcywNCkJlbiBDaHVhbmcNCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fDQoNCkdlbmVzeXMgTG9naWMgRW1haWwgQ29uZmlkZW50aWFsaXR5
IE5vdGljZToNClRoaXMgbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRzIG1heSBjb250YWluIGluZm9y
bWF0aW9uIHRoYXQgaXMgY29uZmlkZW50aWFsLCBwcm9wcmlldGFyeSwgcHJpdmlsZWdlZCBvciBv
dGhlcndpc2UgcHJvdGVjdGVkIGJ5IGxhdy4gVGhlIG1haWwgaXMgaW50ZW5kZWQgc29sZWx5IGZv
ciB0aGUgbmFtZWQgYWRkcmVzc2VlIChvciBhIHBlcnNvbiByZXNwb25zaWJsZSBmb3IgZGVsaXZl
cmluZyBpdCB0byB0aGUgYWRkcmVzc2VlKS4gSWYgeW91IGFyZSBub3QgdGhlIGludGVuZGVkIHJl
Y2lwaWVudCBvZiB0aGlzIG1haWwsIHlvdSBhcmUgbm90IGF1dGhvcml6ZWQgdG8gcmVhZCwgcHJp
bnQsIGNvcHkgb3IgZGlzc2VtaW5hdGUgdGhpcyBtYWlsLg0KDQpJZiB5b3UgaGF2ZSByZWNlaXZl
ZCB0aGlzIGVtYWlsIGluIGVycm9yLCBwbGVhc2Ugbm90aWZ5IHVzIGltbWVkaWF0ZWx5IGJ5IHJl
cGx5IGVtYWlsIGFuZCBpbW1lZGlhdGVseSBkZWxldGUgdGhpcyBtZXNzYWdlIGFuZCBhbnkgYXR0
YWNobWVudHMgZnJvbSB5b3VyIHN5c3RlbS4gUGxlYXNlIGJlIG5vdGVkIHRoYXQgYW55IHVuYXV0
aG9yaXplZCB1c2UsIGRpc3NlbWluYXRpb24sIGRpc3RyaWJ1dGlvbiBvciBjb3B5aW5nIG9mIHRo
aXMgZW1haWwgaXMgc3RyaWN0bHkgcHJvaGliaXRlZC4NCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fDQoNCkdlbmVzeXMgTG9naWMgd2lsbCBwYXJ0aWNpcGF0ZSBpbiBDRVMgMjAyNyAo
SmFudWFyeSA2LTksIDIwMjcpLiBWaXNpdCBvdXIgYm9vdGggYXQgMzYxMjMgaW4gdGhlIFNvdXRo
IEhhbGwgMiwgTGFzIFZlZ2FzLg0KX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18NCg==
