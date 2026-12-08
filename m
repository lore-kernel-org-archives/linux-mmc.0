Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731857;
	b=ugqvghIjmkq0QF12cCTHDrcVkrhB3nsE0CReChYO+plchr3do2+wUr+jlfPVYy04gRdY
	 eMGRqLozZEM/UW2IdgLvoiJtLhThorRQXUwDUNIW4L8ia52Lgf5Sn8fdR1zVxUkIsct12
	 0mZ+Wg132PH+2YUw4QLN2BvVRLd4Uv0POg71O8BZdsBOs/w93FgXnpNST6A42dExa+HLt
	 i2vdhV1cD7gARLnJiVk+mysHtSaDCU/g1LKQs/9CX9EgdRP+lMZMLG1wYycKv/WkjzaON
	 iDrrauTUUXC1cvtULMpAshCVHD8g7FB624gqyiatSMknxGm/VC72up7XHSoneHtd4ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731857;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=d8PiexdK9Xli2rGKkLj27N/oZnAeqyEINowgVXGV3qA=;
	b=V32TPoM1tjro4A1wh1JWiZpyj21ikhk1Vf/gPdUE5vd24PIqFSD+QNP8M4ZRAoiC21RU
	 dqPAx38tZLAwjE1tXQ7lJW9G0j/kx8JKmel4WvlfKBOf2LHkpXt8G+/KLMjE2LbCBJ0Fk
	 1+OCgkqXu1yfKuJ9GAx1vlkBAaQyCK5LBfgVf53pS2//cFhLDohcDbWbk5ngka2R2OK6/
	 tmyQp3ffC4c/1ispDHGzMkfsIA5ewGTRiRDyE5RrkZz/RvIM7W4mPv9r8QFCZpg0XpcZa
	 9KlgdRCH9Xjyshqhlz5cLFEXZ4SvdB2NAu+B3sRa01px3yObQbRl5XSU9xOIISlovuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="DxjC/8Eg";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C0A606A32F
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 12:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=DxjC/8Eg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=d8Pi
	exdK9Xli2rGKkLj27N/oZnAeqyEINowgVXGV3qA=; b=DxjC/8EgK+7WlwD5EaMb
	5x7AG4NnZMtk/qpWwTjJ3aNU0+ByDAt5yt2NECgpT6e7jk5XuN8xApfMW1lGey7n
	678REsMh4MdeumdrW/+IRkVTZpu/L6x8jfsU1KdLfkFL1Sysw68k+tWy7fbA8SgP
	WPoK6eZvrOuWAzDWu0YcSrA8mNYNlgru/guRwTHLA5gb3y4OpaPpftZKRTG1EtST
	rXy57FNEFxEhd/0kaKxNrmbpxc9u35jYSTFLM0qwO+FGasF43/qGoObU3/S1y2qg
	pjSDIAVI7qXQlSIQyOm8gJTNqg3ubA1S4WI056gWZAJTIiVeYSEVJNFD2OCZxq4f
	eA==
Received: (qmail 2297162 invoked from network); 8 Dec 2026 13:10:54 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 8 Dec 2026 13:10:54 +0100
X-UD-Smtp-Session: l3s3148p1@uj/mOx5ixJMujnsb
Date: Tue, 8 Dec 2026 13:10:53 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Lee Jones <lee@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 06/13] mmc: renesas_sdhi: Guard host->cmd access in
 internal DMAC issue work
Message-ID: <axfzyZp-fm0N20Cj@shikoro>
References: <20261123191703.179283-1-lee@kernel.org>
 <20261123191703.179283-7-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="knGXi/rv7LhRHf28"
Content-Disposition: inline
In-Reply-To: <20261123191703.179283-7-lee@kernel.org>

--knGXi/rv7LhRHf28
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 07:15:50PM +0000, Lee Jones wrote:
> renesas_sdhi_internal_dmac_issue_work_fn() unmasks TMIO_STAT_DATAEND and
> dereferences host->cmd without holding host->lock or checking that
> host->cmd is still non-NULL.  If tmio_mmc_reset_work() times out and
> clears host->cmd under host->lock after tmio_mmc_cmd_irq() queues
> host->dma_issue, or if unmasking TMIO_STAT_DATAEND allows a concurrent
> data-end error completion to clear host->cmd via
> tmio_mmc_finish_request(), evaluating host->cmd->error triggers a NULL
> pointer dereference.  Unmasking TMIO_STAT_DATAEND outside host->lock
> also races with concurrent updates to host->sdcard_irq_mask.o

Doesn't that apply to the sibling as well?

> Acquire host->lock across renesas_sdhi_internal_dmac_issue_work_fn() and
> bail out if host->cmd has already been cleared, matching the sibling
> system DMAC implementation.

In general, this seems to be a good idea. But the sibling acts on
host->data, not host->cmd. Or does this mean 'host'-access in general?

> Fixes: c330601c9c93 ("mmc: renesas_sdhi: take DMA end interrupts into acc=
ount")
> Closes: https://sashiko.dev/#/bug/linux-57271e16-2f7e-4151-a686-57ab2474f=
e6f
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/mmc/host/renesas_sdhi_internal_dmac.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/=
host/renesas_sdhi_internal_dmac.c
> index 0c3967f758c2..6831fc34cd22 100644
> --- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> +++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
> @@ -450,6 +450,13 @@ static void renesas_sdhi_internal_dmac_issue_work_fn=
(struct work_struct *work)
>  {
>  	struct tmio_mmc_host *host =3D from_work(host, work, dma_issue);
>  	struct renesas_sdhi *priv =3D host_to_priv(host);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&host->lock, flags);

The sibling uses spin_lock_irq(). I think it should be updated to use
spin_lock_irqsave() as well.

> +	if (!host->cmd) {
> +		spin_unlock_irqrestore(&host->lock, flags);
> +		return;
> +	}
> =20
>  	tmio_mmc_enable_mmc_irqs(host, TMIO_STAT_DATAEND);
> =20
> @@ -462,6 +469,7 @@ static void renesas_sdhi_internal_dmac_issue_work_fn(=
struct work_struct *work)
>  		if (test_bit(SDHI_DMA_END_FLAG_ACCESS, &priv->dma_priv.end_flags))
>  			queue_work(system_bh_wq, &priv->dma_priv.dma_complete);
>  	}
> +	spin_unlock_irqrestore(&host->lock, flags);
>  }
> =20
>  static bool renesas_sdhi_internal_dmac_complete(struct tmio_mmc_host *ho=
st)
> --=20
> 2.56.1.750.gf70dc682cf-goog
>=20

--knGXi/rv7LhRHf28
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsX88kACgkQFA3kzBSg
Kbbx6g//UCPl16GN49FIB7jnW+CcOhqbqkDLKfcjCrKk9LTRw1Zay3/ahH/EsQfZ
W8HEt+MIx0cuzeexXY2fkJTDQWd3SjwSmBtgOn1vWdo5/SDqQvKiuiIHQNPY/fbp
jPfuqKkEoOoVM6iyEmaaw6OzUAO3iZ1TVBBaR+S5PBnFQeUaDYTWS35Nfl2wwbkD
MtfxFFb5dOIsexiCapqGiJntmfbhv2P77PVncqINmr6MAi6MOH7qeFK0OeUghR7w
WliA0KFTD86MZ8wRfhS5mKoQtyB3T5vGlQHMu14h+mCG//dCqjZAPRaIzKPa3myD
oFPIS2ZKFfFE04v1BSyMGplio3+E+iTRz7GhgN/F5T+eRwM/KHvBGpIemRPoaxQ9
r5iibfXFJI97JslZTZHgXeV7HWYzbVLeM8qF/uB9xwzVQyaWP8b5JdZ6R3gq1252
pS1JM05nM3oDEJakMqXDhQ5dLVhDti+CqEN3fj7vkHj0+2fteL/kLnjUcy01VpcI
mqAU3b/iAwHixRw1mXlYuldtVhoGJ2IPNaVRA4vRfeYNF/oB+bRMBwqNgkHdCwrb
ELxEI2mBJTC/sCiQW6rw5YGgJZdPT9Ni315JHxldzwCrvceGziFJaq3S6vKRfyZw
+4kU6ISdzS1gyFyKOrSDgOpIvaNjUodobubY8AZW3cxC5oZW/rI=
=Yxe4
-----END PGP SIGNATURE-----

--knGXi/rv7LhRHf28--
