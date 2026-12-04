Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395108;
	b=Lz7eYccM6GLMh8xuuvjtwqeKCqCKVPY9GkJw5hlV8uuu/BKEEhlcOvNJRka2nEabbQZK
	 mkLnoYYkQjBjCvQTr9eJ1qv2AjJTCWe5jHxCKyV8a34DXT2WEpIxNRMzrKh5GGXtIgtHK
	 AC5cZYpHt8okqvkkEm+7FORLsUEUssLCmk3kDVrGteIL8JLDS5hSPwyq4GBtgt3dbzrh6
	 PT82PSdSXvDiS2ai+XK8c0Ssai17Cu5EbGISsEf25yeXqRG7GkMapTuPClctdQxOwCwak
	 dgn0VZu+qs4gvxPZIjKBvsjlM+zEEUav+IWF8HictX1G94KPcT+y3Va+CNOdqALs+Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=st4DNeyAMEmiY4aGlshO+TgZI5HMaisji+uNJmSB37c=;
	b=PzptUtq00fc+u0BLfuI6mXHiY7NSV5inPoen7I+WecquxEdCpPFy9hOwtEQidvrBEigS
	 8ktKNnuDJ1UAHZemcdjEVVi1VtNT0dGBnHDztQ3eRJKFbNE5KF51Nk6DuLmV1eZeaNozt
	 mzRHn9EwPc18++r5ZQ6wg3X5DOCLbs4fRyeH8RKAtxov4FBZRstzJ7LuG+8E1isBZUgKN
	 9ya3jLf/efhqaU3oKScQJ1nwUqShwCGGG+zZ6tZ1NFuYXryJZbAmWnFrYcgLZL/1VAg9O
	 ddHVhyz5vbozzw23VHY7wp7OjWq3kZ4i8AMWlwKuD4zlH9DQ37PjZPhOcYKinCvx/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLGOlMzF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1017606A322;
	Fri,  4 Dec 2026 14:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLGOlMzF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67231F000C2;
	Fri,  4 Dec 2026 14:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395108;
	bh=st4DNeyAMEmiY4aGlshO+TgZI5HMaisji+uNJmSB37c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kLGOlMzFc2QoFyxVqQc1acOp+2i/aKhVuu+4Olt8qbrWDJ0MB+FhokLMksd/jlGd5
	 FP6gCGyI0beDaVEI1NsoiBkkiVDoyGzdm3HZWti5IZVUMLb2FeSzw8CYugs8cmYHSP
	 964Vxl0Y4Tc88FGutk3tdDpDrolvddXamrGGk+FKoWQo5+Wdq1E6LyFITjGzo+Qd1B
	 3t6LXPsttjviyZ5/dt14mAJVnCf6dqLClaETNmX5oqZCRa8zdfcd5/g2fQ03e9pG8F
	 nyp+iD9LAw9iJtI+UuyBjJPwDVbsjUE2/DadsTSjaOLMDsrVp+h45AdoidaocUQZl0
	 rr4W6PikR8FFw==
Date: Fri, 4 Dec 2026 22:18:06 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Terry Zhou <terryzhou05@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-mmc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy
 property
Message-ID: <axLLnqiwDD5CCT5w@xhacker>
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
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
In-Reply-To: <20261204104245.1188981-1-richard.genoud@bootlin.com>

On Fri, Dec 04, 2026 at 11:42:45AM +0100, Richard Genoud (Synaptics) wrote:
> Some SoC integrations do not connect the Synopsys DesignWare PHY to the

The host controller can support any compatible phy, so
"... do not connect any PHY to the ..."

> SDHCI controller. Document the snps,no-phy property to describe such
> configurations.
> 
> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
> ---
>  .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
> index 9e663e24defd..9cbe4da6f757 100644
> --- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
> +++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
> @@ -87,6 +87,12 @@ properties:
>      description: Specifies the drive impedance in Ohm.
>      enum: [33, 40, 50, 66, 100]
>  
> +  snps,no-phy:

compatible string can indicate this no phy. I'm not sure which is
better.

> +    type: boolean
> +    description:
> +      Indicates that the Synopsys DesignWare PHY is not connected to this
> +      controller instance.
> +
>    hpe,gxp-sysreg:
>      $ref: /schemas/types.yaml#/definitions/phandle-array
>      items:
> -- 
> 2.56.1
> 
