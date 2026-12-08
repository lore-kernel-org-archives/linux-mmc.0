Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723092;
	b=nndxQzmKFtIqFderMEziQhq0NCku8bnyXCI5hu5kTsy+/nMaaUbKu0cbupXrHMRKAdDZ
	 b5EI9T5TEKavt6qM7Y9vYEOiaJ+YSxVzXr67D4EzeujhGggwFYh35bAfBTt41mHaAxNNf
	 MSaj2jjZdhJm7PXDSD1kg8azStSdMsixLYv2Dl3gzDmMcZ+FNqzc0t4+3mBszoPd6gxBw
	 pU6cHGubikosoApT4nXOt+ZrFM5e/p0yRiY32v2l4BuaHKGVp9yyAsMIuRrh5kpS0R/B7
	 RJZMpkY5wP3GTN+KKDbW3vXsEGlrodQk5AJ6Bcp/Xw6UlBFNBP5vf1FuK39o+jutV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723092;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3Uc9WSN5RiVJbVpceyftqPUR0rTJklNiCQt3gasqaxc=;
	b=WQu8oKpbRdcohGr+ldMRzAXENQJiMGjRfqTEtmgyzhd3iV8HNlhwshmtBYH73zl63Xu6
	 UotMo5G8LL/ylGY26mPBnKK5PpM1TEQtZcEbeyKJj7UHwJ/EfttpYjCQoFTi7oNBRDQKS
	 leuL197qKfvjnHloHMjwlQ5y12hFoNJ0qJ5YLyEd1wGMYoFUEAd9Fa1xuOicXEuwdcg4C
	 KM17XHsW96gbFJYor6o+NKP4FHC349dOiatZmMqYKKw/JBd4ZyPQir5n+B5ra9De8g8+7
	 hdbGJFlBlNdLBHGzV2797NhnmnZurDcPuENcjNhH2rGTAPQDce0TiINNot62fQMi/0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kOBC+zx4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFDF606A32F
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 09:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kOBC+zx4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=3Uc9
	WSN5RiVJbVpceyftqPUR0rTJklNiCQt3gasqaxc=; b=kOBC+zx4bTMiztjwVjbw
	96f98aRa95jBeBTnmsDhkAV4TsXnkypSTK4Xmnsivw36qL+eZkBhC5tH152PZxdN
	6fbRX8R5O1e096Q9dJBtsPcQHHU7zMf92vRIYSz4TE5zlv5jwe19IQ4wYES2Y4ZV
	kdSH4e4ADwx1xwfp0QPC+I39gjJK1Aj0v4pzJrn+LjTnM6jN+RfxQfU/nv3TPPtm
	NiKunqpK3lxlFfYORNMHrBnjN7IPf99IKpFhRWWo7tB3XiNQ+lnnkzQ3XUKN0bk9
	NNPysRjF51sH2Vvf4vRtnz4c1QVGsVFsC+AxKEdAASsdwLN0DhWaPDV5AGeBRAg2
	UQ==
Received: (qmail 2244653 invoked from network); 8 Dec 2026 10:44:40 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 10:44:40 +0100
X-UD-Smtp-Session: l3s3148p1@K3n1MBxikJUujnsb
Date: Tue, 8 Dec 2026 10:44:40 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v4 1/3] mmc: renesas_sdhi: Save and restore IOVS across
 suspend/resume
Message-ID: <axfRg66a93c_oQ3G@shikoro>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
 <20261124-sdhi_hs400-v4-1-df452ccd9bca@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="OXG8xhshb2q80RmG"
Content-Disposition: inline
In-Reply-To: <20261124-sdhi_hs400-v4-1-df452ccd9bca@bp.renesas.com>

--OXG8xhshb2q80RmG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 04:31:19PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> The SD_STATUS register, specifically the IOVS (I/O Voltage Switch) bit, is
> not automatically restored after a suspend/resume cycle, causing the
> regulator to report an incorrect voltage on resume.
>=20
> Fix this by caching the CTL_SD_STATUS register value in the renesas_sdhi
> private struct at suspend time and writing it back during resume. The
> whole register is saved and restored, as IOVS shares it with other bits.
> The save/restore is only performed when a regulator device (rdev) is
> present, as the IOVS bit is only relevant in that context.
>=20
> Fixes: dcbce328d3a2 ("mmc: renesas_sdhi: Add suspend/resume hooks")
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

I am not very up-to-date regarding PM, it seems, because the used macros
here are new to me. I agree, though, that caching that register makes
sense. So:

Acked-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

I trust Ulf and you for the details :)


--OXG8xhshb2q80RmG
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsX0YMACgkQFA3kzBSg
KbYbSw//dsv/avThfBm5xgqNVVGBOkF4uJvTmiUb2nd4WzO2eJVe27/CKVIbihzz
713F8uqeQILN0gnDSCAoe1KU/xDQRkjlfqZPVOqh1s/qJE0mO2n0TIdm46ouRm4a
wQs3FqbAN+gOY9du1zarV3NMM1pV1uMR7Vb61F8ntZaakVQ8emurr6B0CdZ5QvFq
2vGSmt1TOtatYGVp+WzKv/UvFipAx6/Fyd8gHXvb+0mJZ4moAD8y/bBnIgQMKJJT
kBufAHQ4FDqGKxkk839lIhMky9vM/kG4/kFg3b9Ur6ru074Ni8t5xEpJpy7bC4NV
R4tM5ZL9kVBpKlvpdOithKAmmnP+KdE0SSOyu7/Kr8ox+61PhdHrRZ+GTQh+S+Cw
CvYlvFzvaN9kE2ORGT3zyS4tF+QVzc42BfykUt+FEMeIhjzLGUWESVuZ+edGk4lo
+yTCeSA+yLLOJ/fYaTm+HpefHVsdKVnpkdoobkfTVOnjUbKrcIx3+BbaaLPzr798
h3cnrG2ZsoqOHz3KCLdOHVkYGoOm3QdGGTeeD+/Cks6Ri/gqi/elgGfEnw/N+pnJ
zwGWzA2uJlTbDDCGVfdtdzX0u3T4qpEUWH7RuexQyMIx/oTC2XeN62viRQzqToCX
dTcZCQpT1pOjD1F0024NuAfczvoVlz2d9WdOPT32w9NT5ZkJUD4=
=tJQ2
-----END PGP SIGNATURE-----

--OXG8xhshb2q80RmG--
