Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723838;
	b=BELNIVetvGBX8a0QImCUMayB+JESzXLx8+fpiSbUeQVm36007Iypg7YXjrEc1Q1pF6lb
	 /ksotO+B+2zvakuoNSbo4h24wJr9glZJmUYF5eM/P7pLOPpj4c+euyRMX6HxqnJpVciDu
	 +xu2yTq9s0uU3GWU2r0ZGApr/2YapF6KGlgFiWukrKT2vXUa6CbAj1e9JTE6DNHRzecZM
	 qTTwLiwe6u0YsZ/a7knkdie6b/8b6eT7dHMphNR3Co4mJ+LChf499ACy7t+1LtI4PPxwE
	 +jkXSutGIS5nn3wDzQW6S3iNUeb0U39LQpgM54987H+WY9/AIj5fNbhACf1mSHk/grg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723838;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZtdYvnFeFvXTGAQK61Aq5lRl6QZ2vyi2s6ggr41e3QU=;
	b=nZBTOegFenCA6l8y3Mo/gPAKg9z+KBEwGM9HpZ0RilaN1a+I+GDYj7rIThrVwrGdIAhe
	 joJLGm0Biq73QBfX97pSsUE2mB4tuMfoNcEgsJ1Otmc5K+imm/PDiAYb+8QEBE0tB37X4
	 qZIDZu9T2xj5lNKtY22OEEBlEkjPGC79CtVuahUBKCdC8f7Tu5w/VuRKZVGJXEESaEL4h
	 Xjfwb8H8XpIDr5aaTecjBk2EpqjZrT8qrluU2kBE6lflfEhD3KdTrdtxi4Lt5z55Igdrz
	 a69vPJC+/V6y0pLbf0++Sr9S8Dkk6klGuHet/05WycqDhE8Qk1/1dH5BVHX6/UhLz1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Zb3P0CfN;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987B1606A335
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 09:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987B1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Zb3P0CfN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ZtdY
	vnFeFvXTGAQK61Aq5lRl6QZ2vyi2s6ggr41e3QU=; b=Zb3P0CfNMONISvmIQoCo
	Qqxm0hEiiTpMP80AN64f5iACsxpMoBHMnjUM/nOh1Gr3X1fD++lA5PyZtcOaJXdT
	6rZ3tYs1iMhzBcRJBLcTfp2iByCBP2hrLRhjhzeJZYglo48sDk0RsT7EfZhusVi9
	CM3gbc8DkjkqUTcQX8fA/+STriHoZJFnQWjy1z/RQorIjEC2C7M2zmsGXpG1GpLl
	0b7vGdcdUWLQjp/MQaF2BRsqUzvRxQf+ESHXO/5sPqJ7dG5pgSXtx6zATEsWHdqJ
	+4S0aZ+xCjK9J/FXMT0aCRON1jU8tXGjRa9Pu59K+yHiE9B3lxzKRHsQDnmYPErb
	9g==
Received: (qmail 2248530 invoked from network); 8 Dec 2026 10:57:14 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 10:57:14 +0100
X-UD-Smtp-Session: l3s3148p1@lQbfXRxiqIQujnsb
Date: Tue, 8 Dec 2026 10:57:13 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v4 2/3] mmc: renesas_sdhi: Make HS400 OSEL bit
 configurable per SoC
Message-ID: <axfUeREpKrNSWVAh@shikoro>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <20261124-sdhi_hs400-v4-2-df452ccd9bca@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="UwBfTQGPBUekB+y0"
Content-Disposition: inline
In-Reply-To: <20261124-sdhi_hs400-v4-2-df452ccd9bca@bp.renesas.com>

--UwBfTQGPBUekB+y0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 04:31:20PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
> its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
> HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
> delay and does not require the OSEL bit.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

What about this? I'd think it is easier to maintain.

> diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_s=
dhi.h
> index a93e613e9821..8ae2ec04bd1f 100644
> --- a/drivers/mmc/host/renesas_sdhi.h
> +++ b/drivers/mmc/host/renesas_sdhi.h
> @@ -42,6 +42,7 @@ struct renesas_sdhi_of_data {
>  	unsigned long sdhi_flags;
>  	u64 clk_mask;
>  	unsigned int max_divider;
> +	u32 osel_tmpout;

instead:

 +	u32 tmpport2;

>  	u16 clk_div_mask;
>  };
> =20
> diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/rene=
sas_sdhi_core.c
> index 56286431fd2c..7dfcf7f970aa 100644
> --- a/drivers/mmc/host/renesas_sdhi_core.c
> +++ b/drivers/mmc/host/renesas_sdhi_core.c
> @@ -333,7 +333,6 @@ static int renesas_sdhi_card_busy(struct mmc_host *mm=
c)
>  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
>  #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
> =20
> -#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)

Leave this and add '/* only for R-Car Gen3+' comment

>  #define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
> =20
>  #define RZG3L_SDHI_SCC_HWADJ2_1_8V	0xff
> @@ -484,7 +483,7 @@ static void renesas_sdhi_hs400_complete(struct mmc_ho=
st *mmc)
> =20
>  		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
> -			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
> +			host->pdata->osel_tmpout) |

This all becomes then
 +			host->pdata->tmpport2

everywhere

> +		mmc_data->osel_tmpout =3D of_data->osel_tmpout;

both renamed to 'tmpport2'

>  		dma_priv->dma_buswidth =3D of_data->dma_buswidth;
>  		host->bus_shift =3D of_data->bus_shift;
>  		/* Fallback for old DTs */
> diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/=
host/renesas_sdhi_internal_dmac.c
> index eaf21f93f5d3..37eeaa52f011 100644
> --- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> +++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> @@ -124,6 +124,7 @@ static const struct renesas_sdhi_of_data of_data_rcar=
_gen3 =3D {
>  	.max_blk_count	=3D UINT_MAX / TMIO_MAX_BLK_SIZE,
>  	.max_segs	=3D 1,
>  	.sdhi_flags	=3D SDHI_FLAG_NEED_CLKH_FALLBACK,
> +	.osel_tmpout	=3D BIT(4),

	.tmpport2	=3D SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN
			  | SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
for Gen3 and

	.tmpport2	=3D SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN,

for RZ.

> +	u32				osel_tmpout;

tmpport2

I think it makes sense to abstract the whole register while we are here
and not just a part of it. What do you think?

Happy hacking,

   Wolfram


--UwBfTQGPBUekB+y0
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsX1HkACgkQFA3kzBSg
KbalNg/9HfQoKCtyulwwA4NZnKkKuJg2t6Cp7V7idU5n6QvvrLnTprvYWWo1+Kjc
w06tySsekhSwkqz82EDiJDAQO5nfVO+5JOhrzj/OPOilh2XSXKynw/G6DZh1RHd4
caH7C0kVu6YpDIf4foRv6YEC1f7LVDXfCRv8VFKSDYAD24xP1Y4t2lLto/xhwcz0
7V9sZ7pIe9cYDoqcoTimdzWUp/wFyixGfbDHQD5rIwf76/7IEvjLYMj3zIw0SlCk
yElbzdVLQQFWN28iT8tL2cIkdjTmPEYdhzyr4U5n4K9+AQXpX6v4ayMte/Aic/ct
P9U0pemSFoT8HNxqgzbushtAscfDoqEzW7Z7omDpKWOE4RWD26shJstHRvnOp7Yb
H6KDn/rQxDJU74qC3oauLEyaok6t9mX6er4g1lYL1A0ktvJ8mZlpAlz4AFpxbVgL
7IbE8QN86hVlpcmZELhzmS2QLf5bLgfCGx1v8vyBrxZfuWBCtYaRg5/sSG3eMfyo
Boqql815HB0c0E7sm9GTAZFmgB6BrS5H9jY1huQTKMynIf6N0FQibkoRLBFtDp2S
iFLpusLfqZvcOF7mQxp70mI/P9ioz8s79mSYZBMKSEOZkH6lZ3CAXBti6fm/p1rd
PBKgruKwtR5plmw/IBZOBhmUdOrOHGQ7psLDG3HzySLqfl0/REw=
=Od/l
-----END PGP SIGNATURE-----

--UwBfTQGPBUekB+y0--
