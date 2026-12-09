Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832694;
	b=dhwbqN1na4jaTTc1J+x38Sf5mzK3FFweUxjg5B5DmAsvIWNbGUmkp14nrNi9wH/1Q3XR
	 HWzqBMHOaRmURHBeUuSqQqsE2pnWJDd9qM4ewiivddfYIADJwHOdpHLk/647bIeWPYbrI
	 vskJhZuym2yVg4VVrI8L/+aEdzOCq2uP7oDB6ydqGfHiw/Kc1FlTXqe9CwP4p/a2fXExJ
	 4lrXWVtIEZHIEaZiX5CeMYqdjILXSbJ9hhiOnettCSTH98WXT/GQAYZkWfRYjB6IJiWHR
	 v+CXZYz2rJ7DjgwsMUjzIFSiiqR+KhiNk0g9aegOAPC/dDnN5pMd/cSAQPjprsUSR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832694;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=UJIMa6TEXWg3vlxtmBYxePBZcCzFlOoQa19jNZlAD8BkQP+46/ZDK4SdNpnNFRfnopLS
	 DfY6kwDAh8b7SStz9qFK9WUPZCJroNhrPD9pUCq3D/JeNg9JUVLQxIAhsRK5V1ohlHhJP
	 KR1pUDk/EHjpDwNJe46FgUCeWYo2DJN6cmZ3546CvJYVmAHV/slGlY4s8gpR8t4w/OcWN
	 Ckmc1nq2S74WIL9ovSPnIPc3yUxAoL83qWh93uERypLQJBw1R8/1Ztv1OYlpzQw2S/BQj
	 cDDzQnaLoGc1mK0coRcfprAtXeyz/JrQ/gDv8i1XiG6x1eLn4E30O8V5fTqNrVpm/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=msXQ94Uf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6oZ7xSAn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4160606A31D
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 16:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4160606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=msXQ94Uf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6oZ7xSAn
Date: Wed, 9 Dec 2026 17:11:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796832691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=msXQ94UfaF1nMFjMZp5ac9CvRePVHtoS5HFi7IrsXcgYPIaemlr7lWuT0ng7XJEh+kBZxQ
	Cb5I0Qm8WosX2Q9x5QCCNz999+9yMwOJomoCH3Ok9MfloTZ71Lx5HoZOqlhCfC6smhukqr
	AtFgDeUKDPWO3vW7ZDIhy8eh1LVnT9xWLED/b3Z8HRE8pvHVlvPaLVi4AYiD+tXSFfjemD
	SR4xtNMUuzhLqrjUze7iM00Ffsdzl2CJjz3lP4ZhHwZSi30964+t7bgrwg5R7y/FYAQhxF
	kNnCT0wYnIzJTXzk+ezVwYaQGyQXMAysNvsMnyOswPQTkJ1RuqGzH5qexkbAhg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796832691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=6oZ7xSAn9GmE4AvFvzmy/l4UzfhNO9y389zSf6F3QE+xyIC+xOvsAoMGv9NGVUS4/qvaZm
	xgHsTIQ6yew7+8AA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Message-ID: <20261209161130.Qz2Vnt0p@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
 <20261209081634.ZQ9pFasM@linutronix.de>
 <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261209105152.260987-1-shanshanzhang711@gmail.com>

On 2026-12-09 18:51:52 [+0800], ShanShanZhang wrote:
> Hi Sebastian,
Hi,

> Thanks for the review.
>=20
> On Wed, Dec 09, 2026 at 09:16:34AM +0100, Sebastian Andrzej Siewior wrote:
> > However, this has been like this since day 1. I don't understand why
> > this is split into two handlers. Couldn't this be just one?
>=20
> The primary handler only reads ICTL/ISTA to identify the interrupt and
> wake the thread. The threaded handler then does the slow completion
> work: meson_mx_sdhc_wait_cmd_ready() polls with a sleep interval,
> meson_mx_sdhc_reset() uses usleep_range(), and the driver also unmaps
> DMA before calling mmc_request_done().
>=20
> The IRQ is not requested with IRQF_SHARED, so I agree that the
> ICTL/ISTA decoding could move into the threaded handler and the primary
> handler could be NULL. I kept this patch as the minimal PREEMPT_RT fix
> to avoid changing the interrupt completion model. I can post a separate
> followup for that if you prefer.

"prefer". I don't see the point of having two separate handlers. There
is no advantage. If you merge both into the threaded handler that you
could having the use_raw thingy but in this case it is not hurtful.

Usually the primary handler does handler disables the interrupts source
so that the threaded handler can run. Here we have IRQF_ONESHOT so=E2=80=A6

> Best regards,
> ShanShanZhang

Sebastian
