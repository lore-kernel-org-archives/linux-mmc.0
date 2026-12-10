Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927526;
	b=aRBYcoOcyVt0+o9LaFQvh2cBSfAmNzPVA2hFivi2YnAvS63Aga6VpMxSvkGzwzHWaO8a
	 Mgroz2N4zdy0YV3ovpLMldUOybNDg+z6up3712FldkSoTVvqEHAQYpsAslMMvOtc75Ja2
	 8rMagfsdj6D3Zmrnaa0cMRAb/orVHSTY9nww5olxrM2APALJKiJZPZRqG46M38tE0Xu7c
	 fpuzP+ThCKPrPIRXo1HiJiSEujvhOSayLYA+EliYi8LPNo738MY8NxXEv9JRATN5oonc/
	 y+xc8kvXXi6izyU+SsGkWhlWEKmpups9WjtNCJ2blxz1cPqgYAH6YBtpbhNVf+VM2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927526;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ciPS77XKPRL7tf/Zh4oFP8GaOZ9WfSBCnwx9T5EZXPo=;
	b=Kpi2/3/JkfFzsqhLWjbAx4G3wH7+IzgaW4A5Q0eDN1mIJ7YmuzDTC1KV3WXUaGp6DbaN
	 eSHOywLkK0Bt5wMJvpMPEihbXzrwGCJUWTraRI5a+8DeNs1LmRdQti86Agdz6py4GH4oS
	 NO3m7rO447oN76MGr3vrvfoI3/7pkZTHKn2UQ0vPd8rVzgZtWeQpvaOJG6O67nbGta+ZV
	 rBy7xaSnuUYZylLN3aoyfGle/a1C5JX8cb0/qFYrttQYSW3QFPDD/KDaeAYpBioAZR+rq
	 V2JtibZYsYhuaGck0FEjIW8JNy+flrIou5ez5qieBNEIRZYM0JVzEN42AWrKEYEJYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0WSUuT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E069606A31A;
	Thu, 10 Dec 2026 18:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0WSUuT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117271F0092B;
	Thu, 10 Dec 2026 18:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927525;
	bh=ciPS77XKPRL7tf/Zh4oFP8GaOZ9WfSBCnwx9T5EZXPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K0WSUuT9LzFcZBhcTHgXQmu5nfP8cmWniuwWPTEgB4UZc2iw+z3E9XVSPvYSl1sMo
	 GkJ1CACCmusi138hTljn6rbYHE1zcqDD6e5WkfvdSkR7CS3uyMRotgzO/ozpzpBp+D
	 1/I8OAltvKooW9Ftvmo8RPzlq0kg/Qd3GodBU5P0g5Pn4p+D56LMbu9wBbd5XURyTP
	 GvIvG9aOCSczu8poM6auUqujOp1woS6CrSt8QOD/uhoKvtsvbUnf8+YFzc72w9WqZ2
	 hPY7parP9o+grNyRnbbOaqzGdlEPLSREA/rAtGBNmf97U6RWtyhB/47Cnt8NUuzDPb
	 kIPmQAspBxX0w==
Date: Thu, 10 Dec 2026 18:32:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
Message-ID: <20261210-moody-unwieldy-da05e25cf1e6@spud>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
 <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="szmRypIze5DQRTCV"
Content-Disposition: inline
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>

--szmRypIze5DQRTCV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--szmRypIze5DQRTCV
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrwIAAKCRB4tDGHoIJi
0kqbAQCezluLmrAIQTt1QeY0zmf8JKjItGXNRDnRXZs94qOVYAD7BHjxmb5HPkeo
D8uGzL7y6E9eI5udfEm3LJQ1stLZcwA=
=o8dT
-----END PGP SIGNATURE-----

--szmRypIze5DQRTCV--
