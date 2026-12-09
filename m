Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.1.76.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836912;
	b=ZUMpja99AXFrMgtvTAfuOdY1eZgv83NsuMW1xR9cPa8YeChT84Gcn8nEHUNVzuS39XOy
	 1Pdf5UsPLUwcc9+1YTTakwoph29sV688UzdYNf5CYfg62AiwHU288+jOlvEaCcbvx6F+q
	 9yfRj07zmad7FAY0ip0O6wlG128BTVjPmEntAjZWIwuOnYxPqJocB75WzsLEVONmcwKFf
	 IlRdaVM33f2Wn/euo9N5h0r8hobR6lo7uz/fAnljMOQg9VIDMJJ72PF19LSFVcLQv3a+c
	 JQ3XRJQHvRhnh+xLFZk+bLuxNH8CR2oTxroLDHshjxhWvN4T2H19UEeOizEfNcinCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836912;
	h=DMARC-Filter:DKIM-Signature:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To;
	bh=B2mYoBxsr0eovz2syyYHzNXPCzBG1SyB/zF26xJFrTA=;
	b=Czeqz+pBlB73pqIvlJuqL5vaGc38AmyQAT1fvAQj7LkHXIbfDMhDckuTflCR5+3A+tN4
	 RJsqx/WQS9Ge6gzBqaDGHkx4o91Sson7M+pHokJ5T8+k/M1YxBvR65ymxYYvMF5GnV7EE
	 SnK/9FpgSF+Lpz+rcWsjulrQrTXPtnE039bIncqrD73z+K60fhcdQjCAVESZF3q2izgJc
	 IQWjutMSC8cd/9dotoWErwJSNE/iN+gVX112OgbQVnrXbNN1HweWym08SjHVutIkVV1s1
	 RLEbTAN1hlJNhoSH/rtKn8YcLwt9CqsPzp3Y05jkdfJOTbVPSGQ1Z3+AcLYDxUgSMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=terraplex.net;
	spf=pass smtp.mailfrom=terraplex.net;
	arc=none smtp.remote-ip=5.1.76.202
Received: from hosted.mailcow.de (hosted.mailcow.de [5.1.76.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204F3606A31D;
	Wed,  9 Dec 2026 17:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=terraplex.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=terraplex.net
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=terraplex.net;
	s=default; t=1796836902;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=B2mYoBxsr0eovz2syyYHzNXPCzBG1SyB/zF26xJFrTA=;
	b=SBePB1mVp7/nCzzq2tq1ilvhn2CqNJluAD7xtAsSSZl5Zl/wCqTm9xiF+JulfvXS7L1Ofh
	Nc35jsYjaHqeLp/HFTIGVl1fPppPGsY9AoYndx4Uk1H1g5lCEwQy0tLLYxo9sDOyPXtIYW
	5I1n0XpwIVf4RGQHgvwios6S2jtXA1U=
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 75EBC5C004A;
	Wed,  9 Dec 2026 18:21:42 +0100 (CET)
From: Denis Marc Windisch <marc@terraplex.net>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [STABLE REQUEST] mmc: sdhci-esdhc-imx: wait for data transfer
 completion before reset
Message-Id: <2F7121C6-1A26-4BC6-9A43-61FEE3D094E3@terraplex.net>
Date: Wed, 9 Dec 2026 18:21:32 +0100
Cc: Luke Wang <ziniu.wang_1@nxp.com>,
 Haibo Chen <haibo.chen@nxp.com>,
 Ulf Hansson <ulf.hansson@linaro.org>,
 linux-mmc@vger.kernel.org
To: stable@vger.kernel.org

Hi,

Please consider the following upstream commit for the 6.18.y stable =
tree:

  8ceb70c9f970 ("mmc: sdhci-esdhc-imx: wait for data transfer completion =
before reset")

The commit message describes the problem on i.MX7ULP, but it is not =
limited to that SoC. On an i.MX7D based board (Toradex Colibri iMX7 with =
eMMC) running 6.18.y, a data or full reset issued during manual tuning =
while a transfer is still in flight clears the DMA address registers. =
The data then lands at the wrong memory address and the board hangs.

We are carrying the commit as a backport on top of 6.18.59. It applies =
cleanly, and with it applied the hang no longer occurs on our boards.

The commit carries neither a Fixes: nor a Cc: stable tag, which is =
presumably why it has not been picked up for 6.18.y so far.

Many thanks,
Marc
