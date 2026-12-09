Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809762;
	b=EgwfPathHUsDJnRXEhn5nhqyQC1b0vx2KrGKR6Aa9S/yCsXPUY+bqVCygNyr6/gk7/UV
	 liwutu5Db6LZaDx3gcb+VUhyIi2SWygXV3SJA2JgWaGD4Uhrqc7IyWIcKy6ZX920MY1L2
	 kZGMOHszMyeqpNYFZzBE0eu6j/KQE2/fyJnYOJHauDGGYgp06u1tjq0PLPxNav6VcbkAk
	 0k89ZaG6t3t3p2U47vfpH/lwrlp/ePWg5TudS/C9fs/6MS8owUPc00+IZWFBY2EaeWuh2
	 MXF6ENTcRBaC/Q1+SvC68jGNGS/PnWVuxgeo457s7GPu+H50KFDQ7XsHazZxSXtEsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809762;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+D1eW3PRfU+KiiIakNFMUF2sX4U2w9IwwbyQ/R8Yg88=;
	b=2CIO1JvkiaX9QnbsXi2pwFhi4veutySFTESVFGBn8vAEz7ck2aYGtOOyhjrOoQ1C4zUl
	 9vKZ0CkPk1bEXxwZR5B4W/l/O+RGFsqh02ByHgTGALVrhQQolzO570EIS+ZCrnFAWXCRa
	 3kbl6AaDgJzP5Sqg1zIsMOUnFChQAn5j9Q7w1cAChS0NP8hjEe5l0QwDUwHTWj2BtNxPr
	 lgUQoWFTxsoDXpCODKXlT4NN5wPVCFcgq4+ob51oDVh2mOSL/7sZzAi+H1o0xIXq9udXE
	 GsYzs1hVosmpTuqXEZbeKpuGWihFaexSdlLvq53sbqjgU7A03M9s4WwHqSTzIi8LNOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="in/eOUxv";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD74606A33E
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 09:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD74606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=in/eOUxv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+D1e
	W3PRfU+KiiIakNFMUF2sX4U2w9IwwbyQ/R8Yg88=; b=in/eOUxvs92yFJWDbxh4
	a6XsWiox/j59UQoVxXgblEOWL2mqZmi7kYs/1+0a5iNmUSCvefgydNftwff7y8ut
	TAHcNn0ILlICRbfqNUoSQK1ff83dE+/JIiTC16rghzJPHJQQog3EgovsIujh2Owf
	k6v3WmJUA1STcmdT4THngZkwic71ObL+sCF6mArWd4kO2S9rYLNved9MmkZH9Vls
	TQhODMJSJw4BTY8DMLOjsi6RP8uS6n6mtsGuKO9wR0tuJ/UqPVIFHI1tOvDVAZCK
	uDTOMdyBXMDmEBXkldRfKxJ7/bzlbdOLfugLtcNpGNFjyfL+v5ZILrwgs2Z1j2nN
	hA==
Received: (qmail 236820 invoked from network); 9 Dec 2026 10:49:11 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 9 Dec 2026 10:49:11 +0100
X-UD-Smtp-Session: l3s3148p1@1y/tXjBi6IkujnuP
Date: Wed, 9 Dec 2026 10:49:10 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v4 0/3] Add RZ/G3L HS400 support
Message-ID: <axkkEiat29MCW4up@shikoro>
References: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="QTJIgK9Ob8UIoeW2"
Content-Disposition: inline
In-Reply-To: <20261124-sdhi_hs400-v4-0-df452ccd9bca@bp.renesas.com>

--QTJIgK9Ob8UIoeW2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 04:31:18PM +0000, Biju Das wrote:
> RZ/G3L SDHI IP support HS400 and HS400 ES mode. This patch
> series aims to add support for HS400 mode. HS400 ES mode
> support will be added later.
>=20
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Just to make sure: did you test these changes on the non-G3L platforms
like the other G3L-SDHI patches so far?


--QTJIgK9Ob8UIoeW2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsZJBIACgkQFA3kzBSg
Kba8qA/8CM2Ayl2AeuJn0semNQNDA9Ojd3qoURMSscfM3wuRR9yH5uEMtINP5AW4
wu+vGImF7Tb5DzdZJF1WDsuresDrkzRWxhD2MR68cHn81wgizb4cKoFmjywDY53/
w6lgijkDhl2r857nAqnuKZyF/JYvMGArn7Oxnd61ddZFLExXraWy5dEO8dqLKgdQ
Sg79P1y0ttI6A7dtt9p7TtUKOTmTxCMpiCr0x7NxKeGXbgCFfFnTBJdmshkfHBfk
Ep/W6tDPCVqYhzMmlCWmCXbDE+3tXvaOxUE9q3UMV6oj+92FLI95+uhwCmy+juPU
zn2drhnSAasxKFvyItcLgtIjBZOAIoYoJO+1rF9CAFq6iunmh76D3IPV5JWnHyiG
BlL0iBKTwK2zHbkMbA/UgdScFjABT7rs+tlvT8cMlxHrhNCpbjN/tCiWQhZy6GuO
hHNbQr5OfjTyKB7BQKdHDq7XUG9j17cgeecjwohf3k5qU7XgHQfti41vFj3p2SDe
oKb/iQFhkTJb8vl9qVBNG4pd4A0Hv4ZPFsKrCEABT50AOch7v6uV/lPZunBYdtqi
icshTVHFKQNCMn9DibHYK15ZSq0bVt6OYj+ktejiCyTft8OZ10V4IEJTtg19aRVC
7nmaz/E/wpTu6YuHCe4rcKGVj5nJbNCg3Zw6C5OO9jRMUdQy8/Q=
=fox8
-----END PGP SIGNATURE-----

--QTJIgK9Ob8UIoeW2--
