Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847837;
	b=wSYS0MKdf1Rl2jLLIgHs5ev3EfZmsRMd+k5dcp93i7ld9tJTns+zgEUBi1cHoxuMZSa9
	 8HTzxfFWMSv9Tyo8jZdqPWzqi+ai2oavc95LmDexpD8NGs+d/q7QoyEoTMUfQDa+N4BTR
	 hxllsFaFqAu8jlt6MJKQ8oI/u/YZqiyFwCXCvm/2O1pplJf+idcjQdRTmBbp2zSvLIBMc
	 EjRKEzVqISQkYTG3ijfWWXJK/ZLgP0QytV9QLM7yZntV2XxkZ69KFFbSDOju3edMSx17s
	 r00iwmRLQWrQ1VEPGF6LjV26wuwwHbGTF66Tz4ZLt/n1azIAE21xAOMlReVtQ6B2YmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847837;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=QAVxCVAcvl8yddYwnEutEAd8lmTGBCaKOTnyz+Ty+WA=;
	b=gI06VIsnDucQyvrQELPNtQpjMnhbjcjlOnYxKn2UI43Hn4SGdwuUFnZ4Z+w12FTZ0jvt
	 W190lm8oUjBH7qOD0Z9LKf5e01RDQ6c6fSwGco06EggS4253AAGHUnYg7EgCnh6rsSIPV
	 uNWi3wdY3n1MaYpx7Zu53KEJ/tBhWjUKezs/lGJtCUamjC23bEdHwc90+xc1uOE1r3g+8
	 FDiBZy9bBIhsKdFJd6S8q6xr4JDE4XRqFbyGLgTZQNM8uF4cm7zfdq4v8V8FGQ8YVp1h0
	 hmaE0uI9NuOg1UUbHxqtQx7XDPlL5iTvAPQdI90hUUwtkrNON0C4F68frWOJiFMu/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=hg3OLYV6;
	arc=none smtp.remote-ip=210.79.60.197
Received: from mail-m60197.netease.com (mail-m60197.netease.com [210.79.60.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657D8606A682;
	Mon, 21 Dec 2026 10:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657D8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=hg3OLYV6
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71af0ee20;
	Mon, 21 Dec 2026 18:10:25 +0800 (GMT+08:00)
Message-ID: <96700626-dd38-44f4-851d-925f31896762@rock-chips.com>
Date: Mon, 21 Dec 2026 18:10:24 +0800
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
Cc: shawn.lin@rock-chips.com, Heiko Stuebner <heiko@sntech.de>,
 Vasily Khoruzhick <anarsoul@gmail.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] mmc: sdhci-of-dwcmshc: Fix the minimum clock on
 Rockchip
To: Li Ruijian <li.richking@gmail.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
 "yifeng.zhao" <yifeng.zhao@rock-chips.com>
References: <20261221064624.129757-1-li.richking@gmail.com>
 <20261221064624.129757-2-li.richking@gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <20261221064624.129757-2-li.richking@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29814bd6603a4kunmcd95892e297030
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQxkfHlYYHxlDGEkZHk
	hOTxhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=hg3OLYV6CLDc+sodWahvMzgGwlV2B4XL/AhW8AM+UuAthUqwP8OYJ3O1FqSxUKC+DnHBgMxU+bkCiiApvwEMwB/Yut/q1oQAOmXGUJlYQj/gfPKo9m8eL4z7CdDtmBzW5lAaqZgZwNnbBp8I+n2iH2uMJAPJ1ndl3rtTKR0IoS8=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=QAVxCVAcvl8yddYwnEutEAd8lmTGBCaKOTnyz+Ty+WA=;
	h=date:mime-version:subject:message-id:from;

+ Yifeng

在 2026/12/21 星期一 14:46, Li Ruijian 写道:
> The Rockchip driver reports the maximum rate of the external core
> clock. Without a get_min_clock callback, SDHCI divides that rate by
> 2046 to derive the minimum. On RK3588 the maximum can be 1.5 GHz,
> giving a minimum of 733137 Hz.
> 
> The MMC core then raises the initial request to 733137 Hz, bypassing
> the driver's special handling for identification at up to 400 kHz.
> On a TL3588-EVM this selects the 24 MHz oscillator divided by 33
> during CMD0 through CMD3, well above the 400 kHz limit.
> 
> Report the 375 kHz identification rate already used by the driver
> as the minimum. This lets the core request 400 kHz and the driver
> select the 24 MHz oscillator divided by 64.
> 

Wow, surprised to see that since v6.4 most Rockchip eMMCs have been
enumerated at 733 Hz, with no bug report ever filed in our internal
tracking system...

Thanks for spotting this and for the fix. I'd like to see it merged
ASAP, so FWIW:

Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>


> Fixes: 49502408007b ("mmc: sdhci-of-dwcmshc: properly determine max clock on Rockchip")
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> Tested on a TL3588-EVM with RK3588 and eMMC as the root device.
> With the same DTB and temporary logging at the point of issuing
> CMD0 through CMD3, CRU_CLKSEL_CON77 changed from 0xa090 to 0xbf90.
> The mux selected xin24m in both cases. The divisor changed from
> 33 to 64, and the clock framework reported 727273 Hz and 375000 Hz,
> respectively. The card enumerated in HS400 enhanced strobe mode
> with CQE enabled in both boots. No scope measurements were taken.
> 
> I used OpenAI Codex to help analyze the clock path, prepare this
> patch and run the tests.
> 
>   drivers/mmc/host/sdhci-of-dwcmshc.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-dwcmshc.c b/drivers/mmc/host/sdhci-of-dwcmshc.c
> index 1ec3256e2db1..66ce9d049ef0 100644
> --- a/drivers/mmc/host/sdhci-of-dwcmshc.c
> +++ b/drivers/mmc/host/sdhci-of-dwcmshc.c
> @@ -439,6 +439,12 @@ static unsigned int rk35xx_get_max_clock(struct sdhci_host *host)
>   	return clk_round_rate(pltfm_host->clk, ULONG_MAX);
>   }
>   
> +static unsigned int rk35xx_get_min_clock(struct sdhci_host *host)
> +{
> +	/* The external clock provider supplies 375 kHz for identification. */
> +	return 375000;
> +}
> +
>   static void dwcmshc_check_auto_cmd23(struct mmc_host *mmc,
>   				     struct mmc_request *mrq)
>   {
> @@ -790,9 +796,8 @@ static void dwcmshc_rk3568_set_clock(struct sdhci_host *host, unsigned int clock
>   		return;
>   	}
>   
> -	/* Rockchip platform only support 375KHz for identify mode */
>   	if (clock <= 400000)
> -		clock = 375000;
> +		clock = rk35xx_get_min_clock(host);
>   
>   	err = clk_set_rate(pltfm_host->clk, clock);
>   	if (err)
> @@ -2060,6 +2065,7 @@ static const struct sdhci_ops sdhci_dwcmshc_rk35xx_ops = {
>   	.set_bus_width		= sdhci_set_bus_width,
>   	.set_uhs_signaling	= dwcmshc_set_uhs_signaling,
>   	.get_max_clock		= rk35xx_get_max_clock,
> +	.get_min_clock		= rk35xx_get_min_clock,
>   	.reset			= rk35xx_sdhci_reset,
>   	.adma_write_desc	= dwcmshc_adma_write_desc,
>   	.irq			= dwcmshc_cqe_irq_handler,

