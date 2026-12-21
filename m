Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849789;
	b=1nr0t0lTfw5y0ydRxBrsqxE0RtaiJL+fBQN1FttkWwKBJlAP6zdReiws6fnenN5q7PIS
	 p/zLJqoM+I58J76f8Aiyopel+peO7C3/YGR77AA42g5RQrQEGuP9s+EpoiIr17soneVyj
	 De2lJWf0V0iSV9fIpZBs/ClLzJgCpJCnLJ1EZfqosILiRp/tNs2G6CNdRwx96ulNCWvBf
	 /rWiITBVdDbnItOjfZvRQe61R6QmaHQYPhIFWaeO3hzarr23P3Qf+EN0NvDYP2Y2/Oqe/
	 ImEUmf/PM8jt2PUTDy6Bkd5MjrE21jUXov/qudXwy4MjIitlxn5MSAye5sQRQh93zag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OFYoUOE7pTswQrbblUbVzQcJ8tOcirRSrb+F1Exz0ZY=;
	b=G5cPptcPYBJYVJRISl5AhKF0GrEZqViYbRD3ucSPYrv2pCIixX24lKU0uAzJsxj5q/u7
	 jmX2K0KqdImVJTbTqz6FRsgfDnz/9lIueBnfOhVhzfg2nRyuUt7EQQNpL+VzRwss+RoRE
	 tql7bX1PEjO6yM73Ub2w3ejWKC0gEIxnGFosOSPDt1r2pZ3ews5fOh7ibxiE58CLTDvR3
	 G+N/wIdQhHhyXjdQ07RooE261VTUY6/n1yc/NkX+NmTeMJpxnR53R2fzrJpxhf0pEZcdt
	 Q+vorFl0NX/BDGCywWa08oZJKnIhIThqsISjXzIfSrcKdRysel/S4rg7Zt+RgwkTIWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fPkV13n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ED6606A31A;
	Mon, 21 Dec 2026 10:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fPkV13n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518BC1F000DA;
	Mon, 21 Dec 2026 10:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797849788;
	bh=OFYoUOE7pTswQrbblUbVzQcJ8tOcirRSrb+F1Exz0ZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=1fPkV13npHYVnK3k1gaZpHcBqefqwNRK22HGSfOInElogND0PxdoKO3aDd5/oKOTj
	 TJ7PoBKZ0ImW3u1Cb/ONBLMjfPm9rLFGKbSdZIxvX8GNhodybmkKC3QOWq5LSUjyOx
	 WjkGb66IExHj8dEOEDGk8D8A45n205qOcylEL3RM=
Date: Mon, 21 Dec 2026 11:43:45 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mmc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mmc: core: Skip power class compare in
 mmc_compare_ext_csds() for EXT_CSD rev < 4
Message-ID: <2026122125-aftermath-rummage-9de8@gregkh>
References: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>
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
In-Reply-To: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>

On Sun, Dec 20, 2026 at 12:09:58PM +0200, Ivaylo Dimitrov wrote:
> mmc_decode_ext_csd() saves the raw power class values into card->ext_csd
> only for EXT_CSD revision >= 4, so on older cards (e.g. the MMC 4.3 /
> EXT_CSD rev 3 eMMC in the Nokia N900) the raw_pwr_cl_* fields are left
> zeroed. mmc_compare_ext_csds() nevertheless compares those fields
> unconditionally against the raw EXT_CSD bytes re-read after a bus width
> switch. Such cards do report non-zero power classes (the N900 eMMC has
> PWR_CL_26_360/PWR_CL_52_360 = 0x02 and PWR_CL_26_195/PWR_CL_52_195 =
> 0x06), so the comparison always fails and mmc_select_bus_width() gives
> up on 8-bit and 4-bit, leaving the card in 1-bit mode:
> 
>   mmc1: switch to bus width 8 failed
>   mmc1: switch to bus width 4 failed
> 
> Skip the power class comparisons for cards with EXT_CSD revision < 4,
> as those fields have not been decoded anyway.
> 
> Tested on Nokia N900 (RX-51): internal eMMC now negotiates bus width 8.
> 
> Fixes: 60443712195b ("mmc: core: Fix select power class after resume")
> Cc: stable@vger.kernel.org
> Link: https://pastebin.com/QZy6eULR

Please don't link to unknown things that can change at any point in time.
