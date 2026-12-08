Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729065;
	b=pwi/eZyMfvG+mYm5a7+sRq50VGiVrFPHm9wEFzM/RlG+jIP3g0/oyuygFZv3aoeoQh2z
	 Dg2yFP1IKdAuh5cirfFh/rMudNFgHz7BKrhjRAa2ZmVL6JzNbgbYL1rcCnGTdPc5+254t
	 7dKnL3rYCyX05BMm7jbvEORXOgymc4oFeuwbSse/k5kPsK2cyDh82KDJJvMqT7kePGtmw
	 TaZXbV1wFds9a2SGnYLAe2GfKmoiAyGCO3B+FdyU9YpXXDm9mrhSTGarg027cMCZYCcN+
	 YFzR96KViclFQ1squEqbFZUhUg1Pwr6RMTwulkNdpAF6+PdZmGVVm4bGrprWj2BdZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729065;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qCWghmbVE4WW3qjtBWoolmKD5nAzrkzkzDfYYghXXj4=;
	b=oE0nbQ5DcN1+If7mBpekbdKdDnWUXDni3t1EB3LcJB84B5z7uCk91eSZq+XmoEpGnMWg
	 TsBFr4/cFgMfes3f6sG40p889mcDFIQfDEfopBXmgDDA6O/QMZKbeZjl3+6sARB7frvms
	 2JqbY03kiCpX6UV0loT6a5HjDZ6a4Sc+yujXSlAZIKBMZ2Uf3ntLlUyEQyHaCGpctpJ1r
	 Mltj4L4FnrOu26NBAqw1uPlABRUSJ7FK8r7zIZpK/+y+VtqXFky7OtQtZ4R1Why11lxdI
	 gvp0ZX7ZjO02Qwx68dPzFHYURu25y0WcHrMUZhhBiNF3cXuYJvOvzYKTCbZzDprXB6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ccKRTROx;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5494606A31D
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 11:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5494606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ccKRTROx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=qCWg
	hmbVE4WW3qjtBWoolmKD5nAzrkzkzDfYYghXXj4=; b=ccKRTROx4m9UL1EiuPLi
	FlpP+8wVnQ7Jl6JO4zseWc6h5uRL2HMiJqMpm47aKG3TY7fH1Ni+A2eX6XmmpqXt
	apPY0Ev5fjk48XAQEs8vlSgb0Wc62/5ZFfu0mPGxymGzJNubuchHfO5ZL7TT0ftd
	h0gg9waDgJrR499wxZsKRnv/1xyddf6qprcfPw689IG7Zi/vmkd7A7AV2SaPhhZZ
	HuwMcNuQFwVzIjYvS/9JGFO4FHQarNk6Mz+uxHf5w0YXWOl9mZ3jdrTKf0gfyAGE
	WbL8B7iXR78QruSdei8i/6i2vEwp6Hb1iixaFcda7cI/OA1ARmNGohFd2Dj22j1K
	kQ==
Received: (qmail 2281885 invoked from network); 8 Dec 2026 12:24:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 12:24:19 +0100
X-UD-Smtp-Session: l3s3148p1@XlNQlR1iBNYujnsb
Date: Tue, 8 Dec 2026 12:24:18 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v4 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Message-ID: <axfo3h-II5TwE40T@shikoro>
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
	protocol="application/pgp-signature"; boundary="pubMtLNjbcZBKAgt"
Content-Disposition: inline
In-Reply-To: <20261124-sdhi_hs400-v4-3-df452ccd9bca@bp.renesas.com>

--pubMtLNjbcZBKAgt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 04:31:21PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Add HS400 support for the RZ/G3L SoC.
>=20
> RZ/G3L needs a second HS400 enable register, SDm_SCC_HS400MODE2
> (offset 0x020), alongside the existing TMPPORT2 path. Add a
> TMIO_MMC_HS400MODE2 flag (bit 16) for controllers that need it.
>=20
> RZ/G3L HS400 mode does not use internal divider and supports
> only one divider value "0" in the SD_CLK_CTRL register.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

I am now reviewing this patch as well. But it might take until tomorrow
because I need to look at it from different angles with breaks
inbetween.


--pubMtLNjbcZBKAgt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsX6N8ACgkQFA3kzBSg
KbbciBAAmljEPgOqRW0W2mBfzqDlHX2e5hHQCg3MKg0g897GSbk7+f8ffyuz1Ars
ENJoSoUCZfIBujHMVkZvXpQxL9NbZQ7WAzD82sZZ2FMeOtIjMHRG1pyvwtRiLRM2
U6zEaiF+1W0EhyQrHq7JuDovl0TRMP78RZh9ohVVid9k1KphHyulXT0xCaPpw4lD
GnyarWatieu3DVMb/oleULSK0xn8cCAGqfqTPHXjpdu+WoOeYVmBaPstWVzHvu18
Sg0gqlQB7VcNk9fkFgqzoO5j5HzxcTeySYGKODFfkDuD369sfanpA5zY0B02Wwps
Q6zFE26+CP1w7h1Nt17Eq1CEKN9C1kyx/CGaDpYh6vMmnhQuLBA/AC5LIEv/hQ0l
iEbzy/REwY2TCNwG7izc2ytbT77gDahMUx4E1Vwct+YTFNbAtZXtmOWwvKfo3gKy
Dre2+Y4Zwdx4qAquftCBHOZ4xJJISuM+khA9cSLEQzW3+AhGTzqi9OrGPsjQpxby
IFkJyfwhoYPvxtsmu+AFCVXsPLerPtZKS0xEwwe7RjyrvqhM3OyurKZgL5BERX/X
GkV6pKTVVNrQaZb6uoxLJKC9wvzVgwll2EMHtzZF/Ukh63paQ5uQMxdDPX5wBU+2
C4emXgxn3CHuwG5TwXuJDZh88O7joUZ8/v+xHaIidhgeArzak3Y=
=hrXK
-----END PGP SIGNATURE-----

--pubMtLNjbcZBKAgt--
