Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317231;
	b=kCnHYPi7sJKwvBDOHk5G6iwgLJuvh6w30K+PUd8GH5MBYkWOJzEOmLDnr/llJQULu3xh
	 vqxU3vX5FQf2IghrymXR2tB5ObhBgqqe80CQOGU6esSBjH7i2vYV4llod0LPGOxsN90UP
	 L6mAn5tZy0Utgk086pjxb/mkNPlnxTlA25rd/QrvEqjA6wzQhbzSMTGsqMECSGGgHErs2
	 899O5vBvBTkx2yVaXxGGVuI8MfNsPRkaA9DqRcKDPVNBu5d1SotSOT986UmJHALzy4gQI
	 yNy4XgDCXXd5/x6kX0qy2GdXlY3rGjm4Xf/uM9qARiq5kDAgimpKkGOPnCnWePMPyRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
	b=M8pJbY82z/tA/BGXy03KUuWhIln4kM/bTdP0Zx6V0kLUAY5XbfnTW/pEMD5K8ENbU8vE
	 2zMWxpxiLPdIvSxDE8ad45yg/32ubJnbaBUNNKIAAvT32JlPe+ttyPjTBvMixQiZXaJ/P
	 exjxJfa5+mPwTIK1pKDJaO3Kw64+qlX6R4m/sb1gPni/Wl93tMwf8qCAgPZjay2Ob6gk5
	 DjoZyOPhIR5AXXL/JrMYP3giL61jbKEXKDzAfMkKgfrlb9uBSADY/IlWsI7jiyg8GDcLO
	 gaZjwq/H18SMiRtA0n2oCazl2VTTYYmJzPEmGq2YLvjEUAwjn4elFNaQWJyOYXH46Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="auydA42/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCAF606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 06:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCAF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=auydA42/
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0d126f631so3724867b3.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 22:47:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797317229; cv=none;
        d=google.com; s=arc-20260327;
        b=p3ouWLnnDtdydrBc4Tw6hH0iCi2iRox7TMF+14bCtl5buskJ20cSDaMkOMcWFkzRFv
         bIwU0+LbAc/BIHIeg0rh0zWioyqJGf82hUaQFnKSY+xwTP00OU9YRIB04B202srw6PSq
         8uEFPNMdlzosuJHMY/6twumHJaIyEfEoJBLIQAWx81dewu+rbSvODsqBT8Pm44obJKKt
         yGczwNMxTqtWj/89EmpJ3GQns/qs1SYcJzc19PgBjmkpOw3E5Bw1vb5/FxT7dbG8t+IY
         7p3B1c70jY7HDeuPu36MMg0fyVxivHrHCLzXyoFkAL8UZKeK/b65TwLSdBGkcYbM+4wr
         sRrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
        fh=zYqxH1ZAA5g/c5Qzi+ov4jNnYkJPP3nM51mioVTiWDc=;
        b=fugufYnvSVMuVPdIjBLLINKTAY40FvgNFV97Q4zA4uLlpoTTa6JQxlEWixUsUVzaoW
         W3FlqHtBhw8+HMQDPx9JTJuchLfJ9dhwQIooZBYJHEE08xFMbIwuzEHEPeVA3EhG/u+Z
         So7yJ/TK9wBMOXGTCjizq3R0fjKxpWOtxRME5iw0onoO+dI5LCuCklYYQaujvDVBNxi8
         qgZJ7K8RmmHz/Am3tcVQ58jjjh/WQS+rH1teWhisVU8CdS6CVDKm/hHOYl0YE3hcVnDR
         zaBAhqSgGCfjE2nWl0042fRuBTC6ZPxtyYfLf87SoisMshNh43M63O29w1ZuuOXb/6Mk
         7HNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797317229; x=1797922029; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
        b=auydA42/dYawWykJuaa9PnyrNveMY79dJPzcob0d2IiNTnG3vFoDb9LJ6YgvMPl/ek
         bRef3NbJkQiE3Shbup4vme4NtfouWlflHQZAYNqFacfaqZ9q28JWNC9/C6knqRgJvQQS
         2jlulhmkswhNEsxoYxEzIocz/DdPptTQuCpgc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317229; x=1797922029;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uY8/E6f7dWF4Yostb93ziA55me+BB28x+6IjNj593VA=;
        b=LQ2b44YrkQzABqpEhGwCvCr5d9w+7HnGdos7GbZ6I050FkJdCQ0oqBUN9Wq7gtcmlU
         MFFDZ6evQ1Uc9m3V/ZXlGpHoX1l78ICZhExkmjor0BdJJ1s46fLSUYaG2EVNlyVrebWm
         BFE8T4Psgi4JB3a0eTJuMwfFqZJaC3O2cZUHKKEr++NHYXK062WrYVfGsjhag9wLewBC
         Kx1WEyYQ2psofeAt0zJDNwcX+/vM4XuwY8sGyd+Sss/mGoJLymOwjE941WnYfkLmSw35
         ozzld+2qrc/gXAAww0fkDL/06I2h8T96eP64JsZsOPBUi99l4dAVVSasGKk8tMHDmFq9
         dyww==
X-Gm-Message-State: AB4q+uGwLW2fM6qXXH/XacWUCn54m/FL7x5Y1B3JuHJG/vH2xGtcsbyL
	UHN268AIamZWCvHx1+IGo1z0TRmgd8bIJAJgs7Yb3LYhzcIjaqWjvzVYhQTMv8YpWrR6A3wKWdL
	LLatmmphpKW6smMkhLlawAK1/NYR8FrFgFiba49cTFn0fPCZrM3+Ihw==
X-Gm-Gg: AZFdTZdDAXxd3Z8mzk0D6xC5ZvcS1kwlU/r042L4t3KIi+l8aUJ+Tk51hXtDLo+SXBg
	Zp5NPrqGGkZQRQYQWLr33yFHH8SFuglUw1rbEK2NnEprD1Ut6nbRI/P8OAC0GPDlIbi3fbzgoF1
	PB+rKIYe7X5CkrYMu64JQJxOnU6lGI25MAJlV2v84GeSeSJJBdruUcQx7Sf0ZVlNKK8OcDlNrHE
	7YENmNpir2YzVlOB4H8zKja0IeKH9uyNqUV4NebvqL+bTlm47sb7lWeop3TVvj4PVK3OXZE1+Og
	uGlMD9n1XH68cYNLYqHGsX4WrrELP1dIKwFd1watKYxC4U7eibsb50ha4XGxRIwsBOCCsHZDgTr
	6V9x7uoLOOKZQddNd2CkzDlJFjjEVHSSv7EW8XQ==
X-Received: by 2002:a05:690c:e20d:20b0:8b4:f757:6ff1 with SMTP id
 00721157ae682-8b777889942mr23832267b3.40.1797317229205; Mon, 14 Dec 2026
 22:47:09 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-fix-hs400-clock-v3-1-7ea08df40078@chromium.org>
In-Reply-To: <20261201-fix-hs400-clock-v3-1-7ea08df40078@chromium.org>
From: Athira Palliprath <palliprath@chromium.org>
Date: Tue, 15 Dec 2026 12:16:57 +0530
X-Gm-Features: Aa3M54oFFpSP3g0dycduQ1fUFJjr3SniaaK1iLTOabcD8kvBMgrPZXgWnp51dAw
Message-ID: <CAMdUbCOgmzd9nLtu-0KCDk6Xkz-xRHnZGjtOkfG+fz709aXswg@mail.gmail.com>
Subject: Re: [PATCH v3] mmc: core: poll busy at HS clock if CMD6 errors in mmc_select_hs400
To: Ulf Hansson <ulfh@kernel.org>, Ziyuan Xu <xzy.xu@rock-chips.com>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	palliprath@google.com
Content-Type: text/plain; charset="UTF-8"

Hi ,
Gentle ping on v3 of this patch when you have a chance to take a look.
v3 adds the EXT_CSD_HS_TIMING readback check via mmc_get_ext_csd() on
the fallback path to confirm the card entered HS mode before switching
to EXT_CSD_DDR_BUS_WIDTH_8.
Please let me know if any further changes are needed.
Thanks,
Athira
