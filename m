Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796365763;
	b=w9l+YxPCNubXwb2RTVuD1FnMbYjRl2GgNGrDTv7YTfMEYuvcR6DVt8vcAlmk89Zp81U9
	 2UE/Bb5BJ6k/Fj4qIOYZwIcyZAnG7XJEofgUv91pZHZcnLIf4kIpW+N/lXgqhwXnpe47I
	 6GCx6aH5TK9Hsf84GlTlNlkMnkWoQgmiCcF3/DeoybVvtZvPDO3CZ7lbXWDsnpGnclGOI
	 scBHvL57/YHb3eDTtSFyGtGGmUzuMrg+0whhWwTTIOn9SNvRw929yPDKF+xZhL1UAZT9z
	 /8avECtdvKujUVI7PrQelLvEX8xbFVD2XkM851+5a6+KoVhbWtI/VoPagq3ddBE/2Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
	b=OO3c5GPXwDp4d/gxXfMMYGIUFtvwpKMPORDeJo2yA0Hlrm4Nt2U4oYhkdc8uMed66msC
	 fgsJDbwzRs8rO6pjqcrhsvhY2Y3UqieAWPUzLyZJ4qi4TOrZn2bkLW1gvN+YaayTbEnoF
	 vXJTJsaRabj0cUHITZjbMsqadVC0kTOJn08pNNKP2/4vishU/t1XQ4V1ICW3xuTOhLID0
	 oCNtSJdNJnB9lyhHzG4baOQBgUh2u2tSMJKdKRObhd6IZDsiEoVMmeDcFOPbqSj/wdU4S
	 yo+w1oUuHIIINFLUk9fWW6YhipzN1poCHjaFF5ZduJQTJNvhvXNZpZDPABWGxg9OI5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZC5kiFiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3EB606A330
	for <linux-mmc@vger.kernel.org>; Fri,  4 Dec 2026 06:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ZC5kiFiY
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dabd38cdfso546334d50.2
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 22:29:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796365762; cv=none;
        d=google.com; s=arc-20260327;
        b=cUhn801m6PxeXzpMjlzsMjh4uzu52Y0LOJ9Rn7txSBmcZZVcYgx539RoyBkStQc3js
         bj0Kxon597pp7MUiKiaWLU7WLNllSrsYT4m6aE1VtmTtYBckC4YHMBind42zSlTqe94w
         Tk4U4jeSXx6Yuc7jpxxGOEF6o9jOnruk6lMcnXrLO3uRSaKJ31IkNljLJeuRwdBif7iq
         glOLmafyZjL5FU34Z1ZRpIAbWKPFsmVibvRwP9pe38b8AQvYsrqgF/QT/VqbOSQ4etJK
         Iyj6sHZhU0X/eXoLFGXnKleu4k6UYM3zxo5G1UCekDOmYPf8a97iwnKhwtlYdz4HrpL0
         /O9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        fh=IxxvsV8b/Sqh2slIKAzu3JjKPsLF90tENhmcM3c56NA=;
        b=LnluQg1Z3BQO/5Hm05xgOL3ekFROjvlUzMTyNqI3UafKy/6qei4CjIGDC3d5xVQzj/
         Hsyra6WpjbX+tNQ0wdNVAjTlhcQKGOlb6sGCb0EfU0NnwyOD/IA8k+rLsLfv/B0MhxwG
         DEjfD53f1mpTSBLdwAxph7nu3Shqt2mUZaftIuAOpib0zX5bfi8U7ZSRwQvgGoxqp+Be
         3kflElycspAvO288GpJDY9BSDexFu/rwNVrtkDVMYL1brQeXJqWXnVaEnyBT7Unl/MCG
         wullPdqzdA+BUBZ+KGj4JstTg7Wl21MSkF0v6PC1m4A46DTJcBZLdsB6eSO/Xxwh+tIA
         wNnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796365762; x=1796970562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        b=ZC5kiFiYTuYdxFShr2/NnEo0DSKVNsrtbTgVVjabtWuZLjPR3guHIC1UNq5iuTzYzK
         KduE/XbQExrJ238K6DUINXsmgyUZGXPPjaNOdO9InbipC/M1Z4JEd7oXdYqfa/9/oNFr
         0Z7zxvC4P9hEtGpIHtSp0A1cHUJwwdqFvmM5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365762; x=1796970562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHNMehjig/rcg5XxZSizjejR0jXJh+llzZU37bfjt9k=;
        b=n6SGKv3rClQziMaokzugY3pkFTMJAK4sARRyNgM/sCctJG6fHrU4ysPyFbEHSgXXOD
         OkIZsGVGyaOE6Ibdr3jz6SG8wZ3JdecTkQbiASSIMiRSWaUxw2ce3SU/GhwxRS8G4Kvr
         K5Fd7kIeKFAScY5RaR5vSgK0AYU+cSXkI0/3br7HvVTjuiY8pSzp8yRsIUqoy0AS/aQ6
         tdXtl/5IEnrWctj0aOrcMr0Iy00ooEpbKI7ac9lOJNQnk0ICGejRdSoWsYOU2WO4wHN9
         Ua7520fzLlMdFbmsxYzCye1XAxwAmrd8umQAkx/ZKNVE4PC1gMuAXsvswd6oXaGWTH4l
         zisg==
X-Forwarded-Encrypted: i=1; AL+hErENmzVGQ9Nr+299uYFVPh7iYLQhNg+rGPoLPJuKkYlKZ+mqEStDFOMcZZZEFW0D9aWpBlQnHuXhJcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uETL/X31QIO0xBGBDcjwXA3zx6AUtzze/2z3KsZkmUL5oqOkQ9V
	Ydb3j1RCTovgQfziDmSPurGitGIGBIddYcHadv//+zbCU2S8u31IkkPgjYJj6S/JR4nbZ7/NvQK
	Wtp+spacoypePYPsETpbF16ZizOWm2kyzV9Aashyb
X-Gm-Gg: AZFdTZfFlVOD+x59B6Dglx3nufYXK5LmkXhiVdk99ipU8359/rwPwQ575kreirMUPhw
	SzoOM6YYl0tGtSbnAvi8k6EIdh0sRKU/bPaA0nPTXWp7TyWQbjfDr5pNr1OSopl3nqjf1t1YTM7
	fHFLOTHWMTJjU2PAEVLw4cDBEuuo1dkocp2MIbPpDpWXMoHsXD5AdaywSWR8ZE0kDgvbDzDyybR
	1a6wVXkfRrWfqyKRtUuQD8/Q8EDh9ve+L3OcKE8C9LJp2ZjMXiXCbhKnMT64YspFaoWK+2lNFsI
	J/H7snsJCT6IFYxwEvgIp4Kyg4ujUlYGgu/7T1jTFgkpy6EPy/EFX7gKDyKmQdzHtTfE/+PNaFd
	q8veHILQ8FLjBquzpPTGUKdATn8a603dvmwYzlH9lMfeQeeRQY9X6CsP41C9yTY6hBCvcMJk=
X-Received: by 2002:a05:690e:169e:b0:675:617e:6c2d with SMTP id
 956f58d0204a3-67f6ec4b405mr729255d50.25.1796365762542; Thu, 03 Dec 2026
 22:29:22 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org> <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Fri, 4 Dec 2026 11:59:10 +0530
X-Gm-Features: Aa3M54oYR0zDJqS4qimbFB64crWtIsabFY4gWJf0zUth8WVrL2j10A3xMUwmbow
Message-ID: <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending in plain text for the mailing lists.)

Hi Ben,

Thank you for reviewing v2 and confirming the LPM ordering on both the
runtime and system suspend/resume paths, as well as sharing the earlier
thread context.

On Thu, Dec 3, 2026 at 7:22 AM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> In gl9763e_runtime_suspend()/resume(), this appears consistent with the
> intended LPM ordering.
>
> The only difference I see is that runtime resume now restores the HW sett=
ings
> as well. This may slightly increase the D3hot resume time.

The reason for calling gl9763e_hw_setting() in gl9763e_runtime_resume()
as well is that PCI runtime PM can also transition the device into D3cold
(not only D3hot) on platforms where runtime D3cold is enabled. When
waking from runtime D3cold, pci_restore_state() restores standard PCI
config space but not the GL9763E vendor registers (AXI_REQ, L1DLY,
HS400_RXDLY) or the AER replay-timer-timeout mask, and gl9763e_resume()
is not called on the runtime-PM path.

Since gl9763e_hw_setting() only performs a small number of PCI config
accesses with no delays or sleeps, the added overhead on D3hot runtime
resume should be minimal (microseconds compared to D3hot -> D0 and SDHCI
clock/PLL stabilization).

If you or Adrian would prefer avoiding those config writes on D3hot
resumes (for example, checking whether the settings are already intact
before reprogramming), I'm happy to adjust that; otherwise keeping it
unconditional is simpler and ensures runtime D3cold is always covered.

Best regards,
Athira
