Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234828;
	b=UEYTm3H1udolgDEQvJDi/O2qy0bXmeoNvvGs9WQNw1Jwb2PfroA9//vgWBV+i2pYpNUh
	 xlXcibMfq0ejsk/z6AJ3jdqwFE24jr69RezHBHnz1EsbzHEFSTRxtOCXr45nQT+4QnfQF
	 oTXFbIeRJ4DDo0ebRlKShZ4+1noSvl1aOafs1MS5GWb96RUoEK8mqbX4v2Edr27Y31ol1
	 tsMGLoHDfmMz4vO7Zv4mnAZva1lrQicOvlfk36HcIRm39L1ybW4n+5QgzvwxzOOkFob6J
	 sokaIazz6t51ktRQixGV8L+002ZRiEzCHu86zkaABO6ZUXPaUrRdZDUem8/NfUNKTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234828;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bzpNvnSj52pT36A93xB8Silww6ZHiTg0xwaj3QOQS8U=;
	b=WZakWhDyz+JaBZG/Fo54/d3jPDD86UyVTVbd44vAWTjsaGmb/oCFpb5nlVnJHJf7INWC
	 0XYV+UbTq5MSU8BhooJY+7jbGdzSY8g46CcZ25MADZtvlNGqBaZzMh5fn06f8+qKJb5bK
	 wNngca9V/xoG2oLXg9YSPOgMtNyhhkOkK+Vq8wZc0LXo8eowpScbrb+idViyTS16mFqYR
	 a41ziZXjA8AoKK+bHF8F0Tqoiv3KSVKQePRPUwvACpX64hzNnoGVk21pLPRrg9nZs7Se/
	 SWJD9BBpwmWxy4WUz0Z+MTKISVt5ZHoy5YyNG32HCBmpk6Cno6L4P84pcckSprVRCAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyL2H2Kx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3523606A699;
	Wed,  2 Dec 2026 18:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WyL2H2Kx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC421F0089C;
	Wed,  2 Dec 2026 18:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234827;
	bh=bzpNvnSj52pT36A93xB8Silww6ZHiTg0xwaj3QOQS8U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WyL2H2KxfXKENBh4y0DKRh/FyciaDuFS/bPWZDrsCXkxK/UW/LJGCM7wGNrqUHtl0
	 kGBiAqCHrf4l/HjI1dbXiSxRF6byyP9rECkg/leDJup8Vu2w4vBbXssLS5JaNGR1o1
	 kWmkIxfnQevfGHpx46EYor0Y+8edcjA3xV4VT//R0osGhqfJFkNTkrTGpAoGp+iyKx
	 zW8HdulnP9rSOj8pL4ACom0Y29W2IctOuxH3FfHNNqbTlHpSvCCme9wy/Ici3hPZjY
	 xVZM0+43tR9O4sj7L0N3ftY2IWFfmey1NK40dQGp1GUaklsMK+IPWhhTISBMCXF7ec
	 Q3a8ar9oi3ySQ==
Date: Wed, 2 Dec 2026 18:07:03 +0000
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
Subject: Re: [PATCH wireless-next v3 06/12] dt-bindings: vendor-prefixes: add
 XRadio
Message-ID: <20261202-manicure-backed-2e90db90df23@spud>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
 <20261202103431.3727508-7-arthur@aheymans.xyz>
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
	protocol="application/pgp-signature"; boundary="anVFVEO4Y6RHnhV+"
Content-Disposition: inline
In-Reply-To: <20261202103431.3727508-7-arthur@aheymans.xyz>

--anVFVEO4Y6RHnhV+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--anVFVEO4Y6RHnhV+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxBeRwAKCRB4tDGHoIJi
0mwRAQD7cC7YBQfoOxDnpugdTfkt/UhSc4pJC1OVbGvZpLLGhAD/U4qyudXfgK2m
VJXNdABhMCsS5N8LvqvD7/dKMazH4QI=
=KnlG
-----END PGP SIGNATURE-----

--anVFVEO4Y6RHnhV+--
