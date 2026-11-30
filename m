Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999404;
	b=I0eDpiwuGqqngRRUhEWORGyfh2K+0ucMN8Nz4wRDZ32yvC4ujwIK8REg3usZLXtNXj7e
	 LOGgyx8INztyTeqfidvM8F3r5Sztkc82KANSyN0aVFtlD2V0WWTbc3yzPCqwnLdBGna+B
	 01ZQttSbc3BwdhrI2BwyBKdYgG2ngrD3eynUdrXeSQjiud72B71ZfbwGNIu04wezUgj1n
	 HV02zmK8yBkSvg6GIvl8oKgjdpavmkUTfoPZ1n6QBxZ2hdgCShwJOHJD1nDR75tXiXJ9f
	 CHV5nRjTziu5O/cMR85ogJ2GSGTj21gNFxQ7R6L0kZQW7LrJI7YcQIgKX8+WN9e7zQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999404;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AcMoryYGvEVyjFMCGb7YQdY6GGLPYVu5PnNVavKGtcE=;
	b=u32MaKnySQyBjJIykslk2068bdDorM/3CP2CdJaJvqN62z9rrQL9s8Kj5ftFvWeE1oos
	 sKEorQItmp7cZ0036mjim2pLS6K7UCORQV6LveoRg1KWB5kXp6ODcL64Phn9ooUzf9qW1
	 Dloa6Bkrh6JJ/72k5FdVDfQWs2GnK7ntOL6C17B4vIohki38caCO7SafXFCkNpWByw+wm
	 c6ebPJApyv46U4aSUidJud6VHdYGmwau7c6m/U+dO2cKV1EAdri6A4GhNkGyluKcPihf0
	 zGVAAFwrHhgE9AhO+Ofa5kJJCxevZUxbhDMptjLkhepFhzYVfMQwN4ZjEQnQCZuiu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LZ/mHU2S";
	arc=none smtp.remote-ip=91.218.175.78
Received: from mta0.migadu.com (out-78.mta0.migadu.com [91.218.175.78])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A69606A31C
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 00:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A69606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LZ/mHU2S
X-Envelope-To: linux-mmc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hOVuh+qkizzRy+rRaI/b90rElEWu6+c5TvsCoUaxxWM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795999399; v=1; x=1796604199;
 b=LZ/mHU2SEztvS6gd3+cnzTpZpELG4eL4SjvdNHWxRo1HfshEU5veJlcGODoFcFAq1IEe4xT+
 UeTK52RC2j+2YiR/H66lv55A6zHFvmdTT/raF7N1Tp81NozZnPXFjAZwK6WusyCYGip0JozE4LR
 fEvl6obOCkmaLqaLzXzlLsH0=
X-Envelope-To: linux-mmc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0e8d0ca8adc11d5e;
	Mon, 30 Nov 2026 00:43:19 +0000
X-Mizu-Trace-ID: 0e8d0ca8adc11d5e
X-Migadu-Flow: FLOW_OUT
Message-ID: <bf549398-4d4b-4944-8cb5-8f62c9939c85@linux.dev>
Date: Mon, 30 Nov 2026 08:43:03 +0800
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@linux.dev, Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
 <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
From: Shawn Lin <shawn.lin@linux.dev>
In-Reply-To: <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Francesco,

在 2026/11/29 星期日 17:41, Francesco Saverio Pavone 写道:
> Hi Shawn,
> 
> Same warning here on a ROCK 5B+ (RK3588, fe2c0000.mmc, SDR104 at
> 198 MHz), once or twice per boot, with plain v7.4-rc4 too.
> 
> The rest is from a tree with Collabora's rockchip-devel and local
> patches on top; dw_mmc.c there is the mainline file.
> 
> I had a trace on one of these, in case the detail is useful. In the
> one boot I traced, the CRC error comes 10 ms after the command, the
> watchdog is re-armed and fires 15 ms later with MINTSTS empty, and
> data-over shows up a few microseconds after the driver stops the DMA.
> So it looks held back until the teardown, not lost.
> 
> As a local experiment I sent CMD19 through PIO instead of IDMAC, tuning
> only. In two boots data-over arrived for all 284 tuning commands,
> including the four that failed, and the watchdog never fired. PIO
> changes the order of events too, so I would not read a cause into it.
> 
> I can test a patch if you send one.
> 

The CRC error case may come from the abort command which didn't
disarm the watchdog. Could you help test the patch below:

https://lore.kernel.org/linux-mmc/20261123191703.179283-12-lee@kernel.org/

> LLM agents (OpenAI Codex and Hermes) wrote the trace code and ran the
> boots on my board, and Claude helped write this mail. I checked the
> numbers against the logs.
> 
> Francesco

