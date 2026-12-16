Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797415730;
	b=CmEOkqlrPuxCABQR+b0kyj19ksNU5aX5RQYTWfeV+iLnyzqAHVBHU1U8dYhoM0Edklfw
	 pZYcGMhPQzFS4u5IdTIScrOvxv98qxU2wnPbk732k2PXk9JFymaQmGUfz/mZMJsP7P0MQ
	 4n6LkjSvHt8Q/z6uIedTGM5mbhAoJe6Bww/GzgnzeofHEpJEZFiD5F4+TH8MjprmIFXv9
	 DhyqHKfV952NqAC9KKGCbRm7cT8vO77bhtUEpkmoyAaG2QDIwj+F7Qxabx30UsPefJ1e+
	 0t/WFsabS5kMUz56FvwflK1q6JT+rxIIOT91JKsTuGVhQ+XDBsIOqYwhiNke6O/8cRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415730;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mgREUi1aA3bjHOd4OXHHUHe20SxVdxCjSIcpuTzywlE=;
	b=EHYFFYVELOBIS5+MO6+gI2/Yyl9mm+74QNRe54xGsPwUr16ZS17R4GqLyr/yAJZ5K5eA
	 EVgVTOJC5qEVV768hZChBXqIaMOK/oJ1RPQsURQkACGvN7uJ3aRddrlpxCWo6Gje5pJOl
	 skXwG5Ms6DbU8KuWfgSjkUvrsi79pCXboDDNFVXQXP97xNzYplJ8+/Js4mUTsWU36fLPY
	 wFpcXz608dJs2sPkNYj5RtaGEGvvZBKitQwAhby1m6H/Sam6V8Di4nUNABpf3nTGM9bKN
	 1sE56knsjJLvy0XopcjTaDdeBJSzZoa0KwAV8V0KauCXd13drLmIK708nVP2SIgxVFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.93
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021093.outbound.protection.outlook.com [52.101.70.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B144D606A31F;
	Wed, 16 Dec 2026 10:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B144D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QM1C2qYB4qNebY+0pDI2XiepTHZ6XCkAjGOpL6/uhc20PXFSyCABthsS09Zw80iWBS8IvRjGDW4WVc1bvOu1v7w/+Soc3+vwrTjQGsw9rue1NCcQsrf/8hJnmVPbLEbS8f3ZXFRbmvsUAM+/pa4ugiJdGDhjATXktj0RMttCcgp9cCU2Kliu1Rr4nHPo+fcyQ45XOSV5dp1HfGrcKUOIQmBXr2QdbfKKaIkej+1uqzMmxC0YmGwN0YPtTL6QVbm9YCX1yaFIPaB79R2MLYm477kyEwMWigJ3njHLkVcoaddJIn69Eb3t0jWSJhgu2nQhecxqM9gUWgQSHfqmuwkeUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mgREUi1aA3bjHOd4OXHHUHe20SxVdxCjSIcpuTzywlE=;
 b=uvOTaknbeFKfpev09cNM2aFCU/ngg2CIu8HD4/0WOssQsSt/I/sUymtOUD+jilnTJ2VHADyhVwz9kaorZF1yeTzbGV1YD5d0hZeZ1hIf+6GnWcF9B4UBmfLpYaU14kOYxan28NcfgXV7UrB0q0cL3s6wdZ59EtpRUGjMoqeZB4yt31EBSN/wvERbd/Zim3kg7/2RVMr69K2pssxnv7GhtDJx2YD1KL9x64bBF5KUHVGG01A8DeaXU3uxnEV0osF9AkydGivhbShI/MdAiLUuTXge3/y6kgqvDlSHlkkPzGvphB8687SUOI2VtL/kJvlTF03PeIVCLvvLZ4oDkUlEGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by VI0PR06MB9509.eurprd06.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 10:08:45 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 10:08:44 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Adrian Hunter
	<adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
CC: Pramod Gurav <pramod.gurav@linaro.org>, Georgi Djakov <djakov@kernel.org>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH] mmc: sdhci-msm: resume the controller before removing the
 host
Thread-Topic: [PATCH] mmc: sdhci-msm: resume the controller before removing
 the host
Thread-Index: AQHdjSf6XUARltMO5kSz89bGHjjTvLdfbkSAgAABeZI=
Date: Wed, 16 Dec 2026 10:08:44 +0000
Message-ID:
 <VE1PR06MB708617975F5A580A78118D77855E2@VE1PR06MB7086.eurprd06.prod.outlook.com>
References:
 <20261216-sdhci-msm-remove-rpm-v1-1-57d8069574a4@atlr-engineering.com>
 <74775cd2-27b7-4b3b-9dd8-29fc68911522@oss.qualcomm.com>
In-Reply-To: <74775cd2-27b7-4b3b-9dd8-29fc68911522@oss.qualcomm.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|VI0PR06MB9509:EE_
x-ms-publictraffictype: Email
client-request-id: 1fa6c9f1-9ad7-4232-8b48-b99962093abe
request-id: 95ff0c9c-1794-4e65-98d8-08df5b5c91ab
x-ms-office365-filtering-correlation-id: 95ff0c9c-1794-4e65-98d8-08df5b5c91ab
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|376014|23010399003|1800799024|366016|56012099006|4143699003|38070700021|22082099003|18002099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 Nm37wg4x0OWwPnbxNlTcQJlkRj5uTVUbKxOoadfyBSmvE5wD5QV3tAADMkHvKasPqkGbkgHpqzasm4iX1fzbws+b8fMXKnJgyakdGjf1HaRb4I7QGzILlyWkwn9yujGf8HK2giuStLawx3/ja80DFcdd986TQldqe4BvR+JQzA6qzkfmk2iaHJLbmuP96NkSvEp7+k6CW7hUrdBunNfLxHmRcaxtf+da4l6OvCg7umSLrdKXks+K9H8v20xEnfgnSyXESyR7zdBmVePxHUP7vP1nxjlYvSxzZNl5qEhjNoE8hhPffcMK2RC1HcU90Nrwc69ohUexKPL70Q99RNrlA3Z8/wxyuOknhDEI4AfZHRNTumYy//cBlIOpCInhEY2aSG3jJd2eBWzIDFSNFKWywigAmV5mvHHLQQZtPjWoEiJvLpj/SRy2ZIIJ3S5XiNsvtGQFYppQj9CiXNHSreOrVx8WNbHHjA1XNatCEWMTIWKW+jzwAVzwszTSLl4jDiJ/JU09JdDJar4ugZ0T8C505h7U1wUWybV/6W5jhEV2xrcqhGAoSaeqc3zwn/XNB3rTnd82R9vc67/gNf/K9jacCwwdXnn0ttEAmC+0e0ciyLrn8JYymHuhYxJA0PJkgapgF7YvbjGZO1kXEZYJH1SfgOarINge0em39lRXDJoIRo/QW32zGV2JPvGrGHsBadn4YB1VV9LAvN/D0jZ5r1xCE/m5SqKkERwGRAPhkc0QUNE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(23010399003)(1800799024)(366016)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?VHa5wXLc75d+m2bks69s+X2wOcR9t+JmsVX+Ljvg3Dm3EK+g6Yc67Ws/cg?=
 =?iso-8859-1?Q?BDJ4fGvcdF1fxjmQAPKFEBONHSBVtVqvvGg9ReTbQcO/qgMKHNSXFPy6pE?=
 =?iso-8859-1?Q?QkE2rj1M7RClZLa2hbKAoN0r6ALBMC5mtAWuB+PHwN2dOI35U1oCyaEZoW?=
 =?iso-8859-1?Q?JTQg6QbBODfdWpLPk5sHR+OjM122Jc0VJafGuvY/xAROGQqRoO8arZiFwy?=
 =?iso-8859-1?Q?qOhD3SN6pIdM5ZPCHy81vs2FsMhglodK4lXPpqlolAgVFj0So0aBN0MMGo?=
 =?iso-8859-1?Q?o/bN5myJK4qtfioPWjR/U8oWjQVQAbouWJjfl1Cb4CuUgEvqT+ybPLzlB/?=
 =?iso-8859-1?Q?IgcgbpRXmYdr0SKjIt3KJjeFP/uwU/f7ovpE5/yliFhVf3WLLuG/sYVnqx?=
 =?iso-8859-1?Q?j/jkP00YCw/tcOweK2ng1ZHbAWpy+rM9xxzQIAGdnA+TrgLXQzUkNeSJLH?=
 =?iso-8859-1?Q?EtBLCg1CtZXT6uT6JzY4vvh4K0fo5Ok/jNvjbyaYzX6RCf+70MJwz1dqZc?=
 =?iso-8859-1?Q?KoQQAFArrx23/YMoCIYGCBBsDM5GIDGE262Gs6ETwladbV7ftPB/KXWdS0?=
 =?iso-8859-1?Q?5fraeGxLcLzPqTzu3LcSMIAxP3c7u7fc4+2fSgWiJ5OdMe8RipUbteX/Ck?=
 =?iso-8859-1?Q?drC4dx9PJU7kFohSlmyFkDKUWpMueakQkr/hmQh4AQILCFUjOjfeKN5J5w?=
 =?iso-8859-1?Q?McKHnf8B33BzxUcTxMq7JFD8EW5tF9IHjlH/qu58ZU/qyrSZJXtV2K6Ucj?=
 =?iso-8859-1?Q?lvvM2/4jlEA8eQMfkKVrj5VNygZsGJd1+4uHao5tACAUVGpn1VHhXUPL8C?=
 =?iso-8859-1?Q?xISv+zq/WkRN1ab0K+pIhCGXl6OLEmkAOM5u8DjpRUPXpq7N3Q1eUs5gd4?=
 =?iso-8859-1?Q?hBCI2sClhq0xse15AliNLosahUhxjhH2U76S67C5eMzT73hZu8DW7qs+SW?=
 =?iso-8859-1?Q?2q/hujslnzgNTb6ez5jyr8PB+qUefq6GtY8ZBqDTtUghyWfad2jgKaeu5V?=
 =?iso-8859-1?Q?pEt56vESYfQptkVmiCe1WMsNdjPKM+QQyEJVjcvKwWC4BxBxibhMe2YVpU?=
 =?iso-8859-1?Q?jrRjRuew9J2fL/ZKMQWJWE6a8UhPAUPuu54bLRglH1sxclQ5AcD9iJjidq?=
 =?iso-8859-1?Q?xVPJL6vdFiqYbkfSQtooCsV4R9M5sHH34miofcj56jWtDa67l0doTb+OQs?=
 =?iso-8859-1?Q?UkzeKNPysmXViqI3Bufgd2lUehZ8Fcqoyf/NbopTyfJ5YSNa1fRDW6CIUn?=
 =?iso-8859-1?Q?VTD4r5AQQsQ6M5VHjOkuLzldnCUd7Kz5syCihMcOV72CG8rThNel25gTW4?=
 =?iso-8859-1?Q?ytVLtrRTBaT6PQXrgVR8qX3ufNH04jSNhDpBrt46lUvmKzA7fssv7B7/2F?=
 =?iso-8859-1?Q?0AHM5GFGXizH6wdLP04CqYDF8FyrJFWsRziRolM/OD1nIL1p+FuXYC80sx?=
 =?iso-8859-1?Q?343VWI9Exq/oDECZamwLJY5O7x9WpYWCG9CfSGukhObcxoh3UgKbtYJEpP?=
 =?iso-8859-1?Q?p9MqqMYe4O8+0160Re28L7L/7zHXPd37K+fDM7i6GjxTnZdZbzL2cxuupF?=
 =?iso-8859-1?Q?PLCTp4GtZkus9GayDEbSPVJKivoPOmWEgSLP/QvrN9s3gsXIGgy9NZVj3C?=
 =?iso-8859-1?Q?Vjaxi/jf+vuV7V6hifrwuzhd265tF1Xxz2WZDJHrqGunjXgmWWudUk64Sx?=
 =?iso-8859-1?Q?jx4fOSoGhvQlT9J7+T86ybbOy/CKqkggPVOUUxj5rKZ+dbMRIgPyP8d2Ue?=
 =?iso-8859-1?Q?YLv8GBgsfBLvqYcqwplIbczzLOPbaTlBpQC3CBCOPLRvFfcFi9X355Yu1y?=
 =?iso-8859-1?Q?QlweepEfhzdfIgyCRUS723um+sHOhQUKShr3rxfhv+YDS0YvY5MiqZFxLM?=
 =?iso-8859-1?Q?Z+?=
x-ms-exchange-antispam-messagedata-1:
 khfUT3fMm7DUTVWx/bEl+exnR6zSLo0SRiRA2G1Bn0qyk00ipanPQlBd
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 95ff0c9c-1794-4e65-98d8-08df5b5c91ab
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 10:08:44.8794
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OVfKLwpwfB0HgTNcqISPzhpN9oJ6i+0HhbkRcsnNuAVhZtzGvA5bY5u0/O7uyP/gBsDHeC7I2uJ42f3bPIV/Cfrv5/2Gd9uIVkHPjXDjJbw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR06MB9509

> This can fail, but if it does we're sort of dead in the water..=0A=
> we should at least skip the read if it does=0A=
=0A=
True,  in v2 a failed resume will count as a dead controller:=0A=
          ret =3D pm_runtime_get_sync(&pdev->dev);=0A=
          dead =3D ret < 0 ||=0A=
                 readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) =3D=3D 0xff=
ffffff;=0A=
=0A=
That skips the read and the reset in sdhci_remove_host(). The final=0A=
pm_runtime_put_noidle() stays balanced, because get_sync() takes the=0A=
reference even when it fails.=
