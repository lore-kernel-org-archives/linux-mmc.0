Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617400;
	b=SnxnJclPzHV+2Wb/CMmP/0m9JkiLC2Ft6KknpOYoTi1Edd7InBpx4ZwwNyeDKnjYrTph
	 DfWa5Fq2ZIL6wzE6lK/yxdNQ/m8ndLIbznRgdlVoh6mZAU0KI+vQg116KkjJGT000dB5C
	 Fc05QUs3zZuhYcoHcBlG/tOFntds/37GkhZbCB63TL9MrXf7jWvgu0PXhD/f1eKbO1n7K
	 bgdR30a8jfe+7rdFRGsLrP57Mgpxq82X4Jj/r3hqCLabYdlyyBMUjATO6hl/pAtnjjq9v
	 1xhPgSH7KrZBEoxe+zsgt+PammMVtWgpXIMJQHhAIbrCUWWInAddblNogCpeWFXfEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617400;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=2bXGErQhMpdjm5SW/SaLdG3Z93a+KJS1wgf4+IzHPrY=;
	b=5ooiBgIr94VvXA2Fqf6OibDs6x9Rpnw1278r962QtzAW/3Rxn5SsIbZjUnG7MmWUllUD
	 8YDD0h1BXK+1kjbmryvy7WncatjKXcyuyPvugfAYniFJnJ0DR8PCXJfz8ZH4Myea8Q3qZ
	 DUZETzJ6wCOCuPXN/ExW+vbXuM22ogU1scdG/Xx9BGeNv2By1NteHzVSW7je4o6djt9Jx
	 cc8a5yy1LbPxZ6TCPhWsXSvgZXGos65Ga0P7gDEZ7aeinMDhDiZdayz79cy5Xet0PmHEa
	 E5a2YTCpEm5a4M+8cu9fZXzAvFM0dw83jw4Kvk5o9kemNHMZ0mZNlIgYp0TID8C801w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRV4mGTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0256E606A31F;
	Mon,  7 Dec 2026 04:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRV4mGTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24081F00936;
	Mon,  7 Dec 2026 04:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617399;
	bh=2bXGErQhMpdjm5SW/SaLdG3Z93a+KJS1wgf4+IzHPrY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VRV4mGTqcw7QIddbbTd0bl02tEwtoM25vTRXj7+fNz9hbrkcy6muoFqKUjNVPvYER
	 TC/KO57jQdzwX3D1zNPgUWpOFsdTQPnoBoug6ITbvxNbD3/AK88zbd8/5Vt8MU6TgK
	 vFpeSC9q3ikzeIAh5KMMUceLv7t7y3o6LNT74mzjJeLca5gfGTXAVBYI9fibcpwVO2
	 jBm9qr0m1ATy0FCvcj0UG87p13LkuHLxCn1kU/hJXA7q+YCrcSpvULBC2pzE4HP03k
	 69+5mSEkXsGCChdigLoeK6T2Ouh1w/XYFP9YOAysuAQKMG45Fp7nd5YuU/lCkuMSbZ
	 jsk+0N3A9y0MQ==
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy
 property
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "Richard Genoud (Synaptics)" <richard.genoud@bootlin.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jisheng Zhang <jszhang@kernel.org>, 
 Terry Zhou <terryzhou05@gmail.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204104245.1188981-1-richard.genoud@bootlin.com>
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
Date: Mon, 07 Dec 2026 05:23:15 +0100
Message-Id: <179661739592.531324.16377399631105837000.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 11:42 +0100, Richard Genoud (Synaptics) wrote:
> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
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

SoC specific.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
