Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149263;
	b=4bJRH1LnBLxSMrjKkG/vVxE5uYqrVpIwYNiyOhcB7bMvCN7hlwJgSa0lfdYNzjR0vpHd
	 5tLQCII4uHIc/6D1m4UIgA0x0HNp+EUgQqmzIfY54vjyGJAfv3bhNhfpXAtz3dRSznAFF
	 Z/CaDplWvuDyixnzIB7H1kDdeY5mixbXONB6eQtqZDqH6rwatDZZ3gg5aru4BTL5uJ2lI
	 NzUPqkiSsOpd84W/tg8vGFR3VtxXma+8HxIMi23REKt3S5ayEPXLbyhlzfk4EWxisxnKq
	 m+erkhJA43ZmVYHqVFj/McIA2IwQR2om7DSUCu23+tBTHsPWHTowCGaIX0gSWG/c/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149263;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A70weegJOumBGVagUjWDYfd3+iQPxYskF9fqe3VB0lM=;
	b=5RFw2fnYGE/JADkZjdyC6Lhz2170Zur+hBOMQaKnWHAN9mrOIgGwmbt0hg9c/4HnFvPa
	 nvY8B5UE9jyI3yqgYD2QtuJaa48X5HV2LXgfnn68a7tdgi7pblxll5Buxz2CB5xrOHEte
	 VBYqsgrTUdPz1aRKi7f/SwyEpzImkVGEvpJPGdtEgnudup+v8KPz3o3oN73AogEyKnmQo
	 mMIzjIlxeGD6ZL/NO5wz3yk6o5pGx+qzxU/1aalhGwJ4+2z6286meqLDtISI2IAK+c659
	 aJQXGGCaj0hVjnqlDbl7tNg17wxfKrOCEVZ1yIwXUnHaNJdJboxxXoO782A1ynNEfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3MrSN4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E72606A31A;
	Tue,  1 Dec 2026 18:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3MrSN4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D5F1F00893;
	Tue,  1 Dec 2026 18:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149262;
	bh=A70weegJOumBGVagUjWDYfd3+iQPxYskF9fqe3VB0lM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=B3MrSN4dnQaQ2gMa9sgLlor5DARW6e31RZB/Mjwykl//PVbXLpjUSgaZqy4COwReS
	 pr/u7UGxSMobmXeuN3f8ptBm/awnxm3e8UEBrfaI+Y4vX+svoK4ms0w/VVJTu4CE1l
	 ImBuj1AMxPPmn9RQdUvfVqduG9xBzwU3w4NOZpkGEYI5kFDOgtMNCgNpZcVdN5UgdS
	 Zpam8eVo7oZO82/uNvo/TfNhP3Byq6brUV39lUNELnPV1xuWA7Q+GmYibTNMrI92OY
	 jcMBLvOzF4D7pNlS36aFUWdwZApHC+Tvsk9Xz1iEnL7tQ1ki7+1hd3mbTIVEFo+lnD
	 v/Ecvo9YqUSjA==
Date: Tue, 1 Dec 2026 18:20:57 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add
 XRadio XR819
Message-ID: <20261201-stoop-dilation-9eb0563bdd6c@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
 <20261119175002.458988-8-arthur@aheymans.xyz>
 <20261119-cyclic-shoplift-fde1709c7180@spud>
 <20261201083900.1-reply-conor@aheymans.xyz>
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
	protocol="application/pgp-signature"; boundary="dmr+4aXTWkp2QTTv"
Content-Disposition: inline
In-Reply-To: <20261201083900.1-reply-conor@aheymans.xyz>

--dmr+4aXTWkp2QTTv
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 09:39:00AM +0100, Arthur Heymans wrote:
> On Thu, Nov 19, 2026 at 06:01:25PM +0000, Conor Dooley wrote:
> > Is this not missing several clocks and supplies?
> > Datasheet I found online had multiple of both.
>=20
> Hi Conor,
>=20
> On the Orange Pi Zero I tested on, power and reset are already on the
> parent mmc1 node (vmmc-supply and mmc-pwrseq-simple in
> sun8i-h2-plus-orangepi-zero.dts) so the card can enumerate over SDIO,
> the 24 MHz reference is an onboard crystal, and LPCLK uses the internal
> RC oscillator.
>=20
> I wasn't sure how SDIO bindings usually handle this =E2=80=94 is it enoug=
h to
> mention the parent MMC/pwrseq setup in the description (like
> silabs,wfx.yaml does), or

> should the chip's supplies and clocks still be
> described as optional properties on the child node?

I think that's probably a good idea.

--dmr+4aXTWkp2QTTv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaw8QCQAKCRB4tDGHoIJi
0hvzAP93BwotQe2c6+tFSovUwhrhG2VcsT++Rcrpn4BsVHWvogD9E300knZCurdZ
MTbsqMeQmnNBdDIGdrxv+9cI5jzypQo=
=a1cF
-----END PGP SIGNATURE-----

--dmr+4aXTWkp2QTTv--
