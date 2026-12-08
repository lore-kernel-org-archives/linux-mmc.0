Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732088;
	b=PrSmIySRcltMYfoqznpxYy4mT/urtnzLK0JDQS8+NYFtp5WHM8thZDKkxX4ie4KODdm7
	 OD3mEXSGxxqJ9Zfo/6/l2d/XSnubpsGxSjfENCo1Jzuu6NQkf7RtmhU/TdKvLenvG4pM8
	 aAh+mcpgxHMS1vjZDIOLm/RFfy3BjBrK3Fl2pQw4Ruk33ZYd8676qEl6fimcf1QwWn1r/
	 n/iCcLXBVUyJ3o7V2qYMwYUXT8/YVMlBhq/B6+TjTzNfGuiB9alyzxvlGPGW1xjUgWpJV
	 7GckERURQbQimr7tzCB5LHIM76TI3ln2oW/yX3psCztHL0Xjz7STnpT5ojWlEKlyOQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732088;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SdP1cRmn6LtkmtOETSzKJ9NRNClroOU+MwT3bCSZcAo=;
	b=Ip9LhEGGXVFDdTDwxk1xjNjwQTD9SbCgIWob4XKTnwmM7J8a43Gby9/dh/w09fbOsE4F
	 5FJoagPiXfa3xA4F97r6KpegYFlm41y02ja4OMwdHmrDkrQ3BnL+u3R1lxj3TzLZlbVFz
	 okYr98KzQfIiuwktjp6tHViNimu7vTyypBf9Ob6ubLbGUEcQckFD8Rqpk5IQ28iBGb/s6
	 ED9zJ4AJwLiQ8y8Y/meyIlY3fW+ZQ5/+sLXNCKdIarmgkVWg7FtNWv1HZ9BAPnxhiYqxo
	 81DKAeyX/gJiGsDzKXNZAanI2e9AqigrkPT5yRkRfHnppFTUvqgt11rg4pA3vHQ1agg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ZrdNNwuO;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A19606A31D
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 12:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=ZrdNNwuO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=SdP1
	cRmn6LtkmtOETSzKJ9NRNClroOU+MwT3bCSZcAo=; b=ZrdNNwuOiL0akW6pfrWe
	VTDDPvECK1uLZXOvW1GNpEPbokgTbNsvQDpmsqPIoIqcCp4ifXf1qVjviTTwn44p
	Tp2Y4x3M482/8h5f/vz1F04oTpqgJW3UQL4qyz3hGxJckOhfJTw9DrtESdM4TKZJ
	18GWaDKVIMS+JIUCBIPTz42R++j7mnZxcWNnUiKTBnXgO6ujlpbjKECiweYzghra
	Qxhy/WBJy2/7p/iG1otf6HEEgRUgoTn+EHAiqWmAqKwKuk6/7JqW1c8KSuz8wDDB
	nO1K+gbrOD8PIYuCk2HSTsoGkIPvR16LAJBLmDaJQ87LHcy9FMYpyv0uvDQbVwew
	/w==
Received: (qmail 2298163 invoked from network); 8 Dec 2026 13:14:44 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 13:14:44 +0100
X-UD-Smtp-Session: l3s3148p1@2ICpSR5iwqUujnsb
Date: Tue, 8 Dec 2026 13:14:44 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Allen Pais <allen.lkml@gmail.com>, linux-mmc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/13] mmc: renesas_sdhi: Disable internal DMAC BH work
 items on release
Message-ID: <axf0tORkxsKgsT3S@shikoro>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-10-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="AZn+sSYHeenyG40l"
Content-Disposition: inline
In-Reply-To: <20261123191703.179283-10-lee@kernel.org>

--AZn+sSYHeenyG40l
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 07:15:53PM +0000, Lee Jones wrote:
> renesas_sdhi_internal_dmac_request_dma() initialises both
> host->dma_issue and priv->dma_priv.dma_complete, which are queued onto
> system_bh_wq during DMA transfers and error handling.  However,
> renesas_sdhi_internal_dmac_release_dma() only clears host->chan_rx and
> host->chan_tx without disabling or draining either work item, allowing a
> pending execution of renesas_sdhi_internal_dmac_complete_work_fn() or
> renesas_sdhi_internal_dmac_issue_work_fn() to run after controller
> clocks are disabled and the host structures are freed.
>=20
> Disable and drain both work items with disable_work_sync() in
> renesas_sdhi_internal_dmac_release_dma().
>=20
> Fixes: 85683fb39d9b ("mmc: sdhi: Convert from tasklet to BH workqueue")
> Closes: https://sashiko.dev/#/bug/linux-e1bb7b26-9b96-4c86-b680-6ce4e6a73=
315
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

That makes sense to me.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


--AZn+sSYHeenyG40l
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsX9LQACgkQFA3kzBSg
KbZ1IBAAnCrwndreARVN8XYSbFkdvdWfDYuAoKnlSnMgEuMkXI+4Qu6VhcuQDePP
jEvVlJEFjZY2EhXMYAAq6b2F/cODdzsAVT1Vm6NIwxzMP8Zu2zMxHPlFw3MN8Mxg
NQHwwrU8AhT820tLLwU6LsVq2CmhpUHqI/tBYcBnCgoK5qUYTM2XUVWDigo5w5Kk
V+y+5aB7q4/JX7hWBmDTDtW6KnXlCt7p1D4SxwXhwHk71a0Hu7q8Q6jyJ+VTyFqK
fthOV2vbm0TytGh0JSqfwRyPzvT3WSw7oWFXWF3ktAbtciSqgt/xjD4yIuJRioTD
F0p90/driN0s0kyJ8ccrw3zXaSsx79jVblN0Rm3K1wKlz5xeYT52za4woo1LFNf+
WxDQGTt2oWEl3f8CY447Erhu2M97ispbTxjQLKwwpqSLj7BaUhj5uIBZZUE0EPxZ
lCdT/gxBm8IADykzdgalNB6K2LwRRPzHIYZQFlgROeaQyT183iJiiTqtp3Teqz41
WkIwX48OEWRvhiaPGSxtHmRTLM25PacoHMOKA8U730dAnKwmOFNHullx91hc1npF
ZB3R9QwRrKG+2PfUg4qGIkc2WlS0qfTykr7IAtfAUtJrFkuhcrYad7Af7+24ncEo
VXDQuo2AoFm2jkE7HiPVjA0Gxv0pcZNTeMhhEDs77fQrky3feUE=
=pQQI
-----END PGP SIGNATURE-----

--AZn+sSYHeenyG40l--
