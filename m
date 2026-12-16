Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415150;
	b=CyuUVqCBI1xxGBiJyEbaywIhbEMHJLzOEEnrXsESUZZg7l8ybkma9pv+b4+tO2jmDFDz
	 fEx4MY8/gZ9w7m0dCJ2wW4N1uA9ugy2g9Glw7i+QTvUgfPa0NnL/Cfya2vA8bs+oW6zKZ
	 JHcPTDhK/R5hbQA3ydVL0xOWCDH/LkCykM9Lmx9HzEuV3KbdfHdsk4pwMIKidtlfN1PsZ
	 4VcLVL00wMZYYDJbCQ32os0qwcn5FNHbAhCTazoZO0zViAg+cm2qIVjUuGzdV08atVZC6
	 0r4UWCN209NsebU3rEkdfh8lDHE4yJO8fbFSEEXPMpnhd7r1ch8/knlUaQbnvbUUxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415150;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=fiAclbWDk60LTsfFyWLyMkUCWGCJCn0Pb1Tbxj1RYxBp1df+5ZvWYGONjFvakSsau5SI
	 HharqGM2hGogd2Bt8dOuzhV6rqK/fTl8vqRsMTsrvJict6SiAMXxgIiLfXd6VtYV3Nm9s
	 242nexODw2fD/s7Zd1Q5Mj/d12G18g8LkmlYQ7exNFjWfIJrxOIXr1ziPjMjzM+LGxhbO
	 aNOlfW+7PQzpSotVlZ6G3dMuMguEEqISHH/dpfW7W7Qat1YwUKGvKLW1buF+PupktBxVp
	 XzVdFoeyL+Ns/0RTCPa/hl++f8xXMBN2QZW+zD/O4L4dKs/+RgO3kocktMOWK8Kry/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnjIeapd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dm0Lem4X;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F124F606A31F
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F124F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnjIeapd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dm0Lem4X
Date: Wed, 16 Dec 2026 10:59:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=pnjIeapdygfQGhbd3xuht8m7BK4WgCPjdEsgqyz9gwNoAE3E00o6ESxyh435ceCMYHHm2n
	3W7he2MIgf5RqKQhJ5XaAaSBt5j0R4ej+jr4Nsd4AEBXDFdCj7B8CfsgQ4N+rZNq1s+Uvi
	eA8PVYSRTMhjfMVzaZ10Luw86sIPp7Wzhf6xZsPJCLBmo1odQ+2OO5nN3FH5so3LAOqWk5
	zHxK3ucQ/XVvHoaZqA2FLWPTSh/h5rTQ14R37TTc7Ed62+BDGa6WLB5H491irr+X20Esn2
	bE09RL1Iyxt00i2MTJ4lhusVVX3J5D+Ue9RRxyBfQ1o8r3LBxR0z0ytm5leoBA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=dm0Lem4X6fOc17DfeGcDakQN0dsuoO0NB5D9+xMmwkOrBzNX0N7QCBX7PmBpZjZIPnJDwV
	mhd1cTyalEE5rWAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Jerome Brunet <jbrunet@baylibre.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Message-ID: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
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
In-Reply-To: <20261213123222.218791-1-shanshanzhang711@gmail.com>

On 2026-12-13 20:32:22 [+0800], ShanShanZhang wrote:
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads the
> command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.

Would you mind merging the two irq handler as previously?

Sebastian
