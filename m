Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798732648;
	b=nzW6kfWwba6u937fte1TZ6BmzVM31kgoWextFDIhX6vLO3S78kO/K+4hwQhiW+/kyD7h
	 ZlleT+bH0ZYCdGgQ4ZUZixY4lw1onkse2yb1Z5sM+3kKwpXDGFqpO0kP4cM0KlUyo5BZA
	 RYqIUBq4QexPKpFNaon35kb3ziUpnh1kKfzITZqzKZjCA20F5Ysk0E/glhjhZ9Eug3xOm
	 57nMX7ubk2HNHFSLWIVmAPxRkFeGe7LbefEbFPM2VSkIe/X4OQY4cVi35Nm5u3Pf5JN3a
	 xXdIw4Lv8C84/fr5r8EAZT/eaKyMNuYC82KA2ut4QhZTEv3ktqaXwK3pOtlFMYh+bZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
	b=KDw8DsWqVlXE6DyTLeodUSLKHlxpFo73q1FHYGNxkGqDSDCyzxyUtwsU992JwotSWOLA
	 rMRrTSb1N3QSXF8kJeJTgkxGGRTwfVy5KV18VPd7haGRtQTBBt44Qtxne1xpjFWssTJIA
	 3DrMu1DYjaHDmPyKVNE9urYX40CpDnLLdPMjP00aJ3q93HwqAMCxAuii39tDsufi/NMk3
	 YIGV4RxkW4tWVRx1MN1G6HjhuItAfmpISXSUy4k1KTxlNmu6jlk8Y2uEXXhOGVmhlCIPJ
	 KVZnIqFVEekNy5Smz8pz2vmC71vu0dBb9nIQKKPFPEx1QfnKhdklaYsbB3ISRo88sYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sartura.hr;
	spf=pass smtp.mailfrom=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=aZTPEuy+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0093606A31F
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 15:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0093606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sartura.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=aZTPEuy+
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso8698707a12.1
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 07:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798732646; cv=none;
        d=google.com; s=arc-20260327;
        b=OwMBQR2+Y9f90sevssJ5opUVTVo3rOnwj0C4kVHGTa1S9EcFPtBL8WR4XZ4ovBS8Iu
         igeYihk9Qgp71c7fNPEHabF5fnbweAe2sk4A2NaDb6whemZYQM9EDzOj/ULIynw0BJ2a
         qdhrlZJHu0t6q7ipKQ7tuY+BaP4v36rxEEc98QXvnnuG1GsCwHxBH7NkCZ/uKjs6+UcE
         YZ6/V526fpNMvbF47nTSOXvFlz2bIa38f9hZvLi5CGIVQDQetvG45fbRhPwD0D4K3Qt3
         TN8M3/zS085CumzizHr8iqVHs8wCol8HULnoZKAEOm5w7GTslaT9AWqWJP1MBozR97TO
         I8Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        fh=/SgYqXqxK9V/0/IPfjETmKtG8aEhAlaOuDu6VAEs560=;
        b=EZwkvLnOpfJ7qYM7DEQQ50tFiWheezz74b+WmadEF+fic/lf2TgPGYCFT7/cXOHHCH
         0iNmm70ZqrQnspVYpSeIlsgWW0TeMMHHR3Ye43jK5IZfcjYY37P+p89wfdxLxEl8ZWPx
         H5/zjPBcd0vMvVen0EZCiBB9DI4KfDHXta1TOSgmLsP5DTq6VamiLBb4zB50eDwuT8qh
         XM3wlcLkCTJDNZmyTXqhrPAwQRS73c15Rf+IjQnoxBF0loNJc/fb2FfRGWb2xm4jgYSj
         WAr0kAwDv/Ch0b9Pz2SizT74p4uYUUsApmg59ynNfMrYZrpo/6S/9M7hAGyeFf/Zr4/A
         Nk/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798732646; x=1799337446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        b=aZTPEuy+s5E2wyNDo+6h1MKQQ1JxX1pfnVFi0fWOeAUgfJfEQls6l+xEGiW2CLL7VY
         wtPocBoijWDmr8aXHJ3aw41teuCBU0dlZvSj5k/p6xUVEOdGh5FcH0TfcKJKYEmT+SjB
         wc60dAoKOyMwUylfjBSCn6/1v9PXm/xll5KH6W3Mw5NKDrUHiFMFGJrXE/2ZuZxh1tgE
         bMIZetmh8yEdbdi8JU2d2WwZ3j2P7CafQ1uQOCRnxavdXKoyKc2HnKBviUWntdAkZbvv
         GUgft+NSGz3ZGt6KhWPkyIFTDGS4vk6G1KFu3Q0P+9LCaEPSl7S3hutNjr9En8YocyDN
         e2uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732646; x=1799337446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LeysaYUwwv/kvR86OF2G7U/AWxrB9W37xkCI2DE4dgg=;
        b=oNMKQE/vef52G5HVWAbfEd6cOV5OtO8cimeRSE64Dly3/9hFz5jzBCMiGf1vmekdLF
         8+ZXPiGaaUOOAeog/N4HwYonuA8YmJUa8H1+KkJjiV+BdlQwqx1RFMItLybUBQw6DKhp
         K4tpPa2MDuMGAo0D4nWOGZTF8uiwZgbCUe6tM3dc0X8j4KXnHWtEyn+OZpBFXzEnAyJ2
         8xqf4jGYRRnVxIbqzsGNr+5Utsgr4jHLK7prHSjFHYI4iz/UyXU/2Qgp+gx9s5xxOQA1
         qiW0zs0/s29+OcH4M5ryvzoF6pv46yIzIMFf8iFXViLYyyMVh2GecsOHU88wAetySsXt
         YAIw==
X-Forwarded-Encrypted: i=1; AL+hErHmJFMXyKetVDtnHrCxVwLZxY7Xc8d4MJ20bwUn3/EW/APshtSW2CuZoZoGPasU33o5Nt0ksz+pLfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaRg4Uuu7VEZKYw5vW4lXVYNAp+02Ci1CVHmAt1q2hQoOFglgf
	rbaGgzSWf+OpC+qT2/j/+X69R5i83Az0yUCvkvJRGnHFXIRrS601C2Pl50FCOEORcEAFBEHQpvr
	opV9yKJYfg9SznaKmZziV2ZxgH8QkgA9vb5qBNZd/ig==
X-Gm-Gg: AZFdTZcHb8qVa+n746f86NqF6IBVtIUsRq5yBNNTzI3vQzNuDbDdirCCG1WCUM6LcdG
	JhWldjGsjGLwpCGIkpK9LZvFghIf9XICm6XT4LECeH4OTDfedtxwA82MuwGhU9ukbAY9W+rEMCd
	0zJ4kwKNVGvM/aXdLpA9V5U5fVUMGoxHSYcr9brmN+60zlKgqhR+P/4L+op6d9WhxSiR7xRBaqs
	wbdgolnF+uaaeBJmk8A7OVTmTspoe0tZwk8RNHTGTmA3Nwv/sXa7UxkOARr+8DNLXb34jIO6/Cr
	0/k0HFbRXltEHwazcvXQ6F8Icd642OfKL1QS/+sDOsvB73Wb7Yc5fRWLgXPzdROE/1jpeVDtECk
	uWJaAA5L+ndBUy9qbvVm3cG677RIPAOagCS9cNm9qXIfyzTx7JCTKOglkFHLz/WpZfobctxb8VT
	0GZt8+FvctxL1XRyP3Vi1JpH1CnxDMCCUWT+AlQk3fOBnrn6eBlBgL8FDEjK1lCLlOPR2UFGPPZ
	Rgw2E3FS0Lj8fd/9SHYmVvC
X-Received: by 2002:a05:6402:1d48:b0:6d0:4530:eab with SMTP id
 4fb4d7f45d1cf-6d2ff8cdb83mr15020522a12.32.1798732645946; Thu, 31 Dec 2026
 07:57:25 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223183920.421213-1-aubin.constans@microchip.com>
In-Reply-To: <20261223183920.421213-1-aubin.constans@microchip.com>
From: Robert Marko <robert.marko@sartura.hr>
Date: Thu, 31 Dec 2026 16:57:14 +0100
X-Gm-Features: Aa3M54pXkGdagbHNKUxOclMLwcFXYl6q6gQeUnHMwjOUWQodeBkBvbX2OVG4AR0
Message-ID: <CA+HBbNHGfjV4LG9_Xox6_crcnX5U1jWiAygGXdbmAxCZ4RNurg@mail.gmail.com>
Subject: Re: [PATCH v3 0/1] mmc: sdhci-of-at91: disable selectively clocks on
 pm runtime
To: Aubin Constans <aubin.constans@microchip.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Eugen Hristev <ehristev@kernel.org>, 
	Romain Sioen <romain.sioen@microchip.com>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Ludovic Desroches <ludovic.desroches@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Ryan Wanner <ryan.wanner@microchip.com>, 
	linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 7:40=E2=80=AFPM Aubin Constans
<aubin.constans@microchip.com> wrote:
>
> Hi Robert,
> Per Adrian' suggestion [1], please take this patch in your series aimed a=
t
> supporting the Microchip LAN969x SoC [2].

Hi Aubin,
Thanks, I will include it my v3 series, will send out today as its ready.

Regards,
Robert
>
> This patch makes the run-time clock disabling scenario conditional for
> SDMMC hosts in newer Microchip SoCs, notably SAMA7G54, SAMA7D65 and
> LAN969x.
>
> [1] https://lore.kernel.org/r/8701b079-9195-43fb-95f6-a7604b290cd2@intel.=
com
> [2] https://lore.kernel.org/r/20260907132617.1198548-1-robert.marko@sartu=
ra.hr
>
> ---
> Changes in v3:
> - Edit the commit msg, referring to the "GCLK cannot be stopped" silicon
>   erratum.
> - Link to v2: https://lore.kernel.org/r/20261014202619.715573-1-aubin.con=
stans@microchip.com
>
> Changes in v2:
> - Edit the commit msg to say the patch prepares SAMA7G54/SAMA7D65/LAN969x
>   SoC support w/o immediate change.
>   Also, move and summarize Romain's own commit msg close to its sign-off.
> - Restore Claudiu's author and sign-off email to the microchip.com addres=
s
>   he had upon writing the patch.
> - Link to v1: https://lore.kernel.org/r/20260918153414.909333-1-aubin.con=
stans@microchip.com
>
> Claudiu Beznea (1):
>   mmc: sdhci-of-at91: disable selectively clocks on pm runtime
>
>  drivers/mmc/host/sdhci-of-at91.c | 48 ++++++++++++++++++++++----------
>  1 file changed, 33 insertions(+), 15 deletions(-)
>
> --
> 2.43.0
>


--=20
Robert Marko
Staff Embedded Linux Engineer
Sartura d.d.
Lendavska ulica 16a
10000 Zagreb, Croatia
Email: robert.marko@sartura.hr
Web: www.sartura.hr
