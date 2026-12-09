Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820118;
	b=M44bakwy60LJQj1ryQ/SU6/LHE8c/hUA8YXC7/jOZlmWRqybmy5IA8jfywCFPo+UneNa
	 yy5935cSnr3Uz/yvcHo1Mk/FDpGUEjD9FmKXJB+gB/LtVd3kd+/ThAT1tySQBC0OHU65j
	 h17W4sYxuHNEkxtgK8SImqBEmT7teGWeFIs8EIBnjhGVj8KDc7xw6oCVhOQL9RVV7N1NN
	 VQ4z5qDtrP1cNoEg5SadbXYAGynGovdu+RVa9viz0A+OQOnSzGAtr2tHYrZ7gG03HiH8Z
	 X/hJf9xyFjJD9OrZNKCbje9jOwGGsh/DiMlss6ZsRU9laN0HB7phjYte58z98hA5Jwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820118;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=AAC8OC2wSmvm4F/abuXYZEzF3n9CxoCvZkWpL4wd+M0=;
	b=eom6yf1CF6CsRIXYy+7R3pGBPEKAUhmP7lneiIorr0frOR6Zg4U/VjJolXe13bqfkdgo
	 +9pskMJKiSg0tmmoKDSjnvURkbgMt+lLJzI8MVOeBRjj6oJ6pdjdNa6Pbp/d3DuABuLXW
	 w1CPYE0jOh1VGtqEaFaPR250Br0zarvE+Zf1EERYGY0KBtZzop1//y9+8PvUNCkggplvK
	 MPxbDjF6l4ub9OaBAi6lhpRA0LvUU407OHNfeFIXr8QElwEEoPPU4RoLPq2WT76xXLIwI
	 PwCeXRZnt3knpnKmqnpDKoOcjJq8TuUB1a17oKuwxMmfcplaQ/IyANxz8vo6FEInbig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bpbsIKlO;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8BE0606A31D;
	Wed,  9 Dec 2026 12:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8BE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bpbsIKlO
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 6CCC421548;
	Wed,  9 Dec 2026 13:41:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796820115;
	bh=AAC8OC2wSmvm4F/abuXYZEzF3n9CxoCvZkWpL4wd+M0=; h=From:To:Subject;
	b=bpbsIKlOhVwfE2WrKC04CPGAhDCq6W0+Zaf5UDTmxi+Gyt2JoGsaLdcx7983gLAYZ
	 GKgDgIIfr/1jWiuEmtFXjJQAhzLTf2J11AxCctmlxWjaafVVLCZFvlZ6vAajaZoVrA
	 0qzy44uzzVPRkOIIvXBM1tdFmKjzB4Gz7J2hy76r6oOOCRETb8aQFSweQn1/ZKCI/L
	 LZdj8FUETqP9iCh4K9QNWSFbezBLamPugZ4oMKwNsWw1vlC4mUpw9nbGOiu1yrUpV9
	 1BVAwwqVk+unLnQKcyA36o4Urtt9uazBHCW9BcM9m0L14XgSwwF2atUdoOdqvaGuEz
	 7OH1LZsFnmgJw==
Date: Wed, 9 Dec 2026 13:41:54 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Bough Chen <haibo.chen@nxp.com>,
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
Message-ID: <20261209124154.GB73904@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb>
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
In-Reply-To: <20261209122313.GA73904@francesco-nb>

On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > -----Original Message-----
> > > From: Francesco Dolcini <francesco@dolcini.it>
> > > Sent: Tuesday, December 8, 2026 10:22 PM
> > > To: Adrian Hunter <adrian.hunter@intel.com>; Bough Chen
> > > <haibo.chen@nxp.com>; Ulf Hansson <ulfh@kernel.org>; Frank Li
> > > <frank.li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; Pengutronix
> > > Kernel Team <kernel@pengutronix.de>; Fabio Estevam <festevam@gmail.com>
> > > Cc: francesco.dolcini@toradex.com; linux-mmc@vger.kernel.org;
> > > imx@lists.linux.dev; dl-S32 <S32@nxp.com>; linux-arm-
> > > kernel@lists.infradead.org; stable@vger.kernel.org; Luke Wang
> > > <ziniu.wang_1@nxp.com>
> > > Subject: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
> > > width validation"
> > > 
> > > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> > > 
> > > This reverts commit 5cfc804ba9d30322288cdb7ffc42d8c851dc6439.
> > > 
> > > The removed check was not a duplicate of mmc_validate_host_caps(). The driver
> > > sets MMC_CAP2_HS400 and MMC_CAP2_HS400_ES from the SoC data on
> > > every usdhc instance, and the check silently dropped them when the board has
> > > no 8-bit bus. Without it, every 4-bit host that does not set no-mmc, SD card
> > > slots included, now logs:
> > > 
> > >   sdhci-esdhc-imx 428b0000.mmc: drop HS400 support since no 8-bit bus
> > > 
> > 
> > This is just a warning message printed during host probe, so I don't
> > think a revert or a Fixes tag is necessary.
> 
> I disagree with you. 

To add some context, this exact warning on this exact driver was already
fixed twice, both times with Fixes and Cc stable:

  1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* only on 8bit bus")
  81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")

Some previous comments on the topic from Ulf [2]

  "No, when drivers are working properly they are quiet, this needs to be
  dev_dbg()."

From Greg [1]


[1] https://lore.kernel.org/r/2024012405-stung-freckles-e196@gregkh
[2] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j2nWOcaQWzw@mail.gmail.com/

