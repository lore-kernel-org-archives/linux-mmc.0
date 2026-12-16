Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413850;
	b=d2zgp9ijWkkm1f7nXPG+vDGu2+e2cJ5dwJXBaVOpSBqUAGvAIZHpqtrsIJFdipUKkyTF
	 duPNqY69pDa2xC5r7AzJ2vj7W6dNGA7cp7qY0ln5NQbQtVlQeqyJv60vGLe+sQ5mWshD0
	 Up8HxpxfNl6v+hc8pwfeX/RHYmNTMVqHNiD645lHrH8pKw/Cry9Xrrfi3nBcJ1wJ0ByUv
	 ToSYfObDipsTVY0wdd5fhbuETuAWlsfNWN9rcC/t3KMHTxBFS5KP8IH/664QfP6y1dTrL
	 JgN97zLdV9NkdHoTeYSkJGNJUMGhaScTUd4UMQznxzZ3HSCw54LJ1XoJWAWCb54Eg3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413850;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=R9L/PZfj2wb+zpAMxh8tHaLWp3anO61LjHJNbATUFw7At11ohi2f/IdZcebBjvZagHM6
	 GT66SbRZqXUhyf1qIFyyJAaZ5imVzixopr5Wb6t+qKd2DonrhDDcx2m+qboWweE1ttJau
	 7183D7DU0hQT/Qa1IAJkO17W9Mr9peYBYVfeWCrlTqrYHjWMUr2RiyJ40+qLAERxA1QxV
	 haQRqaZlei2MGXLx8Qg7J7MCpT3n8I6v7UizF+WIMJTcEa6DA+C7wMATe/SLuPrKdCkND
	 ZJ3Jup1dMjEQyYtdwR7fGwmJe49tMMmdFaZETpx4uWva16Bp0Of1DttMc41pATOdKXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZVrDvcP3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xwAJiZQY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8145606A331
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8145606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZVrDvcP3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xwAJiZQY
Date: Wed, 16 Dec 2026 10:37:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797413841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=ZVrDvcP3704yzZnXYhloUSUF4S4Y+MxB91iysAsxY8RxQengG0WSOsxWNpgckj/BFUTLOE
	Ox6DIFd5BKXy6KB6RtmFjKK1GDPKSera2Zjlhv46ozgoNpJlLzFwnT++eW+/wdrgO89eUU
	bBX88N2KzG6IRyk71I687emla6xS2Bh7apZEsruyk0q9Om8wlM2fzNJocSkP71AaoR5CWk
	FFn05uZR8GB0crYz/OzTDhnkqyTQfHddL1iaTwp/texqCxqUbvVTIJgvN/+d0P8JVHUzFQ
	mHvjHPqH7SoAZdNnVHTHpy11JvaY2YGBOzDOR4pGCiojOhyuFQ/hQ7+UUeNxTQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797413841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=xwAJiZQYDJbDTRqyOwxC0rySFh3U9177eGQ+Eaw2mAi16/FEBCx9z/iQDPYYifFouVPUCf
	bzUM/C3XcCQdNwCw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded
 handler
Message-ID: <20261216093720.atTIVJpB@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
 <20261209081634.ZQ9pFasM@linutronix.de>
 <20261209161130.Qz2Vnt0p@linutronix.de>
 <20261210070207.367475-1-shanshanzhang711@gmail.com>
 <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
 <20261213111611.209378-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213111611.209378-1-shanshanzhang711@gmail.com>

On 2026-12-13 19:16:11 [+0800], ShanShanZhang wrote:
> Hi Martin,
Hi,

> remaining value here.  I will drop .use_raw_spinlock in v3 and update the
> commit message and changelog accordingly.

I don't see a v3 yet. If you do repost as described, feel free to add
| Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

> Best regards,
> ShanShanZhang

Sebastian
