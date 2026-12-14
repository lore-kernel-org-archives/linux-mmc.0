Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290469;
	b=5qHoB/r09Bqvw6UNwTTdxDxKE3/8AxJA4BafE23X4boSM/yGDKmT8OluKqTUu81YcIfZ
	 dxp9xalsZBGtx8Zk/vG9SFlQJoMm2FW9O9QRJ8afYbDrtaHstSOFVko6OJsoIDPFZT+3G
	 ccUKozjSqc5AQ+rHtc8VBECjAhBdrb4lVfunzfAFz9BlZ+lMKpPNJ1uiuyUnmKt1kQGtA
	 1BYBw9dBiEj8TkQMN4zQju562n5WJqyn7Ky8viofPzW3SwunkoEl2XVgMSStafdrPcYVD
	 YGfQGew7r/CzXx6dv6xxlf9eT9V/fgCLFDl3WmPjPGqIPXCJ/53EJ16O4PUpACLZ4RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bqIYzR/nQjpilt55MIVKT/PZxor8g0r90VYn0Mza4j4=;
	b=L7G6cXa0+fejBHo4ZfG7Djnh+LHgsscAkgkm5jMhTOyvaLH78pZzjRLSnIU2K02le3mE
	 pT5+3qKcKgKbVjuQBL9N0SJzlTZJuIu74jJpn8CNy+bGuxMONE6uDC5lxPA2rXoSLkUnX
	 cmsTWzci73jOlXXaWdDIorE5gawozADxSx6Hs/gEsmm0cFcFMrHBhx7yeUHH6BIPzieHa
	 5Y3vtGfHZyUAiKees5w9ZR5OUK/A4cqFuXTR330/wXjy5HFTZheCjkCZZEqmGD3Ofi4Aa
	 HpgzAFsAim4ceD0nsehBUo2EbS/lPHSD2D9IEh87gWlHUSvnexY8yCF6UfTPAbjN/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qse9v16W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CFB606A31D;
	Mon, 14 Dec 2026 23:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qse9v16W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3E3F1F01565;
	Mon, 14 Dec 2026 23:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290469;
	bh=bqIYzR/nQjpilt55MIVKT/PZxor8g0r90VYn0Mza4j4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qse9v16WK0PVgpRSy3daA2JmrM+xQOk5ADt/6xrYxZN7V8xdLsOcnbbvM063uCmZD
	 V8VZNvmrxwCeU9LAvZWzWf/XMnM7FgYcE6l/BeutROymVjElmrkGImJI9BWe72WcDX
	 99dm8w7G4jP64WdqTK0e2XKaD/p/P1/XfRF5TuCR3lYaHCS2Pz0dAfXbIxnCXAxfiM
	 kNr42DLA7FTWWFAOVcA0VqA8Jyj/W89RJ/Scl3u7xwS6aBJ9mcEOTywXgzw/M6y+wD
	 Rx4lmV7/AOIafosYJKnPHhi6YhIw9mowcUpsEDqI227E0r40xCwiuhWMM/2smN4bL4
	 vyJEGaLEl/dPQ==
Date: Mon, 14 Dec 2026 23:21:06 +0000
From: Yixun Lan <dlan@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Long Wan <long.wan@linux.spacemit.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
	Iker Pedrosa <ikerpedrosam@gmail.com>,
	Anand Moon <linux.amoon@gmail.com>,
	Trevor Gamblin <tgamblin@baylibre.com>,
	Vincent Legoll <legoll@online.fr>, linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
Message-ID: <20261214232106-GKB253862@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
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
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>

Hi Ulf Hansson,

On 10:54 Tue 01 Dec     , Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.
> 

Could you also take patch 1, 2 for v7.5 cycle? They are quite
independent and should be really safe to merge.

Due to I was unable to find enough time to iterate and test,
so probably will respin other patches later..

> Reason for the RESEND:
>  Rebasing on top of "Introduce tx delay DT property" [1],
> it would make sashiko bot fail to apply [8/8], so decouple 
> the dependency and resend base on tag v7.4-rc1.
>  
> 
> Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org [1]
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - Fix clock defer probe error
> - Fix pinctrl state check
> - Add macro for tx_tuning window limit
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd@kernel.org
> 
> ---
> Long Wan (6):
>       mmc: sdhci-of-k1: No pinctrl state switching
>       mmc: sdhci-of-k1: Improve power control
>       mmc: sdhci-of-k1: Configure PHY mode
>       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
>       mmc: sdhci-of-k1: Improve RX tuning window
>       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
> 
> Yixun Lan (2):
>       mmc: sdhci-of-k1: Handle clock probe deferral
>       mmc: sdhci-of-k1: Drop duplicated voltage settings
> 
>  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++---------
>  1 file changed, 66 insertions(+), 18 deletions(-)

-- 
Yixun Lan (dlan)
