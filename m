Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838989;
	b=ZWYS6wm+9ibfzms6brz5jq6PU3w/0tWPzifj1LlgjOGsshnhQF1N5tr7fDMTs4iNeJxj
	 e2EtHCCRZ0O7Js9Bs10FnPjKhcf3dTa+wPgLWzIsyF/gNAjwD4uqtZj+eejm19iFqwJfL
	 CFStclnqTqzlMgNsEigujwvtb7rIvvwcyFxQ65tmDaTzcnWfrZIXpnUqikUpunSngFuNO
	 ebLxUKx348TMhiEbYZa8At8x4qmxYFo8ypiRjNr3+3uxmFlE9pLgVjd8x02FumPC55a5p
	 q5xumRxu/de1e/jAXz0JTdvIiYva328ZAs5hQwI2oDaTKvQqvwJuQzAx1m6CcKPPswg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838989;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AqVhV7CG9VdnvAsWdul2EYmIEkOwmo2B75rVsRgBiQ0=;
	b=jnM5ifJzPC6vIaIPEbBajf5e7euTPLyMoTwkG57KlOYFSEeuK6V+3SP5Spp8E1Wb+UkS
	 DTBvN+NuXGA6OQ2UdaGbigN3pZcsVYyUKVEZUtD5vp2Sl3ooE9DNirbOZDhSME0xUb5zX
	 fi05wqGL/YGiKOHq8H9MFqTZpdDw+LEclSCwTGloTilk9xg1kw+abeqKyQAQa2EjkcVWe
	 6zwPUbvfbOUTIIOgpZ3LFF8DTirwZ3Oix/tK7JA2UflSQ2FT0aJmU3ykREGh41Y+bjpoF
	 O5Fpg5bNlCxevP6kAkCI9jLUpOgjPnuQO/NKLZN4Tzu87zUJdQ7Uk+R67APVIf14NXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCGlmJf3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62309606A31D;
	Wed,  9 Dec 2026 17:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCGlmJf3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3689C1F0092B;
	Wed,  9 Dec 2026 17:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838989;
	bh=AqVhV7CG9VdnvAsWdul2EYmIEkOwmo2B75rVsRgBiQ0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kCGlmJf3aZKXhCPM8fh1t6eQ9EJmSyP4q6FxojawoNsWDaGMqB8At/DNNx9sZeBT9
	 3omKrsZmgfnjTgiFP9IgJAnQKkH5ivbImw6I/hDDHk9n2OVlP+5oWpa44g84fHQEYX
	 tJSy4JdwQ+HepRGfsWxGDvPx7gfqCr0EHx584QFliVs4SA4ev84Ixgyhy7fk+BdRzH
	 HsOaUQop34k8jI+M9WMhhy7niJNp3Gs+Ie2NcQ56cbjwwS/KXMTM7rVLB1BelNA4WI
	 Lsa5r4Q7JMi1vT25KOwyS/YkTs2voeJzMSexD69O5Wpd2bUndInCP4l3A5JUQ7gTdw
	 Y8HWkkZUqRWUA==
Date: Wed, 9 Dec 2026 17:56:24 +0000
From: Conor Dooley <conor@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: mmc: mmci: Add STM32MP21 compatible
Message-ID: <20261209-parrot-crazy-9e1875f81295@spud>
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
 <20261209-stm32mp21-sdmmc-remap-v2-2-590a8679074c@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="XjB/wXu2L7ElSVz4"
Content-Disposition: inline
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-2-590a8679074c@foss.st.com>

--XjB/wXu2L7ElSVz4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 05:36:28PM +0100, Christophe Kerello wrote:
> The SDMMC block found on STM32MP21 is the same as the STM32MP25 one, but
> its SYSCFG area additionally embeds an address remapping register (ARCR).
>=20
> On STM32MP21, the DDR starts at 0x80000000 while the SDMMC only issues
> 32-bit addresses. With ARCR enabled, the SDMMC addresses are relative to
> the beginning of the DDR, so that the whole 4 GB of the DDR can be
> reached. That offset is described by the dma-ranges of the STM32MP21 SoC
> bus.
>=20
> Add a dedicated st,stm32mp21-sdmmc2 compatible to identify the presence
> of ARCR, falling back on st,stm32mp25-sdmmc2 as the rest of the IP is
> the same.
>=20
> ARCR is part of the second "reg" range, along with the delay block
> registers, at offset 0xc. As ARCR is always present on STM32MP21, that
> range is required there, whether or not the remapping is used, and must
> be at least 0x10 bytes long to cover ARCR.
>=20
> Also describe the two "reg" entries.
>=20
> Require arm,primecell-periphid for STM32MP1 and STM32MP2 variants,
> which need an explicit peripheral ID for AMBA discovery. STM32MP21
> inherits this requirement through its STM32MP25 fallback compatible.
>=20
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  .../devicetree/bindings/mmc/arm,pl18x.yaml         | 37 ++++++++++++++++=
++++--
>  1 file changed, 34 insertions(+), 3 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Docum=
entation/devicetree/bindings/mmc/arm,pl18x.yaml
> index f3188b9feee3..fe4686cf8f5a 100644
> --- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> +++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
> @@ -19,6 +19,25 @@ description:
>  allOf:
>    - $ref: /schemas/arm/primecell.yaml#
>    - $ref: mmc-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - st,stm32-sdmmc2
> +              - st,stm32mp25-sdmmc2
> +    then:
> +      required:
> +        - arm,primecell-periphid

This should be a standalone patch, since it would be valid without the
addition of stm32mp21.


> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: st,stm32mp21-sdmmc2
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2

else:
=2E...
  maxItems: 1


Cheers,
Conor.
pw-bot: changes-requested

> =20
>  # We need a select here so we don't match all nodes with 'arm,primecell'
>  select:
> @@ -60,6 +79,12 @@ properties:
>                - st,stm32mp25-sdmmc2
>            - const: arm,pl18x
>            - const: arm,primecell
> +      - description: Entries for STMicroelectronics STM32MP21 variant of=
 PL18x.
> +        items:
> +          - const: st,stm32mp21-sdmmc2
> +          - const: st,stm32mp25-sdmmc2
> +          - const: arm,pl18x
> +          - const: arm,primecell
> =20
>    clocks:
>      description: One or two clocks, the "apb_pclk" and the "MCLK"
> @@ -89,9 +114,15 @@ properties:
>      maxItems: 1
> =20
>    reg:
> -    description:
> -      The MMCI controller registers. On ST Micro variants, a second regi=
ster
> -      window may be defined if a delay block is present and used for tun=
ing.
> +    items:
> +      - description:
> +          The MMCI controller registers.
> +      - description:
> +          Delay block registers, or SYSCFG area dedicated to the instance
> +          embedding them and, on STM32MP21, the address remapping regist=
er.
> +          On STM32MP21, it must be at least 0x10 bytes long to cover the
> +          address remapping register. ST Micro variants only.
> +    minItems: 1
> =20
>    interrupts:
>      description: The first interrupt is the command interrupt and corres=
ponds
>=20
> --=20
> 2.43.0
>=20

--XjB/wXu2L7ElSVz4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmWSAAKCRB4tDGHoIJi
0tnSAQD91/k6FBTZPZdhG8WXkf+rNuu7bNp9BoOjYWoH3TcQ8QD+IerZq0XWcfU5
mri70FsADNGNJWJUmk3tbXFOd5ishA8=
=LgML
-----END PGP SIGNATURE-----

--XjB/wXu2L7ElSVz4--
