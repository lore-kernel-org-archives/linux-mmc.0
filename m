Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263707;
	b=Sk+k4uUnDWQoJXvFap0T8tORXlb2ep/1YimZeCobSfRwyqmLKP6wJHpyrTuxpYAitVFj
	 T8/N8i1/dkKMzRlzKez4iMUELjdMsFO8fgd55ddtsjX7vrBwQKM/qxYsdsDfQbSCVZyPH
	 G97aDUI25xwBd5GIz70WiRxpRX96h6pfR63iFABkRA6Mu8rkxM9IJAKvzgH7hPW4RqGPf
	 0jRzNa0dMo9MnW51IstuZRR8jfSSxW1xnKDAX3MoOOaI8lzHKdbkBBm6IX63NNPXKGXWu
	 Hb/E418pav2qME+vXrqJineGMjBxxgLi26BJ481Yzbz/MMn1VZfm+GvxHYlBVpHFolw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263707;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=l0iB4f2ZudrlLUO4GtFN9AhmSt/bmBlP63My24t+IP4=;
	b=qbOQvRLJFEvgQTUal1dWqK/WeUIw8TRFod0Lsfsmu3BlFW6j6RlY7GtDyfW2hMZvURRs
	 94OMf+HGS34mAzT9rlaokfW/VB1IWFJq1SI2RMiOPkKC6rUDS4rttGMV9VPLCuFPZeNu5
	 nTBtNQ0wk8/mAGD3aa/SU4KluLjKx6fWRuVnm7YO8vaQxSlMWkFZ0KTiMaPpD86T0a3Jr
	 /uNx12Wr/kL18ZuZuOGcnuuOZUSv8IhRfoR8EreWsdqFLrdzkABJSFu5UlCo4/HKoSp1k
	 Y2gGlHwjS6mtsWKVvpCCSgiwAwrlOKwseI901ESeqe4GARGEsn3nWhztwl3KV/zz1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jKdNF+wx;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F03A606A32D;
	Thu,  3 Dec 2026 02:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F03A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jKdNF+wx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796263700; bh=l0iB4f2ZudrlLUO4GtFN9AhmSt/bmBlP63My24t+IP4=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=jKdNF+wxmsrUF/9CSA3hB61WO2/4dgO3seEAgdN1KeyYnZiHn4XU1wFQ0Z0USu8ZJ
	 h9QN+zuhDI7VrC2jtpyIJu48/eUCyBQUM06MW0whOFTTEFpVhlO5AASbsFYt7BW/1o
	 PflzwaDY0iYrr1A6gHF8cXN3mkQyown4DDfUhOYI=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-XMAILINFO: Mu+Hfrw4jSMCskG3LciT+tEvOqKSFt3hMD/53FsOydrYS1mobHmaQB82SedfTZ
	 xeDI65aODkvZcRHa/enT1Zhin2gSuH5h+7siTsIUyS5NdINkp9XaaBpYkXbNjIxxiFmJ5MPPrHJqI
	 RE6OhkeedvDH5lMIr/0ZG9ojCm/IksqKshZYtjFmuN/E1j6BhAbeM+SdBn7ATWdBr7DG/MskaFQLA
	 THOBeAuVu59JFpH/V4hrI41E3SybTL2iG8SD3VSodmRTE7XJCiyirrg6V3rwWs++TFFQhTMm8vcOM
	 gkEm3Ir2P11M8xN1I+SegM8Swa2EKbFuKysv6MnSSi7a1kmCLP7+PJKobiWZ0zjqGjES6QWIOZ1LF
	 nS1NldTi4Tq1QtDkjZYNrelIQgFz9cC8VZ6fMsgdRL9mhx8xxy0K+V8tyfuNPBWhmc/QW29/778Z/
	 dlUYHQDyM0EHmQS6Em7rIO6/qFjv7xatwgTD+hMX/JDxa2UgQR9i20mncJhQ19Ghn9CENsOpZbgVs
	 lnmuGqPcRYnItxCK6fya+/LameZv6gQ36qdyZkjUabUxb/nHRuGpmhvIW0zYjyPR/WM1MgDJQNB5v
	 5XcKtEC5s7zmPFhDFqLAWhzcoPtRVqjBdcf1kB7mKMoXRtrd5B6kXPUAY8iofju5pOK/3E+/Qa2wF
	 DtKEFJuVLp9lZe9OPcg1ky29hGrhUu+/rGjPfCOoSa5SYoWIQpLd+KqUeLNWLDAmDPE0QU/xpPFZ6
	 cGcITghJWbREesctz+81hMBSjZEBfh+YJtLFoSEh0ypC0JLHIF7IRyXHiyPmX9idKuZILzy2KxtjW
	 weZXKDZrPABLwWwYsxD3IBcTbJzPjM45Tbje60Eshzy21J5CtvdB/Dylp8J9yRmEosBnVVZfHMdBT
	 OSTeElpRcAENTVOoqnexQoAFOud54zPcO4er1ytqyhrmGyETj1Mfp5rLpBcJ/68nG9N3+Bf8o8O23
	 /hjJCZWu/1gSBalbtNPkzt0igWrl/p/TBGU/tDHlUgSbKuePvCgbbDODgDNdunSDF0nIsG7HyGrO2
	 p7fUluWsUGlMXeGk1ixYuR+oxzXQAokcCfY5EnudJ4wydzXEVd9NQyzF7pFL2nxo8c+fER3mQJlPG
	 Eyo=
From: "=?utf-8?B?Q3VuaGFvIEx1?=" <1579567540@qq.com>
To: "=?utf-8?B?Um9iIEhlcnJpbmc=?=" <robh@kernel.org>, "=?utf-8?B?TGludXMgV2FsbGVpag==?=" <linusw@kernel.org>
Cc: "=?utf-8?B?U3RlcGhlbiBCb3lk?=" <sboyd@kernel.org>, "=?utf-8?B?QnJpYW4gTWFzbmV5?=" <bmasney+clk@redhat.com>, "=?utf-8?B?SmVyb21lIEJydW5ldA==?=" <jbrunet+clk@baylibre.com>, "=?utf-8?B?S3J6eXN6dG9mIEtvemxvd3NraQ==?=" <krzk+dt@kernel.org>, "=?utf-8?B?Q29ub3IgRG9vbGV5?=" <conor+dt@kernel.org>, "=?utf-8?B?SGVpa28gU3R1ZWJuZXI=?=" <heiko@sntech.de>, "=?utf-8?B?UGhpbGlwcCBaYWJlbA==?=" <p.zabel@pengutronix.de>, "=?utf-8?B?RWxhaW5lIFpoYW5n?=" <zhangqing@rock-chips.com>, "=?utf-8?B?TGVlIEpvbmVz?=" <lee@kernel.org>, "=?utf-8?B?QmFydG9zeiBHb2xhc3pld3NraQ==?=" <brgl@kernel.org>, "=?utf-8?B?UmljaGFyZCBDb2NocmFu?=" <richardcochran@gmail.com>, "=?utf-8?B?VWxmIEhhbnNzb24=?=" <ulfh@kernel.org>, "=?utf-8?B?QW5kaSBTaHl0aQ==?=" <andi.shyti@kernel.org>, 
	"=?utf-8?B?R3JlZyBLcm9haC1IYXJ0bWFu?=" <gregkh@linuxfoundation.org>, "=?utf-8?B?SmlyaSBTbGFieQ==?=" <jirislaby@kernel.org>, "=?utf-8?B?SmlzaGVuZyBaaGFuZw==?=" <jszhang@kernel.org>, "=?utf-8?B?QW5kcmV3IEx1bm4=?=" <andrew+netdev@lunn.ch>, "=?utf-8?B?RGF2aWQgUy4gTWlsbGVy?=" <davem@davemloft.net>, "=?utf-8?B?RXJpYyBEdW1hemV0?=" <edumazet@kernel.org>, "=?utf-8?B?SmFrdWIgS2ljaW5za2k=?=" <kuba@kernel.org>, "=?utf-8?B?UGFvbG8gQWJlbmk=?=" <pabeni@redhat.com>, "=?utf-8?B?RGF2aWQgV3U=?=" <david.wu@rock-chips.com>, "=?utf-8?B?UmFmYWVsIEouIFd5c29ja2k=?=" <rafael@kernel.org>, "=?utf-8?B?RGFuaWVsIExlemNhbm8=?=" <daniel.lezcano@kernel.org>, "=?utf-8?B?WmhhbmcgUnVp?=" <rui.zhang@intel.com>, "=?utf-8?B?THVrYXN6IEx1YmE=?=" <lukasz.luba@arm.com>, 
	"=?utf-8?B?TWF4aW1lIENoZXZhbGxpZXI=?=" <maxime.chevallier@bootlin.com>, "=?utf-8?B?TWF4aW1lIENvcXVlbGlu?=" <mcoquelin.stm32@gmail.com>, "=?utf-8?B?QWxleGFuZHJlIFRvcmd1ZQ==?=" <alexandre.torgue@foss.st.com>, "=?utf-8?B?Vmlub2QgS291bA==?=" <vkoul@kernel.org>, "=?utf-8?B?TmVpbCBBcm1zdHJvbmc=?=" <neil.armstrong@linaro.org>, "=?utf-8?B?TWFuaXZhbm5hbiBTYWRoYXNpdmFt?=" <mani@kernel.org>, "=?utf-8?B?VGhpbmggTmd1eWVu?=" <Thinh.Nguyen@synopsys.com>, "=?utf-8?B?SmFlaG9vbiBDaHVuZw==?=" <jh80.chung@samsung.com>, "=?utf-8?B?U2hhd24gTGlu?=" <shawn.lin@rock-chips.com>, "=?utf-8?B?bGludXgtY2xr?=" <linux-clk@vger.kernel.org>, "=?utf-8?B?ZGV2aWNldHJlZQ==?=" <devicetree@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, 
	"=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?bWZk?=" <mfd@lists.linux.dev>, "=?utf-8?B?bGludXgtZ3Bpbw==?=" <linux-gpio@vger.kernel.org>, "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>, "=?utf-8?B?bGludXgtcG0=?=" <linux-pm@vger.kernel.org>, "=?utf-8?B?bGludXgtaTJj?=" <linux-i2c@vger.kernel.org>, "=?utf-8?B?bGludXgtc2VyaWFs?=" <linux-serial@vger.kernel.org>, "=?utf-8?B?bGludXgtbW1j?=" <linux-mmc@vger.kernel.org>, "=?utf-8?B?bGludXgtc3RtMzI=?=" <linux-stm32@st-md-mailman.stormreply.com>, "=?utf-8?B?bGludXgtcGh5?=" <linux-phy@lists.infradead.org>, "=?utf-8?B?bGludXgtdXNi?=" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH 08/27] pinctrl: rockchip: Add RK3572 support
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Thu, 3 Dec 2026 10:08:16 +0800
X-Priority: 3
Message-ID: <tencent_CFD1DAAFB52980E65FA63981748425801305@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com>
 <20261022-add-board-ok3572-c-v1-8-0b0fd85a31ee@qq.com>
	<20261202164130.GA3326332-robh@kernel.org>
In-Reply-To: <20261202164130.GA3326332-robh@kernel.org>
X-QQ-mid: xmsezb41-0t1796263696tlqvvevjc

SGksCgo+IE9uwqBUaHUswqBPY3TCoDIyLMKgMjAyNsKgYXTCoDEyOjExOjA1QU3CoCswODAw
LMKgQ3VuaGFvwqBMdcKgdmlhwqBCNMKgUmVsYXnCoHdyb3RlOgo+ID7CoEZyb206wqBDdW5o
YW/CoEx1wqA8MTU3OTU2NzU0MEBxcS5jb20+Cj4gPsKgCj4gPsKgU3VwcG9ydMKgUkszNTcy
wqBwaW5tdXgswqBiaWFzLMKgZHJpdmUtc3RyZW5ndGgswqBhbmTCoFNjaG1pdHTCoGNvbnRy
b2xzLgo+ID7CoEVuYWJsZcKgaW5wdXTCoGJ1ZmZlcnPCoGR1cmluZ8KgbXV4wqBjaGFuZ2Vz
wqBmb3LCoHRoZcKgUkdNSUnCoHJlY2VpdmXCoGNsb2Nrcy4KPiA+wqAKPiA+wqBTaWduZWQt
b2ZmLWJ5OsKgQ3VuaGFvwqBMdcKgPDE1Nzk1Njc1NDBAcXEuY29tPgo+ID7CoC0tLQo+ID7C
oMKgZHJpdmVycy9waW5jdHJsL3BpbmN0cmwtcm9ja2NoaXAuY8KgfMKgMjMwwqArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKystCj4gPsKgwqBkcml2ZXJzL3BpbmN0cmwv
cGluY3RybC1yb2NrY2hpcC5owqB8wqDCoMKgMcKgKwo+ID7CoMKgMsKgZmlsZXPCoGNoYW5n
ZWQswqAyMzDCoGluc2VydGlvbnMoKykswqAxwqBkZWxldGlvbigtKQo+IAo+IAo+ID7CoEBA
wqAtNDI5Niw2wqArNDUwMyw3wqBAQMKgc3RhdGljwqBjb25zdMKgc3RydWN0wqBwaW5jb25m
X29wc8Kgcm9ja2NoaXBfcGluY29uZl9vcHPCoD3CoHsKPiA+wqDCoAo+ID7CoMKgc3RhdGlj
wqBjb25zdMKgc3RydWN0wqBvZl9kZXZpY2VfaWTCoHJvY2tjaGlwX2JhbmtfbWF0Y2hbXcKg
PcKgewo+ID7CoMKgIHvCoC5jb21wYXRpYmxlwqA9wqAicm9ja2NoaXAsZ3Bpby1iYW5rIsKg
fSwKPiA+wqArIHvCoC5jb21wYXRpYmxlwqA9wqAicm9ja2NoaXAscmszNTcyLWdwaW8tYmFu
ayLCoH0sCj4KPiBUaGlzIG5vdyB3YXJucyBhcyB1bmRvY3VtZW50ZWQgaW4gbGludXgtbmV4
dCBiZWNhdXNlIHRoZSBHUElPIGJpbmRpbmcKPiBjaGFuZ2UgaGFzIG5vdCBiZWVuIHBpY2tl
ZCB1cC4KClNvcnJ5IGFib3V0IHRoYXQuIEknbGwgcmVzZW5kIHRoZSBSSzM1NzIgR1BJTyBi
aW5kaW5nIHBhdGNoIHJpZ2h0IGF3YXkuCgpCZXN0IHJlZ2FyZHMsCkN1bmhhbyBMdQo=

