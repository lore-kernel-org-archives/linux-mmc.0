Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537476;
	b=IhctGDvYx+fd50GQVBKsEIZX82KUUNK3MCYkGluZRxEsSksZ7msEUfIur6WVLrH9WeNF
	 od2iZoRpveHXI5juA++A91xQKE8u42GZnGEBr7ICcc1cfnjg6qB47PvmvqifArLed8Lsb
	 yKr4tukQAC2L7yf1UFh8Eq/Y9LJKvdf5L0qY3+3INnzc8iWvm1pmZTVuGDJ+e5J7VgiPL
	 Gf3IZhd7ZBLRplLjulqeYgDLvmj6Zmiwz7wMIS2WPXE8zKlNcW1cnJX0qOVwS2ktvqWRg
	 1RP10sC2ySFdgujdjPU1gcqMOFh5ZMui7CoE3HHQeV+NwwCb+a4HArqumQjB8Ril+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8tIGHNeNtowinQjNn/ElYcmlAxlJeT73p7mW8gtZTXI=;
	b=NACyFh1rJq3QD3XqY/bUsrjrpddG2ULGszud0YA/Iox27MBhU5XBWvfcPNUFK+s1GbhV
	 33MfJaZ9pAVVLWeViMJcFA3FcU47C1UYcYYhyMp4FLBA0XQVW24s7LiGz8MQpe8x4VH/5
	 QhxmI3mgVGVqraTKto9AN4xRJhUc/ZIsGrzQMDlQxBFXxdeRXYeG4fWJxOIbLbINPPfCx
	 iJhBHI8U4BUf0R90p4EmNZv2IjJEg41squQsi8SAYLiyxHbwyd8+ZQpacJ0PyAEczcsUa
	 fnSkHjzvCZF7uSHv5eipZP+foZ0FI0wj7lE4wuWwxqFXM08QxkuRpD4kGl6tsaHhM1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c43zES/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32BE606A32D;
	Thu, 17 Dec 2026 19:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c43zES/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38AB1F000E4;
	Thu, 17 Dec 2026 19:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537476;
	bh=8tIGHNeNtowinQjNn/ElYcmlAxlJeT73p7mW8gtZTXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c43zES/Fa+9WQ2eauhZqlny0U+SgPyrYmNiZwzA8CSxd5U9BZAR4gi757LFdRWYE/
	 h7QmuAsMUYLAF5I8VtmPjRJODXX2L8BqCFYhhNG538trMNd1BypMslsQu8VHt2IFZt
	 dmeAFqlfDZMAAL7RM+qbNK8j4s9kkVPRA7m5+c+neVDS+1jMBanodfNjw+UNyT9VNg
	 ZaCOdYcbzr288JYfjGLu8sNqX/hmZK9eHtp7l/a47S3BDBCeBDYXZF1rmR+D6cm8eT
	 8mbMKYaNTip3xm7XpKjnJvHzksz96qGtJHB8jrI5wKJNlwEzs262mmBGD8lVCwC4ZG
	 ldiH0JyeDSp0g==
Date: Thu, 17 Dec 2026 19:57:52 +0000
From: Conor Dooley <conor@kernel.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: mmc: marvell,dove-sdhci: make clocks
 required
Message-ID: <20261217-copious-lushly-8ff5e31f7454@spud>
References: <20261216-division-muck-85748442da43@spud>
 <20261217155652.552816-1-zihengw03@163.com>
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
	protocol="application/pgp-signature"; boundary="KqfXtBvancP2sA0G"
Content-Disposition: inline
In-Reply-To: <20261217155652.552816-1-zihengw03@163.com>

--KqfXtBvancP2sA0G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--KqfXtBvancP2sA0G
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayQ+wAAKCRB4tDGHoIJi
0nKoAP9PXqQQYjM30F1UNxmZOAPOXx7kuhRVGUu3i+W8lxAhMAEA0nogu51LVXA7
wjtYP+uxgpFkrAoUxzrvqOn3kCFytAk=
=ASjr
-----END PGP SIGNATURE-----

--KqfXtBvancP2sA0G--
