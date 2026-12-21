Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854242;
	b=TpZB4Vo0kgXg7J4KuJsMwJ5m2WMkxzItYRglCxV6wbIy4WnXyez3vBO4LpBoDR0zBzil
	 eME8fU8zkSjFj6vxCCvLp14qtYyf3CorONN5HybcYtz2P6yLYyYQ1ax+hU7e3oLq/UDBo
	 UY+uBmNoJM5C0u/+gYLzsdEC494v+HGKHkS50cvF33Brf/zCg4cdSo1St9x1v4Zr3NU96
	 +TuUqA4eaDIV+tzvIYeY7w4cvOqqRuUOEMUZUGg8HUwauceKpk7TYRXNIOKD9ZZyNVh3l
	 bX377Z69PGjossIlKejTB39B7QKFY6fnVCWcifU1pDgvaqYt7QG+i8Ufh8Pc9oxhLQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854242;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=58/3NXaR6GdKGSMUMkU0C4uFEYelQZhQLZp8ZXWhXks=;
	b=aLCkx+cV+MbZtb4QF8qQjiPknmlREOBZGdEZaIiyiEKAzk5LFysPoz7hn1hOnsbTS/qu
	 4Orag9uM3V2VZw0HrgCG2UMJbcADjRYHkG/7xRWpEarAd05FleJtYiA9umannVbkJvFp2
	 24MqCUho8KzPHi+63gcUcrNoiE2v9UW16tZsg9vjau60Ox0XH8n1hVSGIivvfa06fD07x
	 1nyUvHqhi3wFewNbC4nRZb2n4nYUmAN9OF1w51W21gVVjVCtGdPCupX8D6ciEOTPj8PlY
	 oBVrzWXsIkA7kxbj7eJ9sDhwMjLfJgY8RzD1/oTdoVb1PBzzfIiBgVTLAKPcI+UI0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jSpUUaOs;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7FE606A6B5;
	Mon, 21 Dec 2026 11:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7FE606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jSpUUaOs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797854240;
	bh=P/j7C+E1KMfHXUPllwWNrf+LGCs0V4PYLvJMaRqSXC4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jSpUUaOsySsQmqgf7SiJizTcQHAIMec80wb9oNqgtPKYw4AEFJr4noF6Z8qP4DnvW
	 v8gQyXZtNyTizQXp61u1B7k8W6mw0de1cnVouHfBvnZ19vIKxTh+45gew+ONUrfp+I
	 pDSG9MVPqB4QGoU5zhCD0x3wY3bZzLHcLbUoRKXk8xBVc1SaUFeB00pPMSstEVnnKm
	 rTauqoi9O2vzNaykdqWUpm0ek8gakEz8Y7TW+X7+7mbEDATt+8Mfpo19Qzx3NvdA79
	 HyHNOZT37TguQiqv4A4+akGBJ+d8TkyN6oULtM1zAzRDMA7u0weIS5UgwEDC2GgYXH
	 Km17+8v8ToOcA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3563C17E034F;
	Mon, 21 Dec 2026 12:57:20 +0100 (CET)
Message-ID: <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
Date: Mon, 21 Dec 2026 12:57:19 +0100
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
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
To: rva333@protonmail.com, Chaotian Jing <chaotian.jing@mediatek.com>,
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string for the mt6572 MMC that is compatible with the
> mt8135 IP, but doesn't have a source_cg clock input.

I bet (and I'm 95% sure) that it does have one and that you did not find it yet :-)

Please add it along with the other ones that have it as optional - you can thank
me later for that :-P

Cheers,
Angelo

> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
> This change was tested on Lenovo A369i and a few other devices. eMMC
> successfully reached HS200 mode, while microSD also correctly
> initialized in SDR104.
> ---
>   Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 19 +++++++++++++++++++
>   1 file changed, 19 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
> index f2687a1f4812..129a332c93b4 100644
> --- a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
> +++ b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
> @@ -30,6 +30,9 @@ properties:
>             - mediatek,mt8189-mmc
>             - mediatek,mt8196-mmc
>             - mediatek,mt8516-mmc
> +      - items:
> +          - const: mediatek,mt6572-mmc
> +          - const: mediatek,mt8135-mmc
>         - items:
>             - const: mediatek,mt7623-mmc
>             - const: mediatek,mt2701-mmc
> @@ -257,6 +260,22 @@ allOf:
>           reg:
>             maxItems: 1
>   
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: mediatek,mt6572-mmc
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: source clock
> +            - description: HCLK which used for host
> +        clock-names:
> +          items:
> +            - const: source
> +            - const: hclk
> +
>     - if:
>         properties:
>           compatible:
> 
> ---
> base-commit: c688a972baa90e00b3a1d0a58433cda484c885a9
> change-id: 20261215-6572-mmc-a81a3629c145
> 
> Best regards,
> --
> Roman Vivchar <rva333@protonmail.com>

