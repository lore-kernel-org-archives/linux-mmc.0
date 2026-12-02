Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217786;
	b=WiF+8CXbkm6ngVuJEDjaFTCW2JsUISB9cszylAjnzN3FHaE+7IxOTJIFPHVEv2Vooem9
	 gL/t56kkt0hvzKdkmZjxkQlzKEGyepUtJVySc/TKnBAWseUDMHxsE/m8cRidTI5VuZuSR
	 aadfzLbDg5tmcmqqmsjn9Ql2gvvZ7hw8H5rK426JsRObcaBlDw5LYj0KaAZIdPBYy/yV9
	 cj0MPmQCuYW5dxzeE+EMEh0PK3H1GA9knoANmpkpnKCuVucdTzjjVz3pRgMjCMAqE1sST
	 QN88G0BpyQgR9fxe3H/aF/xJGkhxn5r2IOdg254gx134ZnwUOOfnR8rnduSjbiejeQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
	b=IqWBcm2zmOi1beH/K6IJNm8YDBTN+aW+yMXWO5xnd5ehGTwIfVTgFZsjRBQW7n2P+7xD
	 Lg7Wzcsaztdn3nCAYh8YLroz2tTcnGAK8BCrv7Gx2V+f8e6UVfZMkVAHGqvoRWYVOTEIK
	 PVS3Iz5Kn4zvck+H00BA7YxBdQHHfXpLqH9sK2nunTTYyP+Hg/Crw1OpHiFH30/wfcqxn
	 +rlsOZapctKwTOR/ga3eQ8Bi7XuldEyqkyE4Em4Mz7DivujHO2rE51J5xt5seN8q/I96G
	 ZnS2vFi4+5ANWEDd2xuUTO0OlGre4xL/dcLzmB6rm4+5aLiyavO9qXuKjahgXWz7kag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE9E606A327
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kOjXxovw
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso93558225e9.1
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 05:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796217784; x=1796822584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=kOjXxovwWbCanvTydbwsdTvo02v2urlt94p1wslx8Ie2ZjUGIarTESMOmYKE0xTni7
         R8xkF+k3AlHHDVE1Q7RCUa8av0/XPCZmJu+3ddMO428R5Egkbb+7lPxVzcBNoEoBb33p
         TwJXBDbTVSM5PitPlppLhyulFvb+PseW2bOfPDw+YcWFaWjq8F4bK7XlPSQR/M/VGAer
         c6iUTbA0bb98NtxHeh29r/y/elcAoDF4AwtIB4qh2UyZI/HCaNqeNixzBl2ureV9VntL
         IUsTVYda94zSddN/KNoAsFQ4w7mw3yGsUHZNOMZ9R8VEZcacRL1yqdQq+7R2GT+zKbOx
         T0mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217784; x=1796822584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLNJU/I8Y2lnwmASDfLbiKvXzaScf3fOoy7211o3qpY=;
        b=wf8JkkHMDZDNthb7wPEIOGkZFw0oNVTb//vd7jwG/HN4TZuhD0ttQkXbijN7pAE6zq
         2xPaSHYqlGysAi8HeMzefMILuABUPhww4Ulf4TBue9fR9Hp3Q8CtJbsOnPe8P6KtnO+J
         Sz950VOtFGiR0QJcGqtlu1EiwifAKNkAObWk2UHbAcXX7YgK9YnHV/J9f9/PoBtvU9o6
         Y5KUCfvp9QmB55BbjUHbrZr0B/lvZeVC784UqPicqrtgsts6FSyPkn30b6zATuSEu+Cq
         pBAdOKDYuDnbDvUZGOr3irVVo+lc0Dli8i+4yT3qL4GOTqH9Zx7wNXBCv5DbvgSNy62o
         Tpsg==
X-Forwarded-Encrypted: i=1; AL+hErFIZV/YtxtDmDp9/VZnp+Q4BqZWRpMha8Ub11/ubvE6ffebdggmKkqP08NWL+DrNCE0qDKKTriLRMs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5Q1sSWkEOqdAnYwOjs3aWow035zXNvlbv7bdBCgA2qR1YeY5r
	kJzBJwjdB9O93RbZw6bLA6MLy8/xMCBpqrEL2xpyjLgVfRQDj5Me/qnbos9gFlsNgSo=
X-Gm-Gg: AZFdTZeAGse0kYXJd3LAxGbgMrG3rOiryPpmYDm9v9HjtIX5baUhegNnHREfKfuut1d
	fUxMzsAEoNF1blw++Lr6wJ2a5dwCF635wUw1u6Tg1Nvt1lZb3GQlww/1jspl50Ci33gcAlqDcTL
	3ke4mY0VNScL9buyuiIV5rLKBx57Ctzv83/O9SQbtE5Q3QAUYhbGLUZVkMAsHEXpKLcbz4V6XMG
	fY9+HBfC5TZ8GkBENkwyFZlOsIrjVcYhWK2KkyH1Vc4qhSUsKihPiSa1Xzw4FgzHxvnRp0UieJ2
	Q0FVaH/7JQQe4LZe4XUUn1g0hc0s3n+uYmf6YpT9SjukmW+VZXZuvm80M+RkJD2yFzdKqs2VS/Q
	76TQSn3gkUxK7nzCe/o7QgmBIxk1/L41R0cwkuJ9f5jk5oNKffJG7ktfgOQZnw3jy7oUMyQZuMv
	lqke1H+CHAP4r4ouNoeVgYTYAJ8Tyzr0VUAF3N8pz+87fBv9hR2HGIBxmSaAd97tI/ZxdPnuRKN
	wzyRM5a0jYKKepfPfme1k1a6UZiny6qGg/TtFUglYbvD7TnsEO9oTJpnSAyt9MOYpRti0FP0r6z
	+jTlvVi4Ke1CE01K7ICSe+81voHCN11j21I1fDI3l83bYe4d5f73MllcD4IjmOYj7Hylsff360Z
	+8n9ggqrgd6Da8mxcSxX7vAVAqVDpJgtdrv0CzZ8OE9vPum/CTtDmzKCjWHIcgpL5H0ArRtjr6q
	X6ByYGYQSgDKuq2/Ip9dsrZ9he6UirBhkATnKqbwDvtyNSaNqVcSaRnF2AJUI/DEtPhw==
X-Received: by 2002:a05:600c:b8a:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bb88817772mr822192975e9.23.1796217783947;
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-147a-4cdd-576f-e487.ip6.access.telenet.be. [2a02:1810:b422:d400:147a:4cdd:576f:e487])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1145999725e9.14.2026.12.02.05.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:03 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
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
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed, 02 Dec 2026 14:22:55 +0100
Message-ID: <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202123225.45487-1-pmazzini@gmail.com>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
	<20261202123225.45487-1-pmazzini@gmail.com>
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

On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> The vendor firmware is what existing XR819 boards ship. My series
> "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> from Nov 2 runs it in station mode. Now that the open firmware has its
> own file names, could cw1200 also support the vendor firmware?

Hi Pablo,

As far as I know the vendor firmware isn't redistributable (at least
it's not in linux-firmware), and I'm not sure what the linux-wireless
policy is on adding driver workarounds for it — maybe the maintainers
can weigh in on that.

For what it's worth, the open firmware detects the host WSM dialect
from CONFIGURATION_REQ and works with both the upstream cw1200 and
the XR819 vendor firmware WSM dialects, so once it's in
linux-firmware it shouldn't need vendor-specific quirks in cw1200.

With the separate *_open.bin filenames in v3, nothing here gets in
the way of adding a fallback to the vendor firmware as a follow-up
patch on top if the maintainers are fine with carrying those quirks.

Thanks,
Arthur
