Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859035;
	b=UQzhQ+F2OKgMH3a4mbbw4pV8md9Zd7eUtL/+rbXebj6aCSDpjzCR+DxMBIIH2uQIzzf5
	 uYztqDNcV1WfTZFoWdl6aIkBKb1R3aG743678z/HDfFKk6ud5edqHuBC+fHxk7O2YF8Cd
	 ywJeAgdqqp6nNCB1IAetOcoKY/jWUWPpfHl48KyeNYpDEt6epI1hIN2JbzIGn81RZJ5W8
	 cZ+U/HooduAHV2/WjYeBmUY7Vv4Yq+TFdFhvytCy2NdTXqxQHbl1d0k6AjxgXK+0391Bt
	 sl+tpqSqN3YuiV1yVUL9eiu3+nNcq+TpA2sXpFk4htCXKEyRnrtf82bfemiBAe0Q4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859035;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dSq+IcpFf29nfHp0EB9DDDnJNPnGkUnevDvMBnXkMqo=;
	b=FqxK1mgaMWrOTrHoscNwOab7tieD1M2EV73WOy87frTUXw8ULkfTVPH0xd4bZlzwkuUg
	 jhCu0RZ4EoR1oFfik70DPksZv/OcW47GWM8KJfjlVlDnPliBpDWcPNDMtqHUzoTwvHaBS
	 NWL1ruPfaEnJjyimIKcKlqJJbLJMd+oTU1a6GAjBLVn62dfzdSE5le38SVtmwZQbjlisH
	 2a8Mk1Y/072F/hNWQhEWOSfth7dDnwYjNYBOdUlNiHz/h8n/ED/Vnj/EpEaF12NudMlN0
	 lFgiZGs+TIZ1h/FNgkPun/7WeeUYv2GEJBl3ySP2+Rq94G7gF/vsbo7zhJL9kddBL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ujx/Abq1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDB4606A337;
	Mon, 21 Dec 2026 13:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujx/Abq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D920F1F000DB;
	Mon, 21 Dec 2026 13:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797859035;
	bh=dSq+IcpFf29nfHp0EB9DDDnJNPnGkUnevDvMBnXkMqo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ujx/Abq18gkPUWss+RgzCw6wmYcPXXY3u9oBUghdOK/MFo1QlQ6ymEkx7MlssqD7a
	 jqXMWNAaWDrDpihRgezgf85Olg/wYizzsKoLOE0TVZN9YshAqpEyzLesJBm6550FQF
	 vXkzkVfYTRN9ttMI/Jmy1ggOGDGhhTX4mQdK8LPM=
Date: Mon, 21 Dec 2026 14:17:51 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mmc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mmc: core: Skip power class compare in
 mmc_compare_ext_csds() for EXT_CSD rev < 4
Message-ID: <2026122139-accompany-glutton-a7dc@gregkh>
References: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>
 <2026122125-aftermath-rummage-9de8@gregkh>
 <3e758368-87d6-4afa-9f70-48f602ded88f@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <3e758368-87d6-4afa-9f70-48f602ded88f@gmail.com>

On Mon, Dec 21, 2026 at 03:06:37PM +0200, Ivaylo Dimitrov wrote:
> 
> 
> On 21.12.26 г. 12:43 ч., Greg Kroah-Hartman wrote:
> > On Sun, Dec 20, 2026 at 12:09:58PM +0200, Ivaylo Dimitrov wrote:
> > > mmc_decode_ext_csd() saves the raw power class values into card->ext_csd
> > > only for EXT_CSD revision >= 4, so on older cards (e.g. the MMC 4.3 /
> > > EXT_CSD rev 3 eMMC in the Nokia N900) the raw_pwr_cl_* fields are left
> > > zeroed. mmc_compare_ext_csds() nevertheless compares those fields
> > > unconditionally against the raw EXT_CSD bytes re-read after a bus width
> > > switch. Such cards do report non-zero power classes (the N900 eMMC has
> > > PWR_CL_26_360/PWR_CL_52_360 = 0x02 and PWR_CL_26_195/PWR_CL_52_195 =
> > > 0x06), so the comparison always fails and mmc_select_bus_width() gives
> > > up on 8-bit and 4-bit, leaving the card in 1-bit mode:
> > > 
> > >    mmc1: switch to bus width 8 failed
> > >    mmc1: switch to bus width 4 failed
> > > 
> > > Skip the power class comparisons for cards with EXT_CSD revision < 4,
> > > as those fields have not been decoded anyway.
> > > 
> > > Tested on Nokia N900 (RX-51): internal eMMC now negotiates bus width 8.
> > > 
> > > Fixes: 60443712195b ("mmc: core: Fix select power class after resume")
> > > Cc: stable@vger.kernel.org
> > > Link: https://pastebin.com/QZy6eULR
> > 
> > Please don't link to unknown things that can change at any point in time.
> 
> Shall I re-send with Link: dropped?
> 

Why wouldn't you?  After 48 hours please. :)
