Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241431;
	b=ANbMgrdH/rBOhPy1wwKu95ETPOE/UHg5AZsuLr7w/xer9JI3bs4e823gEoFKB7zfCuGf
	 DoM8o4Bfox5WVtqCUxrUlfBcJZPfWaHUieioBsteazmZxfGwpKHUDk6oexSdjBg7qjsYh
	 wLzmiWW0knU7tGcS1ib9gEEDh0LyA9SyCJPcVQHPqUQX8dr907V5Vf2TkRARcootTqVdM
	 s/jKrTrwE+PW48dh4WO1cpn2EzTCvoeBTiXlHjILtreyd1eAOEM1+UIqtw60twqmSQueZ
	 d0d4Ol+NkQX5fYmIXl1xB4YaTf1UW4JpH/OBb8bwpa6nV+TObk5/2zxmIXtUrgh5tUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241431;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2rsQTexnL85KUkG6vipgO3Jx6mUHXzAjpJLwXFF+TvQ=;
	b=NFKVOpkhtNym9fBsOVIHukttgYzpBt4OfzLlXTBkeZuUSHfkAwoeY0x7CwtRjJ2veXY/
	 Y0OjjsTUkGsPtTVU4stlAuU+pLlhh/+FuiXXE1lSg1oRF8uBrP0CIUgc3NZYr5Q5eBNBL
	 oLD6EKhoV/Nal024kXYopopTm2Cm/kfDjeD7umUARA5eZ8fhFOIeL4vlRdPTjzawe0q1I
	 OCeH9UMTeXv5g0pADo7z0zYMZJWXCTlPYMXsFEmBsL/8ADinDevXQwi/plWfNesFMmVkB
	 eGRCbHmvfFp40oajS2SKCMJvGBGg4+sV+cQU0PXbE1IBKNPlIuQX3tg+hF06f9RPTfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Cz+ichzw;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C3F606A322
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 19:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Cz+ichzw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=2rsQ
	TexnL85KUkG6vipgO3Jx6mUHXzAjpJLwXFF+TvQ=; b=Cz+ichzwip+5wvLnZUEX
	RDmaP+wZnKm8cLvvr1/FMm+6+kx5xtuXtnpQQ1iNxcSlZJQKBjHfHTydh4a2VJyN
	bd5J+5ISSoRkCMgphekAAnmZC1DIepqE+97a195ZyMKXH8MhTqWraTqUNWTmjfbW
	Ak2DIrS2SfowJsFxW5FiFwnCnPPJc2RwRE+Jfvnx3c5k568JPZp/OXf/UwcZ7z6q
	eDSCXa+fHusPBcRSOnTRToO8xxwMUGydP4Ep2MBW6ngJQBCpyGBc9UadadlXDItC
	PHk47rQB8Nhqazh1SDH7i+3tMiBNy4jWOeO2hVs9esnMD7M4SGcohjS9d8NJlM+N
	LA==
Received: (qmail 901769 invoked from network); 2 Dec 2026 20:57:05 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 20:57:05 +0100
X-UD-Smtp-Session: l3s3148p1@xCEaDKxh2LkujnvT
Date: Wed, 2 Dec 2026 20:57:05 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Frank Li <Frank.Li@nxp.com>, Runyu Xiao <runyu.xiao@seu.edu.cn>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Samarth Narang <samarth.colleges@gmail.com>,
	Pan Chuang <panchuang@vivo.com>, linux-mmc@vger.kernel.org
Subject: Re: [PATCH 1/2] mmc: sh_mmcif: fix error handling
Message-ID: <axB4ESbfQr3-ReOH@shikoro>
References: <20261202152437.664948-1-arnd@kernel.org>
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
In-Reply-To: <20261202152437.664948-1-arnd@kernel.org>

On Wed, Dec 02, 2026 at 04:23:48PM +0100, Arnd Bergmann wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> My earlier patch introduced a bug in the error handling code,
> as Sashiko-bot reported.
> 
> Fix this by only resetting the number of bytes transferred
> if a request has a 'data' member.
> 
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Fixes: d372d206e6e0 ("mmc: sh_mmcif: rework sg_miter handling")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Makes sense, we don't always have 'data', it might be 'cmd' only:

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

No testing as I don't have a test case ready to trigger this.

Thanks for the work, Arnd!

