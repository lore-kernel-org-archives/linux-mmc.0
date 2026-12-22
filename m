Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979777;
	b=HAGJn4ShEmqL1E6uEQJrN9S9Lewl7Vgz/6c/nMeaUAoifKNvA/o9QTyad28q3bnDd5Dh
	 I+FWXEHcSOdq2H4WNuBUBrZp1DTRXYzwyqCF50Vo6veF0T7Nr8S8VxcSeQK0uulE3SON7
	 Vd3KUtFOiNUBWArjUwaoqOg4+93AsMLvr9exfOGe6aOjEs5Wj6BxcXQDa5SSSN1+4TOXn
	 ZaLIBLwLVSp6UWwO9Ploit1o6K30SFx6qkuP3J2uNAgEG8sXYdD10u4A25yaXKg1JtPiE
	 zBYManJXy4Qe3Kb2sRxSn2Svc7Gbdr5iY+Dngk4pfJ11AJuA9IYYXnVq4ZDcjff2/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=b6Ip2XejlaPfwNkNLuESJdEf96mkJwBFrXhNrHO5pVI=;
	b=vn40dkRqGh9UVZ0VWETD0lC+IpLHhyVj7ky7h+1uXnIdR3rIk5Z/lRz40B0svbsaOw9W
	 nQjTXxrIaqVRCcayxqvnNZCItnFioSK0ctlWJw6K5KS9L6rpAKaOJJkJhKt3NCCXJZMJ5
	 dHQ7h3vWWLD/tkjFu7nV72EW3eq67d38YFwxPBqEOTGZz+MHOGGgK7ahjvRifvyWnVFaA
	 NdzYLj812QbWwJdd9Rdiu4YHlz8TAEmHnAsfaa1Tsdv0y46o+i1bTk22nyBZeALu42fn6
	 an7R6WDPTjewwjDHfDmKtpCoi2oaXAn71bTduP7XlE/HTctNaqQLk7dhApLfx5uZZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=b7xx6c1J;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C57C606A33A
	for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 22:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C57C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=b7xx6c1J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=b6Ip
	2XejlaPfwNkNLuESJdEf96mkJwBFrXhNrHO5pVI=; b=b7xx6c1JfWx56FpjCVyL
	7NVevb82ZqDnE4+RX6Z8wL1hWKEg5XoOn0rDxZGrxMdRT27tt1CXxljrmc0y9E6C
	GPhCMNOcMNm/LCq9WV/ESu1JEgW6pfwlRkOpR6vHYvB61YUul6wza/3oTJXd76tJ
	rkAozTyDS9FkakiPAZtCWTpY7ZissT42I0TjNXWbSn8TLF5TPZa7Cshx7dOiggaE
	8L1NPI7Fv7si9BDCbOoSmFwZc3k9qce/9p5DmE/ZE8W+IhLrnSC8qTRqGlAwfxY+
	Ejv3tSMmhxmNVhfVVUCpdp6U8v9o8rpHLyZ6MgE8MzEZpXEoUlz2Hw3BcxJxbXkp
	kw==
Received: (qmail 2223412 invoked from network); 22 Dec 2026 23:49:34 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 23:49:34 +0100
X-UD-Smtp-Session: l3s3148p1@khjAyUBjbMsujnvT
Date: Tue, 22 Dec 2026 23:49:34 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v7 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Message-ID: <ayr-ffZNgO1DF_I0@shikoro>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
 <20261217-sdhi_hs400-v7-3-16833f932065@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="jbee/6AGLapwrh20"
Content-Disposition: inline
In-Reply-To: <20261217-sdhi_hs400-v7-3-16833f932065@bp.renesas.com>

--jbee/6AGLapwrh20
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 06:39:38PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> Add HS400 support for the RZ/G3L SoC.
>=20
> RZ/G3L needs a second HS400 enable register, SDm_SCC_HS400MODE2
> (offset 0x020), alongside the existing TMPPORT2 path. Add a
> TMIO_MMC_HS400MODE2 flag (bit 16) for controllers that need it.
>=20
> In RZ/G3L HS400 mode the extra internal /2 divider in front of the
> SDHI core is not used, and only divider setting "0" (SD_CLK =3D input
> clock / 2) is allowed in the SD_CLK_CTRL register.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--jbee/6AGLapwrh20
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq/n4ACgkQFA3kzBSg
KbY1/A//WPtioIqIdSA0MwRYE3LD3459CoASfLAcOi0/QN5V+WXEjBhSaJUjG5El
W1sGkdVSEsLnNAdmHtqJj9fpKQI1iIzsT2hbyYHqjDqzeLuPvva16f8xWnTXzGvr
n2a1LlCxdT0khvkuTqqA4pf5iGGY2fx+NdGDxqt97JhpqR3DXz13bg+VNod1nS0t
4zkkvcOfqlF42Ugta0sMRG3Pfa4YmdoB0j6bQEOfCc+kRwchTsyKvN5ganiynii8
aH1Z1b7Uw6sTCU2xPu/biZ4cHT+akdM1vUJp+UyYA0+mGNohSJe/VnS7eqFca8JC
fPA/s6Vw13tHyAvRdVIQbWFDhCmHVDa7bHtpqiO23WgM4nWV6K8RdcbF07zo5kJQ
G4/V/nP/Bnuygy73CPc/yecFzCeCTu7S2jIFeHfm0qfmxGSJ9FaZqceJ1yV4RjEt
K/i6SDrjkLQ91sKzTV/y4r1dm5MLVXZpAkVOrrMr2SsJQ4AmEBfL0CwvXWGre4+7
BrCaud6/vXe2YoKzyva0CFWb90b32QUgEzxxoSm8DYeO05zyoQpcrAj46H2YxIP5
3SlB8mhkzMga/UQBT1wf5qC7r0UDTK5Hkff5DAX3Mm8HxRbxF8Xm5M8TLacInS12
660wF2G4agrjksDn01MYS8rNeHPIO0Rn31V8aVlQ60xx9LspM3o=
=cpqd
-----END PGP SIGNATURE-----

--jbee/6AGLapwrh20--
