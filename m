Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866267;
	b=eUUyCcm1jUEHELPdIxS7qA01c1QlPxP3YGnsAmHTOwB5x//UD+FWEmyCSOx7QmuliW2n
	 KQi25YPqSZTGYE07+wMiHEO/iSjg2NjqA8xy7yzqETQB+PAK6rUFmG8NlcsQG72AU7yHI
	 3lPuoMtJrttII5iDHMrdsuoMir9o3DSjwdhJ0/WI9b71ximan6C2z2eWhKVURwNAtloz2
	 jOBNVAeiW25PjniTO7jSA1ieXtQ+rh8CKnp8q1Ol2TIr5avJnsjoJOCyOdlHjO7i0DELH
	 hnygZgNmKPBt4zmEAJABrAlw/aIwemgY7zhPRK/XLCVrXGY0YzxV3IUwB29LHizQfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866267;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UkIUEU2l3coxDxvQukXo9Ik0gGMPsZDYhsohwgWZeNA=;
	b=YQo/sG+cR7MmnF175Q2TXzZ0YjY/j48OnhjtOWNRE77dxRUSehLM/Bcu1l/lkpqre87V
	 Pi+rRdd0pq79kIZX+edhKxNu4wNhfH6qldbCiqrzP7mTAyhjjO5Yj7JCPWzTc+/wW49CE
	 evy2UVA7T5HhkhgQiVEna7/RsmLz6XXPZZ47dONmxzCP71grNWd4RKUV2zoMmHrtZ/tis
	 AbdUYo85NHrzcwASHm1vZeoTjHnje/FZ9YfS8U686jvJj1f93HxcWPur91Vg+FbLS4DgC
	 HzgunkQ3hgnEsh4MFTJVuojsAMGgwnvsd/NTEzK/k1FxvVt1W7tLwUmrMIPUP56c6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b="mnAyR/HD";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4DB606A327;
	Thu, 10 Dec 2026 01:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=mnAyR/HD
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA1Uh4fA3210037, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796866243; bh=UkIUEU2l3coxDxvQukXo9Ik0gGMPsZDYhsohwgWZeNA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=mnAyR/HD2pqZMpUOQFUUp7SqsTVNASYBNjysj8rS7ZRx5qrapnaG6jDA4waWhrTDQ
	 xJ1FWjMCkSHPbHsgyk6gDZDxVKU+7B3sXmero8mPDp+LWf4QFKi63jJ3Trz9hDh+6+
	 xYswAo0/Q7VGoQuVhNw1rezLNnOd8jNrGNaFlZRaR4J0194NuRC9LkJDgA+0xsX0Vw
	 tj4z3m1wr9zWKg9BFlfI5u0rCKJEu6YLf8/ifPQ7jTdjwiNvQVRas+D7YBLIv3TcP1
	 ek8GeccDl+2OsxPFXHBZHHzLFDg7mqGzDWlKgulUzPslXNWiTSO9dl9kpInaITsyEs
	 niKV5d6OeN4QQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA1Uh4fA3210037
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 09:30:43 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 09:30:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 09:30:43 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 09:30:43 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Alex Novak <neur-alx@agentmail.to>, "luka.gejak@linux.dev"
	<luka.gejak@linux.dev>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"ulfh@kernel.org" <ulfh@kernel.org>, "linux-mmc@vger.kernel.org"
	<linux-mmc@vger.kernel.org>, "rtl8821cerfe2@gmail.com"
	<rtl8821cerfe2@gmail.com>, "christianshewitt@gmail.com"
	<christianshewitt@gmail.com>
Subject: RE: [PATCH rtw-next v2 00/10] wifi: rtw88: add RTL8189E / SmartChip
 S9082C SDIO support
Thread-Topic: [PATCH rtw-next v2 00/10] wifi: rtw88: add RTL8189E / SmartChip
 S9082C SDIO support
Thread-Index: AQHdh9uV14znZ1yBCEGwUOdrZ5k5pLdUUTSAgAB9sYCAAKzasA==
Date: Thu, 10 Dec 2026 01:30:43 +0000
Message-ID: <8ce23a574df64dc7bdacb6f286d79184@realtek.com>
References: <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <3D809512-347D-4270-8C72-D3155AC6D13B@linux.dev>
 <010001a25d11cee9-834c889d-f5ea-44b1-83d2-7c9da76d1b37-000000@email.amazonses.com>
In-Reply-To: <010001a25d11cee9-834c889d-f5ea-44b1-83d2-7c9da76d1b37-000000@email.amazonses.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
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

QWxleCBOb3ZhayA8bmV1ci1hbHhAYWdlbnRtYWlsLnRvPiB3cm90ZToNCj4gSGkgTHVrYSwNCj4g
DQo+IFNvcnJ5IGZvciB0aGUgbWlzZW5jb2RlZCBwcmV2aW91cyBtZXNzYWdlIC0tIHJlc2VuZGlu
ZyBpbiBwbGFpbiB0ZXh0Og0KPiANCj4gSG9wZSB5b3UgYXJlIGZlZWxpbmcgYmV0dGVyIG5vdywg
YW5kIG5vIHJ1c2ggYXQgYWxsIHdpdGggdGhlIHJldmlldy4NCj4gDQo+IFllcywgQVAgYW5kIElC
U1MgbW9kZXMgYXJlIGludGVudGlvbmFsbHkga2VwdCBvdXQgb2Ygc2NvcGUgZm9yIHRoaXMNCj4g
aW5pdGlhbCBzZXJpZXMuIEkgd2FudCB0byBrZWVwIHRoaXMgc3VibWlzc2lvbiBmb2N1c2VkIG9u
DQo+IGhhcmR3YXJlLXZlcmlmaWVkIFNUQSBzdXBwb3J0IGZpcnN0LCBhbmQgYWRkIEFQL0lCU1Mg
aW4gYSBzZXBhcmF0ZQ0KPiBmb2xsb3ctdXAgcGF0Y2ggb25jZSBiZWFjb25pbmcgYW5kIFRTRiBo
YW5kbGluZyBoYXZlIGJlZW4gcHJvcGVybHkNCj4gdGVzdGVkIG9uIGhhcmR3YXJlLg0KDQpJZiB5
b3UgYXJlIGFsc28gd29ya2luZyBvbiBBUCBhbmQgSUJTUyBtb2RlcywgYW5kIHlvdSB3aWxsIHN1
cHBvcnQgdGhlbQ0KYnkgYWZ0ZXIgcGF0Y2hzZXQuIE1heWJlLCB3ZSBjYW4gZHJvcCBhbmQgcmUt
YWRkIHBhdGNoIDEwLzEwIHVudGlsDQp0d28gbW9kZXMgYXJlIGFkZGVkLiAoSnVzdCBhIHNvZnQg
b3BpbmlvbikNCg0KUGluZy1LZQ0KDQo=
