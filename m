Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819002;
	b=x89R78LnBACwYu6dZ967lErZwzItw6VuD5GxPxffL7LIMaV5iWtHxxWyQeApFJ0uSzoQ
	 quVKDQ04VDZyNWMpyMemsErelHGuwpVCY2Rg6pCOVf5vF0ms6BrspaiW6Xuo+eOmiVJD6
	 V8MNNNGMTHscD3IzHbJeSTHtUp37yyBEOjHYBXWVqYRFt0nqKMVFOBf8ka8WHOYngg3rx
	 +vlmiuZQAk7PdDGSWSnOkb8C+SAy+OHowcD+B4ftP0gTNroq9vH53nEYpKmOycaJE8jDh
	 sUB22lrKDINZ/A9lzcsqVKyzZAKNDUgMW14lvP+6OnQWjVNfo3V6sWAF4ZEqfsWPfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819002;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=EFcMvGMwuRKFW9pZpGyRtkclA+5hU6H4Le7S55xKq+Y=;
	b=H1zvcsk2BtfIM+u14tmU2/vVlOuv9u1o0rCm4YkxzBvm/PlUuvXSTbYSsdle7BXpYt1Y
	 xVpRhHAOqX8IXsmxS4e3ZbbOaVYHVhMkC1MJM+jdjVjTD4mY46vjoqwkzivF0lXQaR8uf
	 nxj8lGdX0K3w0aFPmMmWUvCGFgXGSsrxcjRjzGfSAAri2KCaeyQGyqz1Uu/JgQ6gelSwx
	 JrCE+mlOSClU3nYHH0CD5DID6FC0U90+w2aA3BH8ovaqlq6WXaFXkTIjiqeLVL+4YUCA0
	 e1Bi1/lFp3v+MDUmjV45CfmuNck5mMD36Ma/n/yS1eQzeBmljsL+zSKtxeFhnpbESMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rp+qVpD0;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0551606A31D;
	Wed,  9 Dec 2026 12:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0551606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=rp+qVpD0
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 3F68821548;
	Wed,  9 Dec 2026 13:23:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796818997;
	bh=EFcMvGMwuRKFW9pZpGyRtkclA+5hU6H4Le7S55xKq+Y=; h=From:To:Subject;
	b=rp+qVpD0TYvfizZ/POnoUtBcVl8lVCN3BhCKK2CmeDLC6hFCrl/cOJrPiLfzVUMBG
	 tMbNUbTAIQd2ppzOXNe1bIzhBM1YSfIg2tbOCqESGo5JjkbRPOPvt570lvjRuBnXhb
	 bg+oRmdhlVNIFsW0en+mgVDP2QYuwSM4WRZDEfGWbbzeGDpBLbE/7ur93MZsZ2Ls/A
	 B/n8k7BpVUtPQJUXvkRg1Z0qHc79wwEKSEOXrj+LnVbm9ilgt4O4nKLzqhN/RedSQd
	 ShptMcA2LysuK8Lu01HV0hIu44+ZE39NxXnpjoAqIZV4aen6LlLCV12ROT9a8f8uFz
	 60VEH4RnPoGHw==
Date: Wed, 9 Dec 2026 13:23:13 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Bough Chen <haibo.chen@nxp.com>
Cc: Francesco Dolcini <francesco@dolcini.it>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	"francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
Message-ID: <20261209122313.GA73904@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>

On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > -----Original Message-----
> > From: Francesco Dolcini <francesco@dolcini.it>
> > Sent: Tuesday, December 8, 2026 10:22 PM
> > To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> > <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> > <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> > Kernel Team <kernel@pengutronix.de>; Fabio Estevam <festevam@gmail.com>
> > Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> > imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> > kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> > <ziniu.wang_1@nxp.com>
> > Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> > width validation"
> > 
> > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> > 
> > This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
> > 
> > The removed check was not a duplicate of mmc_validate_host_caps(). The driver
> > sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
> > every usdhc instance, and the check silently dropped them when the board has
> > no 8-bit bus. Without it, every 4-bit host that does not set no-mmc, SD card
> > slots included, now logs:
> > 
> >   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
> > 
> 
> This is just a warning message printed during host probe, so I don't
> think a revert or a Fixes tag is necessary.

I disagree with you. 

Giving warning to users for something that is working perfectly fine is
not ok. Every users (and it's a lot for NXP i.MX SoC!) of such interface
will get such a warning and waste time to figure out that can be
ignored.

The alternative approach, instead of the revert, would be to lower the
severity of that printk, from warn to info or debug.

Francesco

