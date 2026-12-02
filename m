Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.227.64.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250546;
	b=d8ZdVmEnUbV2Gq1ysDVWSaFbGf0O1VGJFwGadgoMZhBFhfaVw0Cv4HwRKJWxAcLa1LQY
	 ucQJy6m3d5ARzl7ceer6Y/tE5nOuVjQfu1GyrO7lH5OD3ZrTR2kqw4Vuab2psrqsiSFz6
	 GDAJVF65DtXVwXETOKN3WIuJLdf3DbYfWe5rcDVSIdwjzkSYCrk2+YiGQQ1QDPGzsWBH4
	 PiSJp58uAPh+N+W9QiYgAT1uIl+Vi+OW8gN4tF3GNdV1Sv1VClWkR9+4V3PtjHKlRWlzL
	 /bKjFKIIjRM3M414I+gQ84Evv3DGk9/I2V4e5STSSN4LqgvCKpB1LpW1JURJre1EITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250546;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Status:X-Virus-Scanned:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=W2a7ingojDqkoOXmIWx6duYCVJwNUO/pM+irfVXPOoU=;
	b=kVfKHjP4TIZX1JWNu98GcWePyom7vJ8N8NN9qhrsJqKbeUfXcvHiF5IQuOpOd+vJfTwl
	 XktG9fJdppWeVTuAuqPy3lk2dBTXDwFW8wKTALdCK90mjKpRb0+TtI8QYiT8StNM44jmk
	 Jr4Xn0aGKoNy+bnBtenaRI68Kb05rJKKvyrGbM5qamBvJ22QmEsHLxvI2e9nwSmMDym2w
	 hAJ3c5IOV+JYtiDk4EB31qsDlA4spq98qzuY1q9rvnMMo1f3ie4kQiwz11zEZo+Hf24RB
	 gpSalzHcMgisgCwvLKeYXC1bX9++jmHkSW2kkitZJbYXtNfIpkjw0vEHTMxrfZT86Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rere.qmqm.pl;
	spf=pass smtp.mailfrom=rere.qmqm.pl;
	dkim=pass header.d=rere.qmqm.pl header.i=@rere.qmqm.pl header.a=rsa-sha256 header.s=1 header.b=ajzcfFJu;
	arc=none smtp.remote-ip=91.227.64.183
Received: from rere.qmqm.pl (rere.qmqm.pl [91.227.64.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE02606A32C;
	Wed,  2 Dec 2026 22:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE02606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rere.qmqm.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rere.qmqm.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rere.qmqm.pl header.i=@rere.qmqm.pl header.a=rsa-sha256 header.s=1 header.b=ajzcfFJu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rere.qmqm.pl; s=1;
	t=1796250536; bh=3W6DA1vZ/48FdtN6GRrkxYdgQuoNtZCsyepq1Z2AEPM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ajzcfFJuFp8uq8n5gMHulvbPYi4jGjE3ryBZKtwgMB51Aei/HsCJ0XTP2OyOcnJ7y
	 LPs7i7Jk8kvlYu26812uZ8urh1uKQOR0iwh0/fdDZLTtWU60W/yjqt3kHhsQaVbykZ
	 7ukZG+xWtKHGtlSyvmCintcVbh2plQyOjYH+5/gCk+w5+17rilyx/hx8CbKZFP5gQX
	 NpkV+W1OpUuTLD46vHEPTT7r4gYnBkYE5t1gFCxCB1ZzY0MuSkHy4VG8z3ODWyUQdy
	 s2/tpOEWAzuQ7aoUXcgRemLpmUHZ0EfL7ogpyKNdDKLiuiv7krc6efO8LwmFV1f1WU
	 gyYmR9TetYvUA==
X-Virus-Status: Clean
X-Virus-Scanned: clamav-milter 1.4.6 at mail
Received: from remote.user (localhost [127.0.0.1])
	by rere.qmqm.pl (Postfix) with ESMTPSA id 4jfsqS5ZcQz5R;
	Wed, 02 Dec 2026 23:28:52 +0100 (CET)
Date: Wed, 2 Dec 2026 23:28:50 +0100
From: =?iso-8859-2?Q?Micha=B3_Miros=B3aw?= <mirq-linux@rere.qmqm.pl>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Robert Richter <rric@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Tony Huang <tonyhuang.sunplus@gmail.com>,
	Li-hao Kuo <lhjeff911@gmail.com>, Arnd Bergmann <arnd@arndb.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Thorsten Blum <blum@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Olivier Louvignes <olivier@mgcrea.io>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>, Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Gaylard <ag@ffroot.co.za>, linux-mmc@vger.kernel.org,
	linux-mips@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/2] mmc: convert sg_miter user to SG_MITER_LOCAL
Message-ID: <axCbojILH7JIjpC5@qmqm.qmqm.pl>
References: <20261202152437.664948-1-arnd@kernel.org>
 <20261202152437.664948-2-arnd@kernel.org>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-2
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202152437.664948-2-arnd@kernel.org>

On Wed, Dec 02, 2026 at 04:23:49PM +0100, Arnd Bergmann wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> These mmc drivers all use the sg_miter infrastructure with the default
> iterator using kmap(), but they are safe to use kmap_local() instead,
> so use that to get us one step closer to removing kmap().
> 
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>
> ---
>  drivers/mmc/host/cavium.c      | 3 ++-
>  drivers/mmc/host/cb710-mmc.c   | 4 ++--

Acked-by: Micha³ Miros³aw <mirq-linux@rere.qmqm.pl>

> diff --git a/drivers/mmc/host/cb710-mmc.c b/drivers/mmc/host/cb710-mmc.c
> index 31daec787495..1e6d567c1edd 100644
> --- a/drivers/mmc/host/cb710-mmc.c
> +++ b/drivers/mmc/host/cb710-mmc.c
> @@ -274,7 +274,7 @@ static int cb710_mmc_receive(struct cb710_slot *slot, struct mmc_data *data)
>  	if (unlikely(data->blksz & 15 && (data->blocks != 1 || data->blksz != 8)))
>  		return -EINVAL;
>  
> -	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_TO_SG);
> +	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_TO_SG);
>  
>  	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
>  		15, CB710_MMC_C2_READ_PIO_SIZE_MASK);
> @@ -318,7 +318,7 @@ static int cb710_mmc_send(struct cb710_slot *slot, struct mmc_data *data)
>  	if (unlikely(data->blocks > 1 && data->blksz & 15))
>  		return -EINVAL;
>  
> -	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_FROM_SG);
> +	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_FROM_SG);
>  
>  	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
>  		0, CB710_MMC_C2_READ_PIO_SIZE_MASK);

-- 
Micha³ Miros³aw
