Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978184;
	b=NvytWc+tvNblQWjocdtPo/LiQ8Mi9RMAstyca1pwrVlPA1n91C+ce+ufH9lt+r6XnGtp
	 xhtjb8Xanye3pwKRMpqKERblN2CqS+4810yH6ituw41laXfYLkO4rwK0ZNJBSahw4GkSM
	 vyc5l+us+aIO6YGksGOoXhwMj6vJ0hFOtZkxDwMBnVFwxWlTR/mVeJy9rBcKDfJvuz7co
	 HNpGJ5faQ1RzAvLeegE+dDnPV9IWzX/P4PbLZPxtMLR0xpu2jlTEcRspjgbNedvI1A1wX
	 5s/rq8ftFm7ijRozkJ9uYXzjOWEjY9xZji9UYag/u86H7dsQ8nCNk5KBewza5LzeQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978184;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6k8fqktKB4p4xWfAVHNjhfOTpyqf3wiX+DluebzAobg=;
	b=rvmczQ8uakArAGMPLDRNp7s0gScHRc/am9cqp7xn/cuTffNGITi5douIG/7ebevLiEyY
	 fnD7xXS1W3fAI7Z0V8fZET43sHHyBXfl/Cje6rbz0V0T5Q/F+nZ6xNLcRbfA8p21Mog58
	 EKOk09bumI2WQKh2jqFIcOYAlkso2Hyds+lsYchGomjP41a0Yce9VQNDT/yeGOvJCTTX/
	 gZqmsiB67zyUyxzNOzq4gnz4ftgH4AfgCMiGnXoCn2gAEZtOFW6cC+Fg0eSIGv2l+bxY4
	 ZGyKa3kD5PXPr24Rt0nW0voQyGjq2dbYP8nN58ArFcNefxGE/dXq/g9RprxoNQioyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=clIc7hrl;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEEB606A31A
	for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 22:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=clIc7hrl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=6k8f
	qktKB4p4xWfAVHNjhfOTpyqf3wiX+DluebzAobg=; b=clIc7hrlgWD5IpFSS359
	C0nJ7L2gug8db9lvjrxzZ+bOs292P+n96T3kNbcdgfCqPemyPY1jVMwaSRMNrNNQ
	LMOeiVzG8liJ7RCuIx4fELI0+l6GRoJSsoHpC5JkmcmXU/L1hV/dADaYvp/ZsUUj
	xohBpVHEjDmumyRV8QemJMLWqtdAFSkLSIZ2f8qM0fzMeiwgX9t3tzqVtFgq/f1T
	ou9ct+CdaR9AbsMyx0hZYSG5f2bRZAhBENRQ6zTyY7AWfyHUfKKRsfbIEbJWK2f2
	+2orUcj//yzKyY6aMDuS2xOoOISIqQKIVTSZnJUUQIkvYGqL//xpxElMBB/Mj3ez
	Pg==
Received: (qmail 2218183 invoked from network); 22 Dec 2026 23:23:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 23:23:01 +0100
X-UD-Smtp-Session: l3s3148p1@T4jOakBjhLIujnvT
Date: Tue, 22 Dec 2026 23:23:00 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v7 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
Message-ID: <ayr4RO6OqXxS6ZHY@shikoro>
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
	protocol="application/pgp-signature"; boundary="VkeF0jdbwaYoeR7c"
Content-Disposition: inline
In-Reply-To: <20261217-sdhi_hs400-v7-3-16833f932065@bp.renesas.com>

--VkeF0jdbwaYoeR7c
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

I focused more on the generic stuff and just glimpsed over the G3L
specific bits, but it all looks good to me:

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

I will test it now on R-Car platforms for regression testing.

> - Dropped hs400_clk and use hs400_active only.

Good change. I am glad it worked out as it is easier to understand.


--VkeF0jdbwaYoeR7c
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq+EQACgkQFA3kzBSg
Kba5tw/+Me7oMD6Z86rA2h3VtRqR0P8A9Ph12mpTwmj/p5lDY6RGa6vv7UOjdDJX
UUOBJYpyV42hIgZUYC1iiLwM1gWL7lKgFkAC/8uQkmNl0y09y2EOiVbFpAM77URU
nzzNN8NayfwhGQSm9gQ70JCgIEZ/oSpjUIh8VDfPYJ5IrN3TYLG1xyTznOroWZBe
dOOxWcclVnJa1gxITAjtrTVLZJeGk92gNpHzTvY9kfof4mrEAMJxEKEwVrzI6ZAe
pW6pe1ZxQzgYFqzlilH96yZQeoDQs4fG6nXNn/OaIQgu2B2J9SAWKtbnNzfbDnP/
YEIbSUR9Ir5qthW2ONXa/ET5sR9z/J1HiaZLQxdppMkVglFsAOdB44MsVADT1nIP
FnYDSz6rNMlYRP6hqvboqa+IU1lY1QAwfT/zbfVdVD/TX3/+zpUHiISemXgos89L
zIwdx8uCkhPwR9Dms86h/fdAXehLTVlQv3tQZfuHBMdMIRSCPZKZrvmmY09UhVOJ
XhgtxtLTsC9ItW50idgI7QH/kX9LnYgfFvQt5WoEGu4qlNPg18wm1EpEMrdy4SBv
y4/bcIYvwGkzefzVrs6o2Y4hYW3diQ2JDdqt91VRgoGEbVzR/0nGxMTMF33J2JcW
hc9BDSUvmkJ6314FbArW5u67bkwaESj7ZGTYZkm/VCOJAkpg6Sw=
=Lb0x
-----END PGP SIGNATURE-----

--VkeF0jdbwaYoeR7c--
