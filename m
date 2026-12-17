Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531084;
	b=Am2jL9zV/rvPyPEuGhXxpDXw+rai/WTLhV46VrKNBRBfGqcFqBkmAqjH/JI2tojOYOpn
	 OJ6AtmzJkYdjECwFrJCKhczcXvw6fGx1hIWBNYOKeiVLgcXOWz6B+Mu92wW6G7PLK4o9G
	 M4lUz2YMtUWMQ1J47kzpkvzV3EKnaYoDYxfTevW/zj0WZF+bdbK3sM5Yxu49Wux23sLnu
	 1yZvyoSRBtY1101hRmusGu5BONVDfnSuHTRrxuMIwWXaKedujKI/bpDB4WUWqLCSZ7knB
	 i4ri9jnxaX+S/0AvTkfLc6FD40ByWDqIlzNCgy2AQmMrpQaOWhCK2jT5nnzxaMPJ6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LTwy02FS+ZtAmK5IGsCafOA8av3h4806i+ooj0Tw1uA=;
	b=Vl0wVvqKLsf9SYouRKvnuYoEGodIC09HS8Sv/Ts/6VPH0/MD74vZR3MsxbsWMvDh8r5l
	 Yw3abNu0ee8PZcWmi5reHa9Rjt+QN1bObazdhmJqIEE8WNgw5TNeFr73390CjZzRNkizS
	 qD5Rpy48b+6BukLX0UsXzwfuUQDSGxcT1cNxxqTfYBbgXBEIbMqTHzlFRnKYstUChXp/f
	 7XZwAqtlwB4/x8SqXRmh2wlfmSJhaEcQgdD2SLgsjgyvcrZ5Vjn+p3h/KMcG0d0Ce6JEX
	 /q31HvHdpFZM84Qji91OKaA2/i1dv+iY8dBYX9RxMEYA5Li0xPIGnEdu+4cNNKzuoWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNQw2un9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B13606A33D;
	Thu, 17 Dec 2026 18:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNQw2un9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A189F1F000DA;
	Thu, 17 Dec 2026 18:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531084;
	bh=LTwy02FS+ZtAmK5IGsCafOA8av3h4806i+ooj0Tw1uA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eNQw2un9FOVwqXTrKX1Z/JwlgiMFodqbBjisF3HU15lXMRIAu+4IeJC96JlJBrZuv
	 iSVlPn24UKVF+S5uB6x2JAwpdFOnkSa0GqmrrM5XVM1+14z1OXBOgsvLoTe4ybYqq3
	 a5AbgKv42Spu3E4atMDEJ7R/hm53wGRX0390WwrDpY1gsyvw43+wMA+IQIz42QbAIV
	 WzstcfWbMzjZHYhqcv2iawxSj5bw+TUnrp25ocidYaNi+tXSmRA24PkAFesFaZO8LA
	 OOBSLMgoLUoXRN8BPPiWhU9Tb3QtaHSGztJoR5TGnKxKZF4QT1j5TnmRNUhH9i6Wb8
	 +fCqVvGzNbHpg==
Date: Thu, 17 Dec 2026 12:11:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-mmc@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH v3 1/7] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell
 reg size requirement
Message-ID: <179753108054.662792.2670265899411224006.robh@kernel.org>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
 <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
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
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>


On Thu, 10 Dec 2026 17:39:22 +0100, Christophe Kerello wrote:
> The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
> devices supply arm,primecell-periphid, so the AMBA bus does not need to
> read the PrimeCell ID registers.
> 
> Remove the fixed 4 KiB size requirement from the PL18x reg description.
> The ID-register discovery behavior is common to PrimeCell peripherals
> and does not need to be described in this peripheral-specific binding.
> Keep only the MMCI-specific register-window information.
> 
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

