Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927555;
	b=0jnV+fGVerz2g6eObccRIp1C1URGls+OJv9A4s4gGgv0dL5Vb7oWDyXfatrm62OvM0r1
	 ULne9W+1LiNgi/Vpxoyq2l/ORmAWUr1llM/BGxcgBqUtfeJowPCkdsgqUtw0Rn6CLeDm9
	 PWl6LoicgVpS4fP9XR+3GEFG5lKW9IZZxma8pzomPRS+WInsff87oTptukVgJgeYysoMP
	 lWA4fDi56Yi8V2cNYwYi5G7qSl5z/0KBqzacmw5fbWnTZ5Hcc9tt326fldujTsUwQo7Yo
	 P1s5boackLT8UbZK41gSvfuzvxqSszjEhnxNg9xC4WiNKui/d/6n5od6fnSXDWtRlpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927555;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fJ2n259QYnENsDsKh+HKW0hk7zU+EDR05yxYP/cIC1I=;
	b=z9m/lHZfO8npnkJgdFVE2K1xJe1XJhOE2XvtjNj8dcpbZhjUFSZo+qoFO88GHEEZmqao
	 m29M6DwNpTftkE2ECRYutgi6/bcp7eYtSo6PIrveIfxb60yUtuE7DwTBbfmHuvY2/VMuK
	 WwvnU9mmi9oY+WxQ2fQREW/OaneZn/OSaNkAPqZc4H9qKevpwUHCC0bOQSq8CU4JYGigz
	 sWmJ/9WRMPL34mwr32PlGKQspCtDZHAKUrnM8XlrJYrMpuAWDNTolf+XVRlu8N44zVaPb
	 XOjaOWTUieMUFZRPZKUs5eo34KZ1Ab2guDZJihw9fD0v1ZfxzmGp1WLqzJ1lDBYgdnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gbI/Sxdn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51B9606A31A;
	Thu, 10 Dec 2026 18:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbI/Sxdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DC581F0092B;
	Thu, 10 Dec 2026 18:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927555;
	bh=fJ2n259QYnENsDsKh+HKW0hk7zU+EDR05yxYP/cIC1I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gbI/SxdnkjLdN4+fB8Buv07y8l2kd8OCaUmonCuOtORIITc1nOvi1Nwl6btXlJGXT
	 ko/idkNrGprDTd1PnvUHInXY3+PWec4UXzqtGnangw+97RE9ReguZgfh0FbewXpchL
	 iw+JFZCWFacPzqJq11qmYicFjrTLYbb6L17ZHA30zH/xlyISSBCiOp+AZN12URxeLQ
	 o9N7I6vF01u7uIzRwdret6zRamm8/WwcFvs3FanyOVnwm2jzyCMm0Ms25sOA5dcl3m
	 3xGq/Pq81CpqqDmvtj2ipwETEceqZiDCsZIQwKpBHbzvcPc23k3+h47hV0Ow2dzUdZ
	 YcmVGHM19CJsg==
Date: Thu, 10 Dec 2026 18:32:30 +0000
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
Subject: Re: [PATCH v3 3/7] dt-bindings: mmc: mmci: Add STM32MP21 compatible
Message-ID: <20261210-lived-sliver-f04ca833666f@spud>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
 <20261210-stm32mp21-sdmmc-remap-v3-3-025f882cf760@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="O4zX9rx+rCP6W/T2"
Content-Disposition: inline
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-3-025f882cf760@foss.st.com>

--O4zX9rx+rCP6W/T2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--O4zX9rx+rCP6W/T2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrwPgAKCRB4tDGHoIJi
0nxGAQDAsp+zrmuI/7OkMnPmUgCoOZ6POF1mgPEieoFsqDgPCgEAhP1wkqKBSOhQ
hEjvZ8Md95xkt9BGAMrE+9yDkax04wY=
=BrOV
-----END PGP SIGNATURE-----

--O4zX9rx+rCP6W/T2--
