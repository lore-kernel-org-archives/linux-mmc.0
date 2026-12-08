Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735305;
	b=o6uZ5EtRVaZ7QvwxgHgAjO0px6WttLMPDdnYuM5RABZ3cVAUIGAa65q4cVjAUSlg+8Rn
	 G1xePdqEM42AaYEB5j9uHZySw3FJlwcyfdpSOs1L03fL6MA0QuN5oQ1TOYcq5i5qvGMtP
	 ke4o0CzB9LPWdM6zXnTlQpITwZs1o7Fd1hZygkIHUBLjJ6TuIQI5Nk0tZk3WDTTB3nQZ8
	 CeAFEacGgq9g0F2+bSghLOoEJO9DFDAasz/sd+b7WPNs5APmVLdvvZw2GJvqpN7aWgOuo
	 TGMyi2TVTl2zkkTcg0ShOJ7Z875dDGDk+mfJNSUJ90kQWI7F6LZTIutwO1tPIFkztbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735305;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=x76nJAxFLit8IJgI8gGPIpCrt20LrVBqenqta2cHSEQ=;
	b=N8UTX78Odvs2tH5U+HubhH3CVub12dh82CvevqeEmcqsp1OwloQ6KgHVorvYnUyN/J2I
	 0Nm55rSvKuoTxZ2185fzksxyFpyS0kHPG7MlLrjSTbZ6TEoUjlCK5yX3uo+/zWjYynYEu
	 t023M/HfT1B5Sj1v+170/IdvrAJc1ejcMmqbSrUTQPUpHNQynIE2Hi2Z9K1JDKSyM5dNR
	 7ZlnrbBWpnB4Wj5YwdfziRwg+2uNKHVxfAkTlcTyDaU1boxFBIyk6KkPmq+OQBWUNOphW
	 ZvblgR12hqXdmwh6GQhde7lXzV5Ie4VcmC1VibYnBzQ1LqkWXB0EAiZK1hBmoQgxDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LvgS4C5E;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9B6606A32D
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 13:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LvgS4C5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=x76n
	JAxFLit8IJgI8gGPIpCrt20LrVBqenqta2cHSEQ=; b=LvgS4C5EdTmZZlwRJC7h
	wTMEMtv/bTGumvT4ZxyRCEPToRTTjEjV+1wl0v7jqAaBYIVqSbo0f0ZeiOxys4+f
	kqIM2gUtMdsBMvF0MbZ7MkorfoCub6WacEVwcXQZjNaL/LGURQec6/yxrHRUv2JH
	FY5YY4IR3sH6rJYVYs5IHjLyfVHB7K1ZusjCTyN3SjBZ5gqg3LbeghwIviqNO9ZO
	codjjSQOOF80VCr2EL9ONVaMRI8VflMPHpYR2YRU0hw9jOCJUH/rB8U+pGlosWbS
	EIQ3+AmiAAaa4h5DdzBuEvLMxcI60Ok2xd1y3RjXyatDhLN/OMSQ3V39rPv8iLa5
	6Q==
Received: (qmail 2313038 invoked from network); 8 Dec 2026 14:08:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 14:08:19 +0100
X-UD-Smtp-Session: l3s3148p1@1ulCCR9ixokujnsb
Date: Tue, 8 Dec 2026 14:08:19 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Josua Mayer <josua@solid-run.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Phil Blundell <pb@handhelds.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 12/13] mmc: renesas_sdhi: Fix SDIO manual tap correction
 in SDR104 mode
Message-ID: <axgBPsrL-DnP9gzt@shikoro>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-13-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="vV7pGtcn44NsLJ85"
Content-Disposition: inline
In-Reply-To: <20261123191703.179283-13-lee@kernel.org>

--vV7pGtcn44NsLJ85
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 07:15:56PM +0000, Lee Jones wrote:
> Commit 30fa7d53afd4 ("mmc: host: renesas_sdhi: Fix incorrect auto
> retuning for an SDIO card") switched SDIO cards from automatic to manual
> SCC tap correction so that DAT1 SDIO interrupts would not spuriously
> shift the sampling tap, but exposed two logic errors in the manual
> correction path:

These are two seperate issues in my book?

>=20
> 1. renesas_sdhi_manual_correction() checks !priv->card_is_sdio instead
>    of priv->card_is_sdio before ignoring DAT1 mismatches, so the SDIO
>    DAT1 check never executes for SDIO cards.

Looks correct to me. But I wonder why this if-block returns false (no
retune) while the comment in renesas_sdhi_sdio_irq() says that it must
retune when an SDIO irq happens? Shouldn't it return true? Or is the
comment wrong?

> 2. renesas_sdhi_check_scc_error() already returns early when running in
>    4-tap HS400 mode, yet still passes the hs400_4taps quirk flag as
>    use_4tap to renesas_sdhi_manual_correction(), halving the 8-tap
>    SDR104 and HS200 tap index when writing SH_MOBILE_SDHI_SCC_TAPSET on
>    SoCs with hs400_4taps.

I need a break. I am currently confused why we even have
sdhi_quirks_4tap_nohs400() if 4taps are only for HS400. That doesn't
make sense so I am probably missing something I knew a few years ago.
I'll be back.


--vV7pGtcn44NsLJ85
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsYAT4ACgkQFA3kzBSg
KbbiYQ//RW+X0JCLYDzjVDH/3oXUQL/4a6s3+8DAkI/PaE93yVqbuzw/csjUJflD
625v9DdENqF2ON/42wBjIPDc0qJKjCXxkkPo7f9f6mGnBm65y9vl04zPa6sTB7nG
THnzQqSLK3Od5TcjuA6wi+gRnTiYSkza9NidUXtuYfFk+qS325F1xhu36Mf3uUzD
b5CBbIrXXNaoqIuh9TD5kZ9kzZ4YNjrAdfkAXGVvzgsPTZtib7owiIiYv4BQVSOU
Qkl8TUxay29H75EM5miB+YUddPxHcmyI6/TRBZQE5yvTnZglUpianLmAwABcLnQj
LYUKZE6IJgY5E4zSv0DtmMRxklTiFgjs2/ktZts7FvaXNQgVQtc90l8pJOKGbC0n
JiPCmOof5YIXRP4VBB9R8TjdxFz5bPpI5QUv7Ta4eKmMpe5JClkn/zPV+fHbhxnu
gok7/EtsPsfdZuOAqYIqCvF+PEXpwb6wRR43duBD6NkLOOQfLazxngwU+uh5rOTt
1aNyLObnevied0mrDg+Rib2ZQVGotxGEHrTzy1YFUNACFMECGSyoX8McB31G5XG5
J7QArmFusA2kzbPGqbRnyC/a/7utl8zqIeNq7GxpNvksWW2Ijg5Rf2kIQSDDawMv
29y130eYevmS5cvGu05JiRAcptKtEIw/rhvpabv5qcRHGWqZ+2I=
=C0Um
-----END PGP SIGNATURE-----

--vV7pGtcn44NsLJ85--
