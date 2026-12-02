Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234810;
	b=C6iaQKUpFiDywgyVOJSw303HH0wstCUWXJ5zVwzXour38rO0rGYME6XZShsbvywjk7pC
	 rjsmHaiXIMn9UR8RNBAlKbYVTMc6ImNBLZcqmyPJq/A8OrMFl27vFdmLGGeJdXG2quIt9
	 ZJZcX058x3A30CAK3kazKHssopkDacuxRjuPZFbYH2kL1UZHuxRqLhCYHJPIBLO6h9QHr
	 pl+4g+gxiRBNxbT3C6AV5jQLnOohF85Wc+onL3z+GSTx3aJ7dGmhlfAGUSmM+2APFrpPm
	 lusCjCu3K4AY+CnNDoG4Udx/NIumKKGG/M0v5wEyw2lGPtBJtuFD4r4wPuHskptdMew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234810;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yHrhZbqZJM8R8TbJYWI+YDAqFmuxFBj5Vw3RfMD8oyw=;
	b=n2bDY846vdPYNAu7R+6dSm9kMBQ3A5WIS3U40pKekVQXMvt6aiEjWsN6C71hJ0i7ZglX
	 k2ixfe7AgahvciWgdyK1oxacn+rHQZ/bvvaM/3T1fwpzOOwvemMZcEqc+gZb/c5qN8z+B
	 RDcjp9YXhi6xX9Lq3kPpxSUdOdiRvunRDQeLQXDGSR/J2sC/fcIQErDjM2uslgCIJsCWN
	 ecOhKfMGHa9QZArk2QcYT14YeDcPR31qQvMUMtDPvtSXyso9e7CSZ8CfymZ1m7V1D76no
	 wLQWlAXnEMyt2l1hxAdFyFhTxVYRS9XZyU1o14w6N/0fvDuUVCmoU52IVVMNv3nx+JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kM3f/QkZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C400606A68A;
	Wed,  2 Dec 2026 18:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kM3f/QkZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FDAB1F00899;
	Wed,  2 Dec 2026 18:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234809;
	bh=yHrhZbqZJM8R8TbJYWI+YDAqFmuxFBj5Vw3RfMD8oyw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kM3f/QkZMsNMt5gkHBE1QZiltY5EfmeP+dtGyJbEDv5fooTwNj+uuyoeHKwDC5lm5
	 YUOc0WP2GIQSfG+u0sHoS72aIBvMqCX5K5q4G/llv4SCoWp872IlyotK1W05RPwwH7
	 iydzA9C5GmXpsgMVlDg4Gv74mbUWRR/aiIlUhxoKJtMq1rZ0AGSANHlqdxB5hFsGst
	 gsU/BVJ+sBdnIOghzhKYKUworw0OspJyyztx3qd6Mf+sNVUMjIwytzTegRrreUFqvd
	 5NR+LyVOKeJ0CfbvKJKtY8KAOF2wcUHMKc2+hBtaCJxsn0YXom/2pxAW/z8eFQTaOR
	 6F3LL+AMKvdTA==
Date: Wed, 2 Dec 2026 18:06:45 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 07/12] dt-bindings: net: wireless: add
 XRadio XR819
Message-ID: <20261202-deafening-channel-52fcdd72cb7b@spud>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
 <20261202103431.3727508-8-arthur@aheymans.xyz>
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
	protocol="application/pgp-signature"; boundary="POFxXQ/eH9ayg6e+"
Content-Disposition: inline
In-Reply-To: <20261202103431.3727508-8-arthur@aheymans.xyz>

--POFxXQ/eH9ayg6e+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--POFxXQ/eH9ayg6e+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxBeNQAKCRB4tDGHoIJi
0kizAQCQVVhKCaQ04onyfErfBazWhmQERgg0iRNCKa7jCw/cYwEAmIXverrTGGXa
nZJkNi3bkgvhyaKzzQ3U8Rer6znjfQE=
=x1Yp
-----END PGP SIGNATURE-----

--POFxXQ/eH9ayg6e+--
