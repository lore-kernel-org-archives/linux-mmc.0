Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748185;
	b=rqjJcqlW56v0WUlj1Te4cSrdoAi2QvJulGMRUuh7tapzQLVKeWYt3tDSYSA8dPS/OcIb
	 QJV3QlcIgx86gA7kuVJ6UlAFJvi6wLyyrCLaS8Y4lmj84QIo5S1BiIHy5RGDzRT1LMsEf
	 Du22rB/Ud9jugwLbzfhaTOrAoNAyj3RFToVHh1ZwwEa8Lz1dYEdEHQN8rmYqgCgdJBPzx
	 4LT4MbQ5MeN6nsdCUHlYQcEjcF2ING3GgSri6DAo99sG+1OFwyd1FMfmPPiWMKJY+Szr3
	 DIAALPKoo7duoNN03bptxaNbaoP0HXr3wmvt+03KZVrITzcIAlN8EXUFh9RTHd5P47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PIPFnv8yLmUdZ5KvXvSDroRiJymy9GNtQFJrAOmRfdM=;
	b=0G7EKsZDEvErtwOxz/Zszl46LWm5WR2Jz3J40AYl4kCrRZ4epACnLR71XpGlMATQxLV1
	 zKt7keCkCzGLvIxq2nvRuYC/G0pLKsXX2rfx+M2OnwT7xnZpHNirM9QLZJglzsG5LM/wl
	 l4ROMS4ImJDObYMQth//NlHOlBGQVHcPNYifMbVLSo51wyaepjXZdJUUpxC7kGKyaWkJ1
	 BAuR07EvjxR1saP+XVjd8OYW67LnjpAzDjU8U7fZmyO4nC2ir2UVzz1kDNk8D5dyRM+1/
	 i0fJxmWNG0HQ9CFxIQLkYLswG6GqS6o5AudonocZ1lPjEqDxrFgMICqFqEntGTJnieQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb+o0Uzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407E2606A33A;
	Tue,  8 Dec 2026 16:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb+o0Uzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A049B1F00A12;
	Tue,  8 Dec 2026 16:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748184;
	bh=PIPFnv8yLmUdZ5KvXvSDroRiJymy9GNtQFJrAOmRfdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xb+o0Uzd0IW1TobZhEF+T6pHAq5L21kRq5KvOI+8HCwev2Zbgesy9e/EDaGdzS4hw
	 8PIXdWU5Z6wbe77ZQvdxvTYYH8oJdN6mMb3dprzp0HSDGQAos5MO4XGnwlMU4dgf01
	 OGhv8+adlHABgsueFFyYF3zbhwY41KlYr1R8wJhCxPfjTQC+FQdOlKYIw9DQvNVHBC
	 LzOMJ3KRBqzDAg+0QIKqo+OsuM3TZnF1vZ1CU9Nl/x05wAr1Zr/gs0sHy0x42e8jcI
	 TGGueANk2Vsd7C+jkoMJOmGqZ/WW7GbruYHwGBz8QD9W4Ti9Rrpree+qFdUEk3DYgs
	 f8sa/y3hSAUKA==
Date: Tue, 8 Dec 2026 10:43:02 -0600
From: Rob Herring <robh@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
Message-ID: <20261208164302.GA923456-robh@kernel.org>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
 <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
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
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>

On Tue, Dec 01, 2026 at 05:18:40PM +0100, Christophe Kerello wrote:
> The 4KB size of the MMIO memory window is only required for the PrimeCell
> ID registers to be read, so that the device can be discovered. When the
> arm,primecell-periphid property is set, these registers are not read, and
> the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x400
> bytes long.
> 
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> index 8d62be4355a0..8f2db8f0d3e4 100644
> --- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> +++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> @@ -89,10 +89,11 @@ properties:
>      maxItems: 1
>  
>    reg:
> -    description: the MMIO memory window must be exactly 4KB (0x1000) and the
> -      layout should provide the PrimeCell ID registers so that the device can
> -      be discovered. On ST Micro variants, a second register window may be
> -      defined if a delay block is present and used for tuning.
> +    description: the MMIO memory window. Unless arm,primecell-periphid is

s/the/The/

And move the start to the next line.

But really, this applies to *every* primecell peripheral so why are we 
potentially duplicating this description everywhere?


> +      set, it must be exactly 4KB (0x1000) and provide the PrimeCell ID
> +      registers so that the device can be discovered. On ST Micro variants, a
> +      second register window may be defined if a delay block is present and
> +      used for tuning.
>  
>    interrupts:
>      description: The first interrupt is the command interrupt and corresponds
> 
> -- 
> 2.43.0
> 
