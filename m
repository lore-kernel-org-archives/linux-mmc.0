Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810456;
	b=tjrTfbN7qL9FEI50E7XeJ0GN9ZdYp9spNb0bFNHSoGfV5UBcyi+jBLshJgqu8TqwUkJO
	 QW8GpYeM+mPrp+/G/KsIaaRJkhZMYhIIAykrs8Eqf7xFhwNh8GWIsiNVYfYIHboosGg/3
	 EpB1FJha0pbs3secDWFtuzDpFVRUUrtwVzYpjmjxMAT7M9+LQpW9l63dTh+FAGfR7luXs
	 BW7bN8hqvFbOSZR7KeenJMUPGGgDnwVAnWa92NZwJdi9FRh01EDwXZmn3yF/fhZOOYFXx
	 hW1wbIxLCdiJGdqq3KTJzilwuu7IAbrZa+OFaOnKefpQA/T/xvSYVU1Rb8x+PxLXtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810456;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7yANWlkYw4I1NdOKxE7fDPgvUd6FWBU6SODjJraIt/8=;
	b=IQRwZvQO6Ut0i1U3Ax++YuO5i9HA5sxc2VAJ3ZCG9kxHeOtIQ6BkLpHks2R2bS0vEgHU
	 1yOhYCgAyliuukmVh7BFoVZihPhIlY+04OR0fyLmY0dwCSU5nrCWmTuXDIXAVOrKOvh2i
	 54Nk+tFKsGpuyeq/8d5RchDDeCHQEdY37KvOLYyFb3abrRV9w8fWmTqftdu62KRqFY2CP
	 U+ehz2f0hpepXAy1aYkna+5qFLoKBX3Z9CIu3JRbIEliirNG/0CWF3zatYr0LCaHKPQLB
	 R8JVmHAdpJhINTN7fBjb8jN6EikdIRxxNvDko7WtTSOVgtBpM1lRtjOIB147/xLmHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=fqwhQbE8;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18189606A335
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 10:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18189606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=fqwhQbE8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=7yAN
	WlkYw4I1NdOKxE7fDPgvUd6FWBU6SODjJraIt/8=; b=fqwhQbE8t018bTlJFjzC
	aRO5iLIoGg+pRKcGlj4za1kQi8eY8f0I8P+etxX2gq5Hy+c0d88TV/ciKJ3O6Bx/
	Qp7oNOLfk1ow+hjhhMv3cYLAJRa/xQdMC/EGldJYQpVgnxoxJzDtgV3KiRuLLOFB
	S6DN79KdXWV0oz0TUJXUoZBZDTJZ44GpeuqZV1lm9SrKcZKtyetIlZCcfvfWyoC5
	8iOt8yBjsXLMHexgx4vhDkbRt7LeZS5L7FxxkmQQpOjbAc0Qet3fe8WXWlI9Cc5A
	i/FBvqqYBnKg8UvWQAx5AsmyI7XpZhpczGfSTAK6qi5oMzTlfn7aT1faLBLnihQ4
	Gw==
Received: (qmail 241372 invoked from network); 9 Dec 2026 11:00:52 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 11:00:52 +0100
X-UD-Smtp-Session: l3s3148p1@dH25iDBiRpUujnuP
Date: Wed, 9 Dec 2026 11:00:51 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v4 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Message-ID: <axkm0_wwFdE3FdXu@shikoro>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <20261124-sdhi_hs400-v4-3-df452ccd9bca@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="3cG4R0fudc7FuARF"
Content-Disposition: inline
In-Reply-To: <20261124-sdhi_hs400-v4-3-df452ccd9bca@bp.renesas.com>

--3cG4R0fudc7FuARF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


> +static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
> +					    struct renesas_sdhi *priv);
> +

Okay, I don't like this forward declaration, but I think we can live
with it for a while. It seems the SDHI driver could need some
refactoring again to be less messy. This needs some experiments,
however, and I don't want to impose that on you. I will try some
approaches when adding X5H support to the driver. It would be great if
you could assist with review / testing then.

=2E..

> +static void renesas_sdhi_set_tmpport(struct tmio_mmc_host *host, u32 tmp=
port)

'tmpport2' as it only handles TMPPORT2.

> +{
> +	struct renesas_sdhi *priv =3D host_to_priv(host);
> +	u32 val =3D tmpport;
> +
> +	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
> +		val |=3D sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2) &
> +		       ~RZG2L_SDHI_SCC_TMPPORT2_TMPOUT;
> +
> +	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, val);
> +}
> +
>  static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *h=
ost,
>  						 bool force_clear)
>  {
> @@ -374,12 +427,12 @@ static void renesas_sdhi_set_hw_adjustment_delay(st=
ruct tmio_mmc_host *host,
>  		return;
> =20
>  	if (host->mmc->ios.signal_voltage =3D=3D MMC_SIGNAL_VOLTAGE_330 || forc=
e_clear) {
> -		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x0);
> +		renesas_sdhi_set_tmpport(host, 0x0);
>  		if (hwadj2)
>  			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
>  				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
>  	} else {
> -		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, 0x1);
> +		renesas_sdhi_set_tmpport(host, 0x1);

I know you are only refactoring this but in case 0x0 and 0x1 are magic
numbers, could you prepend an additional patch with useful macros?


>  		if (hwadj2)
>  			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
>  				       RZG3L_SDHI_SCC_HWADJ2_1_8V);

Rest looks good, especially the comments you added are really helpful, I
think.


--3cG4R0fudc7FuARF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZJtMACgkQFA3kzBSg
KbYF7Q//bJfbk8UhVX/w4XFZNv3WW/3NlimHPdCmGxkLuBssYCo7w4zXDRbiYSHT
TiNCc/H/m4KHnDKKE1VrJlOMjP/KVp+br18jq7xPKrkNN6uESvReDXWXpFc7lk7p
PcNtbRkLn091t0Q8wdQecwo/mtRZCSqKZMBmtjURHHhJsvh4P3pxlhTVjG0HcnWs
9aSkzZeMkbSltHoGGsSb9MmjGZTbUJD+1P3HIPEE1m8Zrz/JFthODD/TF6mQ1+Qn
7FxXMGpW4ecxkZ0wftAbW4pe/3qvKOKiFpfWIrK/vHNTL6SuFvhkSO68pCcC8G33
n+i/Jwn/jYOXNRGFgKwEFacaHBwlivKIemRSVgvUNmNZIZJBvDBGCPljur+tSetg
ztx3l73WWGeJ9sV1Ru0fpn8OKVrpQ1NmA55iCful9XyhUXSax64fsMGTA0/dEQag
2We4cREESxOLWIVzElsoIgkS51bgHmda19mySaa1+Z0Clxxd8D+YCvWAwKNucJkz
IgHC62QtD4CQa7zPy7QO+K88F7XgC5ASPDf5FLmTq7Rq88aIhWujXTVh7dm9RSXO
CU8wYHH7UarXRuS8DcBwtaQBDmFWHivtwoNa+bUuX93qenH/lFO3jTHZJFMCcDxE
8hnnaAdJKZzmU/rMFkwL0C3uf7HJaQgLdISf9vbvucK9dqQkORQ=
=CNb/
-----END PGP SIGNATURE-----

--3cG4R0fudc7FuARF--
