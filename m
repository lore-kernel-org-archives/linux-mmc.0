Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448005;
	b=T9o9z31bClLqEX4VQYUBlG3a0V6j0tHTfTyrQZb5cYUDD0folt5k8TUby3JcGsn5IRFf
	 799Y74Rn9l3848PQDfhnexkQlqcgCHgVX+yJjCj270DiaaZQm+QNj8g57bhysl7FKlJ9Q
	 tLvzVDawsEDLs4mOXzdAjSVP0So3qo42Piccxz/bTnLvJm6f6h0GtD+o6RoX7Jdtj3+kL
	 UZRf3fmtaDH1ARoHtt5okb7XWmjEmuNFCBzJIn2WLsO3j8oQIMEb6mM9SdN/mFLk6MsYz
	 iZj2I3ihvRyD2vT3fEmmVoy+1Xb/UXEK5KtiSSKrdB0qvv6ZOteji3jk4zcfLCy8j2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448005;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6oSF4lpFYM7j8FguwBV/4f4QCF506jo9a0aJUp2ldW4=;
	b=gnfONDqn7sel0epP4tkb72BO2oftRXmptVZIkkknPIsW9dYtOr3mdGNi2wH2JZt1PHKO
	 0Ci2Iqrb+AfNPmF6v71WC2RlkWkfwWp2B28ii4UitqCyKVuT1a/UWOfZfwhv0tC2wuxRm
	 5FobS3X6KNaNRLTeird8mZ8Dys/algdUFYuUpyBFB01emSOapg+ELC7D0PDqG3haNCqvz
	 QXXcR/BD1yPmthI/Hz57TGeYr6ikRqi0Ss9Xh/RTYXUv4pmskzzjJ80VI5BxvYtFfpN7/
	 atLC2vLr4S3IpKZY7Q2va5XQVMh45NiEfUgzh7BmCQ8Jgw5XUtyj+QyxyDdxEqfg5Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWpoovoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E12606A320;
	Wed, 16 Dec 2026 19:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWpoovoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AF41F00936;
	Wed, 16 Dec 2026 19:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448005;
	bh=6oSF4lpFYM7j8FguwBV/4f4QCF506jo9a0aJUp2ldW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YWpoovoyvyMDe2gjTE4qtyOELz01HfoR3yQMaRwEMfixI00Mm/+JS27x+5i/GQNPg
	 8o3oyvops/pT1wgxd1KYSBHitKOHPSwAiIxSG/lWkGh8LGshJiW+mvTaBV1Fdh00NI
	 M3yfcBx2g4Gpqtr8UgpczXWHWY/k7YQuXLu7B90Xz5U/zkoLdJHI586auxuHB5a15B
	 5MWN8fUXdEXp2OvHmhsowJp/G5/LeRSaO3K0a78valGYHvJNPiN5HlB4jyfwN2PbQl
	 1e+aXEeDfC1HyN8hF9P9hFJMEDCmbNt6/u9nF8wqMUbhktFhpcCsdlmvDfLyQpvoiC
	 wbWQ+LdlKUeHA==
Date: Wed, 16 Dec 2026 19:06:41 +0000
From: Conor Dooley <conor@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: mmc: marvell,dove-sdhci: make clocks
 required
Message-ID: <20261216-division-muck-85748442da43@spud>
References: <20261216084636.416904-1-zihengw03@163.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="GeG7508vkrH2ukj7"
Content-Disposition: inline
In-Reply-To: <20261216084636.416904-1-zihengw03@163.com>

--GeG7508vkrH2ukj7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 04:46:35PM +0800, Ziheng Wei wrote:
> Both Marvell Dove SDHCI controller nodes in
> arch/arm/boot/dts/marvell/dove.dtsi have provided the clocks property
> since commit 5b03df9ace68 ("ARM: dove: switch to DT clock providers"),
> and the binding example already includes clocks.
>=20
> Mark clocks as a required property in the schema.

What's the actual desire to make it required though?
Probably something like "the device cannot function without the clock
enabled"?
When it comes to bindings, the justification should always be based on
the hardware and how it behaves.

Cheers,
Conor.

>=20
> Suggested-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v2 -> v3:
> - Split out a DT binding patch marking clocks as required for
>   marvell,dove-sdhci, as requested by Ulf Hansson.
>=20
> v2: https://lore.kernel.org/r/20261204093013.1769384-1-zihengw03@163.com
> v1: https://lore.kernel.org/r/20261204091221.1768503-1-zihengw03@163.com
>  Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yam=
l b/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
> index 7c9c652ad..8c070e5ec 100644
> --- a/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
> +++ b/Documentation/devicetree/bindings/mmc/marvell,dove-sdhci.yaml
> @@ -31,6 +31,7 @@ required:
>    - compatible
>    - reg
>    - interrupts
> +  - clocks
> =20
>  unevaluatedProperties: false
> =20
>=20
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --=20
> 2.43.0
>=20

--GeG7508vkrH2ukj7
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLhQQAKCRB4tDGHoIJi
0h2KAQC80d0VIuMFNPb5s5kOnUtOcZefKSZG3hGxKvYnGyRcEAEAyZnLnRupGvYI
yZxx4qhY4EZNh/Gg4K3LSD8Puhj2Og8=
=Q5i2
-----END PGP SIGNATURE-----

--GeG7508vkrH2ukj7--
