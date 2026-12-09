Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804199;
	b=ouSzLnOad32U8i/lYATQljbKFt9R3uNLZaTHbooDp3DTHu7b3wOWn1mhWf2YGuWS7+In
	 /izlnU167zhOCKSmio2zAGFBt7c56jk1VmY6L5a1GhvIwrvZ5w4aC1HwtIapIoMPnPTvk
	 CizQwfdeyyBSC4vi3HkJ1GcJBjVKdMywmYLAdshy977CiJY6h+X6dx/CiczZUbqHpoEPU
	 tv18+CnzOXih28QgvN/jfE+lB5ztT2noydZympj7767Ycpkq3p8icavw4ZVa/uNn04Z3A
	 pAIHhLNXYHlbsKkXEfRAu+KgW0Gaa5FVz/6ajRMOFIt9hOLEJZrpP9W/VLqiIgHJHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804199;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=ZG7Udzmh1A5TEv24R45gdeX9KTMSnbQICSN0XRdLEeeFWlHJ95vfCBlXDGbcXck9ucAg
	 aMURQE1Q5Y/a1vPMvgu4reeBwkO5aVCTvKKQs9cPnTQKG3WwgEYhXvd5nooDwqbeb7+eL
	 Hkh3syiQkMHpS5iSGbaPDuUOtUdxz3FAyNhQDSHj4PQJKMnCjeJx0N+cTgRGvsQ3Oz5CE
	 CsZ+834LViEay64L1hhosotC7wEKvTsi2xrzyaqFV1fA+GZrkhrVIRlEyqFIwjKgW60Ld
	 MB21aTi6sbcQJabyEFUi4tiXmY1KHFUQvGCcPw0UPR/A2MvasnFQ1w5SYNH4+9+4x0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NPJ50sMW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D8uHiMUe;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26CF606A31D
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 08:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NPJ50sMW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D8uHiMUe
Date: Wed, 9 Dec 2026 09:16:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796804196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=NPJ50sMWlcoe9gy6WUEGOoV3ZLsWzlCMINJmpLXCM11h9t3J7/OXz49eMr3pVrX0a0eP6X
	9a7UrSP/v2Bpi2tlej9XlE0xD6CML4Mja27C1tXxv06JrlSCfZ+8K6R+8bM+d/hS8UiqQ6
	u2FrGhX0R+2YbMpLOZTee6P9IZAeHyfRIt9QiN1T1cQuD0CtH0fOLYsVreUESAKht2WvWd
	cJ9toj41/w/AvT1AkTXOaNDB0qZVhoybmmIj1mZ4uW2VZOYyyeRRNbVIYZgQx+HaFi/o3G
	jubSezEYFyhRWt66WjWsnkB69xvK5WJTSbCSs8MVUYzqGJn0ZHJOA1GrCc6BIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796804196;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V7YE2t1zblT7sDrH/zG6njPG9BDL3v5583LyKe6KyA4=;
	b=D8uHiMUe0Qbj4O8kWmkH0Cj0oLyZNrD1wLxDn5SJ5ZMrxny1W+tPtZ34ybM0jndrmWQr6D
	zZgJkBXrPKcmxKAA==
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
Message-ID: <20261209081634.ZQ9pFasM@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261209034654.237594-1-shanshanzhang711@gmail.com>

On 2026-12-09 11:46:54 [+0800], ShanShanZhang wrote:
> meson_mx_sdhc_irq() is registered as the primary handler with
> IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
> PREEMPT_RT, so it runs in hardirq context.
> 
> The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
> use a spinlock_t by default, which can sleep under PREEMPT_RT.
> 
> Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
> There is no functional change without PREEMPT_RT.
> 
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
This looks correct.
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

However, this has been like this since day 1. I don't understand why
this is split into two handlers. Couldn't this be just one?

Sebastian
