Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893766;
	b=qFFUSCbVtKzIFqiBDCStbh9fzhTHIQ6c5ONp2yVOHl226Mhtx8sq5XNENMVfp0syHF4Y
	 69NrrsYGB+3DMe0mxdGS5Qelu3fd2gw8T/4dx30GgoV+Wr1lhVBDHuhwhQp0BJfn2RD+J
	 dGpHw6a3McMuVZjJv3ntmEZ37iZzVo7c4EA2zdBsS64YelZx8KW+Wc0OaIBBQ6B/y0Rq9
	 2b2i1T3XPb28C6GQfWP/xSIXqSvQsqb/RTq9r2HWsY5/rcHXRvzxQ+gnuOh/ulYAjbnJT
	 QiHUJtn9XfRYZE7mAjdurw4ZF7DbJ4G+3bmRBGozbn2le7MUJb2KHiN4kujK0fpdhiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893766;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BLkDWYDPCWSp9EUMGz7Xg6NZqXvaS9LkAgJ1pyoGYLU=;
	b=xYCmjFonWts3LcRt4UIaiOWpvfFbXAuyhpoj6PfAi3guP9gLrtKFnfgdz5B/qwFpvln3
	 bdmZ2QZacNFehEU8ZzMrr2gVfTyCBvX09A+Dnsml2vLXHTj1IoXIUHyvBdiGyWBLm7b2Y
	 5yJVxDS+4l3SqpwLvi5UxUv+/8W62An+sX/q4am6t24p0TCi1fOAjbSdm7C5tQ7O/CW61
	 GGesS7zBHuiiVPg9QJBOGDOMWtZ/UNgpwkv9aseFXWXNOQ3vdnHKNMrUhQGOGOZnqJ4X8
	 JGz8JlIjHyetQQicykigSQYyED+n3ivFV00lwyDewvPwH/WvACraWqxFecUMYpTfyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DnBwY69a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED06D606A33C;
	Thu, 10 Dec 2026 09:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DnBwY69a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCA71F00A11;
	Thu, 10 Dec 2026 09:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796893765;
	bh=BLkDWYDPCWSp9EUMGz7Xg6NZqXvaS9LkAgJ1pyoGYLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DnBwY69aaIjXSMYNLxnf+fg4h0esbYkxWhZLaqRr07myArNOXiWvCAFDyPnhQcGbM
	 OC36723kXCddnbWaaDq8us87hs93qsk9JqEfxxZwjzHB5JPihJkXUye60D54p95IfI
	 WuIWsxKg+hzRdtpqpnMn2D20zpEj4qBzNn7D0IcA=
Date: Thu, 10 Dec 2026 10:09:22 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Denis Marc Windisch <marc@terraplex.net>
Cc: stable@vger.kernel.org, Luke Wang <ziniu.wang_1@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Ulf Hansson <ulf.hansson@linaro.org>, linux-mmc@vger.kernel.org
Subject: Re: [STABLE REQUEST] mmc: sdhci-esdhc-imx: wait for data transfer
 completion before reset
Message-ID: <2026121016-deferred-zeppelin-33d5@gregkh>
References: <2F7121C6-1A26-4BC6-9A43-61FEE3D094E3@terraplex.net>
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
In-Reply-To: <2F7121C6-1A26-4BC6-9A43-61FEE3D094E3@terraplex.net>

On Wed, Dec 09, 2026 at 06:21:32PM +0100, Denis Marc Windisch wrote:
> Hi,
> 
> Please consider the following upstream commit for the 6.18.y stable tree:
> 
>   8ceb70c9f970 ("mmc: sdhci-esdhc-imx: wait for data transfer completion before reset")
> 
> The commit message describes the problem on i.MX7ULP, but it is not limited to that SoC. On an i.MX7D based board (Toradex Colibri iMX7 with eMMC) running 6.18.y, a data or full reset issued during manual tuning while a transfer is still in flight clears the DMA address registers. The data then lands at the wrong memory address and the board hangs.
> 
> We are carrying the commit as a backport on top of 6.18.59. It applies cleanly, and with it applied the hang no longer occurs on our boards.
> 
> The commit carries neither a Fixes: nor a Cc: stable tag, which is presumably why it has not been picked up for 6.18.y so far.

Now queued up, thanks.

gre gk-h
