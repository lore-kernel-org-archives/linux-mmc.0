Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=12MK2pzblx/1oK60ug1GWanegFMZoppXA+u7uPyoCNp4l59LhiabVDY/6sAbJYwA38S9
	 GFT0n3+G9O/7YrM4ClpA7D6nXsM7pFDmTCUSIb36zXXI4QEIKJPZBiybyhtamCqgBhfFI
	 X9oUFa70orbzkCJ3vZCfqrMputdUOV6hkDSw+YyEdM+SacaZwK8plK8kflOUOizmjBlkD
	 klcCDeD0KIsLPuQsXfNRoR+DTkAhvuz9wA4JeOl/w28B0zPByvN4tKg7RCqvENBAQURNT
	 ppkeVc44gl7CtYXxrgNkcXnZMaqWH3OCdghxbGholusR+7QQdyeG5BVkutn5FSUsY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
	b=K6azLcqAqZK2heiHOa5VBXoB++kNrEt4/4HzMKNb87t2BtxGvba905p7+YooejXcqEHE
	 tbaEPUiwzBs5nw0ZrrsBobEhvxmGgVayhyubHcQK0B91UsN1ZWCV/mT+GPAAcyOV0WEDV
	 kSGdKJCft/2ixylN3D7OQntFEj/08NXooRyuubNuRVBbevgPiOJJWb8t/PPHLvYV2EQGJ
	 3Jtbj5jT4zhA19RvtxvQWDUaba/qMCxuTwD/Zi0iWIncAYnFfcqMgz//9kJ5UGaaNFmWZ
	 L+W8S5Qtoldm9IBxfolNi/odJY/8Edj/cHrWOI4b0sKN7Vt+k3T33xP/5/OcMX/g+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9F4606A31A
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hOr181q4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so93087575e9.3
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114379; x=1796719179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=hOr181q44NTknAfZGb/jOxQxIqj4tmvE8j2P+bRlrGMs13tRA0/5Ge65q+7hmsGwAf
         CQhxHBxyEc3SL1hMKXEL5wAwj2lfMs/CXrDrwf1sQgYaeg0Vuz4wNTAiK3DYhlWFtBCa
         EPUUYPnN9C28Rk51rChhqvGKlhId5pF71hZSXf59Nwe8B5lIJGBd5ZJae1deDWxWOoAV
         EyxXPQxT7nSBFuvPUrH4gXYvZTUtSRhmogE/iX+0I6fydc5XXKRnpyPYwL9o3LaIBDMc
         SSn19//WUD7ZJPfOHdDJX7bG1FgjBigHUtrgB/d8Agm5tJrn4w1ymhm2XKYaKzPt4kLO
         NoeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114379; x=1796719179;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ6/UamhgKl2Yb0cFKSEtEk6Yb5YxejsIVbbrV6J5tU=;
        b=mL/63VLjDcXBa7r8fJM7/UGlS5a723K4nBVVZC/WlTGePpDZti6UHOYixO83KRDTdI
         nJ2CAspA23qsNcJdbZE8T3muvddC6xCmaH3uIBbsbv7VXgP1VeDyQXtpQs/FFYLWJ/3L
         KBMk0Jd3gzlnQBCu7jagHHecbN+7vGfhKfXejh2WQxQMvVlqBG5QAxDWKGuXpqdGNL5g
         nYXX+6mFi6SK7Lqv5mCi+PUNP9JXPhf+Ir+zT7W/HiqvceoSdobSeD4fdEbjD5Sh1/S4
         bAfo3ENXbmNTMXT+kBWMrC8R/Iu0afro7b2vhA9LDRdBpdeNGeq3E4FGir/s1CsMnxsB
         1SMQ==
X-Forwarded-Encrypted: i=1; AL+hErGINWkz0m64rx3b00zGBuvrCek3stYIl9c7Bh/yCa9xQ4d/ZIoX+QAGZUgQiSFLHjxqytzIQ9ggZDc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OouRVNMnaOCrBkjN0ng2+LE+ctgbtNtHW33RdE1+xZqxkV281
	3iJUlk8fYd9mbtUHv3ubp7Lzz/8c5lQOU7+h5AMo/eupLYf4nAZx3lLkyqjtk9091iqLcpGAkIj
	SnHX2CR8=
X-Gm-Gg: AZFdTZdnA9eamUmjSMM73YXtp2pjgB5rQSU21fwvxaMj87gnrg3T6YqiGkk6ED/yZBp
	QYRxNZ0Dfi5odzcC/hgLjyBFh1W03bZnp2nGpJqJliL2ALtWPjWzjAaTXM0RfuHakot/DeqO9g8
	Yu01Nzoob+P386yhDziMWyua0nzwK68cHTNNLVVL/+W31vn6kMf7dlziowd7ZySPhq38ESeP56V
	UhX560XvGTwVFnf7Jys8ijPZ9gPeg2QtTJ78gfTGlEpp0Nitp8cBIvM21KFTobW6lOVdjKVB6ie
	tAmScVkK5SSrewMPE7EGEm+iswCR9Ak+jjMuOeioNoW7kZ/BdQWlVMB+DTJVM0yh64CT+4bOkOv
	SGOfD8GZH5TsV+KU2SVdRVfBhnN2DRDdFgodkiScpK4YOmlAjPnciVrJSCGsB6Gs1xlYDHJ2byR
	ghxTr1uDGajKaVvAq5NMspcc2jlDUt/A9C3ZgdwM4D8t9QGDGBXtvTxD/iWZSN1uJdxCeaTMBTh
	ktEwZkzi1IRSmBx7YeCN+f6FStLYRrM2aLa+hXhUwmhek8Qe1pHZODnys92wQciJqeU8P9ARWRD
	dYma9xre2QgKnR73Bs7c62QOyOb+7OxAgSeECKvv36EhQewMagzoaO/bRr2oSgSEXekEZBKc4f0
	Im7aElUQZp8UNbqDgUg3xxmbAvNhDLzsKDnuJPOpAig5k6tGvzJdNgBDBy4kH0s5ptxCQaoMvnd
	yiTYeMALcM/QUxva0mpRMZoXMp4/NZMUBkxAt6uAjx9z23LFMt7wQcx5kDEcSOcYGIy6g=
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr689370745e9.16.1796114378751;
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm960109315e9.1.2026.12.01.00.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:38 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 01 Dec 2026 09:39:00 +0100
Message-ID: <20261201083900.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261119-cyclic-shoplift-fde1709c7180@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Nov 19, 2026 at 06:01:25PM +0000, Conor Dooley wrote:
> Is this not missing several clocks and supplies?
> Datasheet I found online had multiple of both.

Hi Conor,

On the Orange Pi Zero I tested on, power and reset are already on the
parent mmc1 node (vmmc-supply and mmc-pwrseq-simple in
sun8i-h2-plus-orangepi-zero.dts) so the card can enumerate over SDIO,
the 24 MHz reference is an onboard crystal, and LPCLK uses the internal
RC oscillator.

I wasn't sure how SDIO bindings usually handle this — is it enough to
mention the parent MMC/pwrseq setup in the description (like
silabs,wfx.yaml does), or should the chip's supplies and clocks still be
described as optional properties on the child node?

Thanks,
Arthur
