Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977778;
	b=aLThvje4pupAtGmXTFvhFvG2KIBplMGLlITUhcuCnJ6fXf1u1qiceUZdnl5Qcf5Pb/xV
	 KCSeI40mVzQC/GtsNQx+Qmplljyi/Jj8jNogYirS2+qY+yVRDnjMUsHCjeMVFnkxHpDvg
	 o2F5mZPYhRVel4Ob49IGUnzvVCoxnXv5LZP2PedgfSQdLVY04/T7+asSDw2CGExiQx4mC
	 B8/4YdF7XD0mk/Ydtzms66m6NP+YO23vb2/jfIxODQHEk8tsoEQIIUXGnfh0z/fb2YlHi
	 TAysSgwBQk8ELBGosf8UcFTEZzbkoZWj26Q8m4bUQHN2t0sZm2E3E/GHeXKWV84wKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lgdV8jRew088bffoIcIMvDafrzy67I/J59kmsDy+c94=;
	b=Gvvn11Cr/hZ7UslKtuxvcJ+nExpvh57lv/cOxppY04GmILXHg27xHSgk159PvFZSk5d3
	 nQfzE8Bu87zMJx5OyzDdi27bC/MY12u6tZFlpCOVemht1bQoayDHa4jLXpjZGIpWT9Ocz
	 /eSs7P8pOo7M3LRk8Wwa8inBF+69lDdqP9DxlBMS+FHE16W67xPERuzdOaS8yNVK9oXFY
	 TL8X9e3A73e83j35Zu3JLKMvYycAEC/Bab6MLZGg/yexNTJaS45Yj9xiIgg8KKreK303k
	 3MP0b71pFLJu/bGvDM9/VX5PU637gKBiiJJhnSG4cKtkim2eMklcriRcStAre0ZKOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=SnBX01HL;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C224606A31A
	for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 22:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C224606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=SnBX01HL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=lgdV
	8jRew088bffoIcIMvDafrzy67I/J59kmsDy+c94=; b=SnBX01HLZfLR5nman+Sc
	tr63D83wGsW9dcBNu5gf5tkHs3rzibGoa6Qc062pD28wh3nmFLot749Out4srUyr
	pZkgzOWjc5yYAe/CJ5YYbr/lkAk4UTnk5AbIDNbb8lUFNFRI1ZKyXcukg9FZu5Sj
	pfcJydSaXp59EspwXYBTd6sRKbdTeNhUp4+tPddTu6wtqmHkmgd78MFXT9kG55sw
	fspzrr/9YVGdCBqYOtLnXEyK15HBbmx+yXOWFf+KKRzecygsE8Lso57zHT1zwk7D
	WCD80XtG4YNlWD3sCj+pfeQmrJpSMIyIeadfePnH9esmeUyxLbUf05wgfPfOv4Qb
	qA==
Received: (qmail 2216712 invoked from network); 22 Dec 2026 23:16:14 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 22 Dec 2026 23:16:14 +0100
X-UD-Smtp-Session: l3s3148p1@VmmGUkBjkq4ujnvT
Date: Tue, 22 Dec 2026 23:16:13 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Biju Das <biju.das.au@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH v7 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
Message-ID: <ayr2rbRsO1pM5Orx@shikoro>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
 <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>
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
	protocol="application/pgp-signature"; boundary="pw6wobvqvaHoC5tL"
Content-Disposition: inline
In-Reply-To: <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>

--pw6wobvqvaHoC5tL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 06:39:37PM +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>=20
> RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
> its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
> HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
> delay and does not require the OSEL bit.

Correct, but doesn't explain what this patch does, e.g.

"Generalize the tmpport2 handling to support both cases. G3L support
will be added later, so with this patch only no functional changes."

Code looks good.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--pw6wobvqvaHoC5tL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsq9q0ACgkQFA3kzBSg
KbZ8thAAptBGN9gfIll1kzJQzdMKgBQC2AhTq7CCXWSslRnKEm2xbj6xSPL3Yh+y
mRWpiuEZ+h7Mswbws19rAA1ypNPXqZih5IG23BQiIuc23x3n6HP9p6zAcNeCrElx
0aDPqqOxXgWxC+2oW6SYkV5xdVfqJ7UteMtqjInL3AJIke4K90UYUQlcdaApGJ23
4E2rKjACXjV5570pd7XE1jHuloRkRmvG5qlnytAypIj9HwkFqM1YlhOYgxfxNIsO
+tm2qDYb45Iw8M9GMsMKiCYW3uPUvQAJ6NPZla8nkn2n2sPYbYaCuZEmTHEJ9G4P
5vGt6XBJYPM+813LH78K4ZzfdRroPwDuSUIxqj8ogyg8uDz24QYTMzQG5wH62Ia+
VSqH180fq0d3IphG8nbvXd7ljU+SWj7TPyKUhbfrS9gNCA/7GpZPaJSudKbBpXS6
RAUBoWmGsw1h/2lJ4ZwTo3ON/X+BBnk+Y375QNulqas5eDIux5JYM5p91kBOcVVk
M9CEwas53fyu1AlLxfDJ0pM1J0oXemzYmuZ7RA+iULG4+OK9YdiozBeiByartpND
tGx9s9hUlPu+9Vddtc5IXdpS3uO3HuCeTfHRT+c8OjpVBh8koNSdfyWm2xdePNe2
2um6TYuJAiuhlQzMZiuh2BNQFyInray0IrWOcI3e+ZiXfuqt9pw=
=olQB
-----END PGP SIGNATURE-----

--pw6wobvqvaHoC5tL--
