Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899956;
	b=VvsnnWVtkzj0LWANYyPpivX2g9IkR891PPB4L+yXJGjd84k5K6Ks0Of4x9Me5KJ0w0Ub
	 gc0sI2YRhPyjQYA0OSEyWW7almnXt5z+yGcdoXAeGWWTVjmshqX0r8Lofcvf15hGNUqim
	 oC6lvKsVZWfmhOitQBqRAytK83DdRnk0tOFi019F7EKEmJdpwmkIFMez5S4eI/XgsZlKx
	 ZdHt2DV9jAmomCga2JwPI2dM/Mtd++Fh8AeE8TlHldjINyeKpU7Q389xidJRsLJ/ZMi1y
	 jkw6U4yyYMzhY6Vduv12/w3BJcroP2YRt4t7Lu+q4Qgwh450SVhyG+VzRCmgf691oLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899956;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ls1Ed54k6fxaW5NxNONe3LRVb776ndCLnr4hR8H2RsI=;
	b=WA5+izz3jzM7O76H6Zgb98O2NSNtXFJxoUts+W23dEFdi38/ZG2LrJCCYt7jgz74yBUc
	 lB8lP4D8YkWSDq6XRkuFQk5FWV5ddU0/ifnTfqhXSE81NEVncXmmGKPVWgJxP+uGRyYvH
	 494lWTmWNNuBMoFnJ/c+IVJCvE/MkniVg9BX3C7YMmqPyRmiUeh/iQhsSQTHk7WPJU7gm
	 5tlbWm943r7YGKbfVC7q9Tgjq2gMEx+gVzI5/N7XtEVcW5a6aAeCOUcShEmaHhCNO4bCq
	 khB9LrTCVIHHmGvTqodhR5oWf6OVtOYkuiVkoLRTnZorrKCuFQlzulS8sxwZxs/pYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=GyevTIGJ;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79146606A325;
	Thu, 10 Dec 2026 10:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79146606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=GyevTIGJ
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 19162204BA;
	Thu, 10 Dec 2026 11:52:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796899945;
	bh=ls1Ed54k6fxaW5NxNONe3LRVb776ndCLnr4hR8H2RsI=; h=From:To:Subject;
	b=GyevTIGJUNz6qEqBV8f/3T9ELnLPhrmNMrfVp25k51/BuR7JdeFKHbNpDBZ2eDhbp
	 Vm/z5uUzBGipg4mVwpAgo9gXQ+iRMs/Zy2jut3KP2hEBb4pF136+qQVKZGsvU8NcOn
	 035YK/jJzWWsTY42bB3AM3D5eLelkSuW5aEa/9HHrPb+VoURbL0oylXSNuSpD8tJ2i
	 ER0KEyDGLnfWCwC+x1SSBd0+2E6nzOC3rYIgLFvRtxCppg484H7nhUngPr/Zp9hlQ6
	 8sNYZTfzOEr9DzLL/JZfftv7pT6LYxCc9Y+N30/RgD8yc6whFROAsHoVMF/ywcEv7x
	 q+cTb6iiK2Tgg==
Date: Thu, 10 Dec 2026 11:52:21 +0100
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
Message-ID: <20261210105221.GA52368@francesco-nb>
References: <20261208142201.19467-1-francesco@dolcini.it>
 <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb>
 <20261209124154.GB73904@francesco-nb>
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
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
In-Reply-To: <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>

On Thu, Dec 10, 2026 at 09:11:31AM +0000, Bough Chen wrote:
> > On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > I disagree with you.
> >
> > To add some context, this exact warning on this exact driver was already fixed
> > twice, both times with Fixes and Cc stable:
> >
> >   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* only
> > on 8bit bus")
> >   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
> >
> > Some previous comments on the topic from Ulf [2]
> 
> How about change the dev_warn() to dev_info() in mmc_validate_host_caps()?
> This will also benefit other drivers using mmc_validate_host_caps().

This is an option. Ulf is in copy and can comment. I already linked the
old discussion on this exact same topic [1]

Francesco

[1] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j2nWOcaQWzw@mail.gmail.com/
