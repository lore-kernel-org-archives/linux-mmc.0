Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738628;
	b=cBXanoGvpiNktJpuk+ur7bGKv0xe13El6kSR3h96QHbmen8LDsLx5wiTxR0+ZSBnRrM/
	 t3VqxpgsrrdaQb7tMp61Z7tDGVNbhLm2gBXDLaIsq5dJ4HK5iB+pd25Om6HAqICRZ128c
	 4cONYb5VBZPmQTbj0mWXqOLhD8mBdakplc6plNy02H5J0QwborGYoXD7zcu74RoG/PRC5
	 e9ib2jbKVbg/T2nvJDIjnfJGvyEAHMBlfluFF/IsS7EQjjYahLK+IOKqwnqnYqogJlgS3
	 FgwKv+HdyT/E+pfBN1Y7V5rwq6j+afpMoP7Mm53idnbxSZ6xSnxkN4Yx6raOEGCqu/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zkzI7E7dj55IaO6Ma4UDy9LWbS1kOSF3rW8XcREJMPM=;
	b=T9ioJMoYHQs1m55xQD0ysT15O9JNB1OIsdkZe0cSoP/3vI81URLfVxg8m7qbUzLty55h
	 WlHBuPQ1wN8YHWKF7XTus//1ckoQ/HeLKNq6sBjch24NBNL/tUYqJNe7cWdlG+VHT8/qC
	 w+r4WlBiF6WOiGO4C+WlTQjfY+wXgolzeHGlJuhRp5SnMJz7mzSYrWYThwecG/ChYoChT
	 SuBbDtYkChB0/EbhhlY73RklfJDM6GqU6pn7V31e/V7jX1sWPl6hfgB7h7/vo1zlLGBcB
	 HfAzQ1b+lEkH3KSr/YNrP9eq6JtaKh0REepm+7DpzVUIpotRTOaIxMjihkIwVZpxaLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7plzkyj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEA6606A31D;
	Tue,  8 Dec 2026 14:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7plzkyj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1C71F0092B;
	Tue,  8 Dec 2026 14:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738628;
	bh=zkzI7E7dj55IaO6Ma4UDy9LWbS1kOSF3rW8XcREJMPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j7plzkyj+52BBHgQEzJ9kmntWT7HzWnlQhVE1PCuCx5hCINDiFVHyoCTAWgtO0hP6
	 SQKLfcNku5QwFJ/4kaSF9k+ToYow/JaNm5Qs4yThJ906FRdkP/MER4KvwvCW61Qdzl
	 phucplek3adocifV5GNAyXZvLXkbJ3D9nkYuz2X1BndabQyBJWVgSgS0DKMKKKlZTd
	 sAfDndIhjQFV4Xc34Dkj+R3TUqC/yMicrevvQwEL9lqXxlbELj2y1ZZJ/oU/i+rMjn
	 jSWjK3cUhLes4b8Uv0eGETWfbOOQZlT0c3f/vhFyBTZ8YXoX2v7EsarAgECTRl9rzg
	 Gm2PMHeLeSPhw==
Date: Tue, 8 Dec 2026 14:03:42 +0000
From: Lee Jones <lee@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Josua Mayer <josua@solid-run.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Phil Blundell <pb@handhelds.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 12/13] mmc: renesas_sdhi: Fix SDIO manual tap correction
 in SDR104 mode
Message-ID: <20261208140342.GT12361@kernel.org>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-13-lee@kernel.org>
 <axgBPsrL-DnP9gzt@shikoro>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axgBPsrL-DnP9gzt@shikoro>

On Tue, 08 Dec 2026, Wolfram Sang wrote:

> On Mon, Nov 23, 2026 at 07:15:56PM +0000, Lee Jones wrote:
> > Commit 30fa7d53afd4 ("mmc: host: renesas_sdhi: Fix incorrect auto
> > retuning for an SDIO card") switched SDIO cards from automatic to manual
> > SCC tap correction so that DAT1 SDIO interrupts would not spuriously
> > shift the sampling tap, but exposed two logic errors in the manual
> > correction path:
> 
> These are two seperate issues in my book?
> 
> > 
> > 1. renesas_sdhi_manual_correction() checks !priv->card_is_sdio instead
> >    of priv->card_is_sdio before ignoring DAT1 mismatches, so the SDIO
> >    DAT1 check never executes for SDIO cards.
> 
> Looks correct to me. But I wonder why this if-block returns false (no
> retune) while the comment in renesas_sdhi_sdio_irq() says that it must
> retune when an SDIO irq happens? Shouldn't it return true? Or is the
> comment wrong?
> 
> > 2. renesas_sdhi_check_scc_error() already returns early when running in
> >    4-tap HS400 mode, yet still passes the hs400_4taps quirk flag as
> >    use_4tap to renesas_sdhi_manual_correction(), halving the 8-tap
> >    SDR104 and HS200 tap index when writing SH_MOBILE_SDHI_SCC_TAPSET on
> >    SoCs with hs400_4taps.
> 
> I need a break. I am currently confused why we even have
> sdhi_quirks_4tap_nohs400() if 4taps are only for HS400. That doesn't
> make sense so I am probably missing something I knew a few years ago.
> I'll be back.

Let me look into your review comments.

Thanks Wolfram, I hope all is well with you.

-- 
Lee Jones
