Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021837;
	b=BQiMmW2CIZF4f8pNq/qYQGo77L0RKyj/v52WFOVfwdG3NPN444Yt00qhcCvHtWb1zJTH
	 LisqoEFFp+qRJcwClrsLUH/5CtKd6tRdOlaeKic69BcNX8swEWes11Iz13zyqNi5ZKzu4
	 HMmDRL+13ywFiIUVpQtdmobM1BH8jUyC1bLVWFS9lG/SH6xxFk4JyiuchuVk57G1GAdYy
	 0HdsGNxdEic71+SAocTlZWxLcBvMpRSfSbGc+8SQO4LDf4nP7rU7qQTGeD0chu6Xkz6nU
	 xivksbpS7Jci1Ij7rN043nEZJKAKeDTF9H16TH2Ap4diXPHTk/YhdyweaSh+pB391ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:
	 Content-Transfer-Encoding:Mime-Version:X-Mailer:References:
	 In-Reply-To;
	bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
	b=NYTJmRC6jXIeEA8JIrRy4RWhaES3Tq5rRxfT2BID/6d43VKat8oVYUwbq20h8AE0IIoB
	 xlAV0y6SF4qL6NbZixkuDjS57SgpZxG6uu4QN0VeTls7BH78sXUfbfymYpTH08lABJluY
	 hdMVNfh+DmueZKBIQao0DbRrdrM5eAK9f1RSoF4LN/r5/0spGuphORgf4weREl8/b+ECN
	 0LSiBzHU83117urq3dXZX3uk9sjBqhppR3M0TxCiwZ9UumWv9LqAVcx1eVApbkApRD1x9
	 S++9oXg1iWoH27Brt0EFCEaIjSOv4DhQZeVsvB+eWAgxpSmlW2GGZNDWgKhHVGAsrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f1fALNNa;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF69606A31D
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 20:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f1fALNNa
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so454869e0c.0
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 12:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797021835; x=1797626635; darn=vger.kernel.org;
        h=in-reply-to:references:mime-version:content-transfer-encoding
         :subject:from:to:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
        b=f1fALNNarhp59YYinLtuDFiAxJa+Uir/k2XSaGtOhHfoLuWlLx2L9/+HbAbhOfZjRw
         mjfHaJEpiV409qWRjVOGEFqON7H5chzForqR2rW7YW+DMHITmAEBxDXYNZd+RgcaE5Wo
         oOAUNHlHR+q8tmbkDdqsUTohY4cw6l5buOnMMgNjEMMtUnereiZeXxQA38utzwfyNSct
         eveFYN6mWunfb3IpnGZIJotzl5BWE2E8qN+uruGqpjwXrzYTWAaxQ16N77ybTGxJ2ZB0
         IUgGq9KPT69ElB4RJXWsB+6Jui8Qh5P2ykUdRTf2sqjhdp7jOkBz6R8StwmwTsIRw7JW
         AVZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021835; x=1797626635;
        h=in-reply-to:references:mime-version:content-transfer-encoding
         :subject:from:to:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brbyI3cZZkYKQgyTABUWgqaCS42D1GecHKz2V0jQh2I=;
        b=u9hzpSxNIiRkJ8wzYpdcJNdoMkg90ov6HKATJNgBTHWZzuNYYK7N5pUQfv55vYZ5jc
         vznenPkb98dXaUmSTjAFLt0+m7X+dV7kIdIWI2ytJKgVq5ZWZzNBJpdTBRrTFoJeBV8S
         YKHSQSXJynxwhrckX5P/MK5Opq2O2h8hEn1fXpdVoY31+oYaWBCSIR15gJXgAzHmhewh
         B3NKThfhnPQfuwC6ldgfrrg9lCqwPhhsKXIMEmDfftIeAXJy+owm9OyITaSYXF6m79i+
         Be5GqP67wIjCmYtJopXHJgiIVpfAzkEIZa5oUJOr2pKi2E4cm9lXsQ+T0z9h7WRr1Ccl
         uruw==
X-Forwarded-Encrypted: i=1; AL+hErHB1VaRDCaeiho8lMKzP0NKwQJQ2JUpQWSpSqNfELZtcvnF2fyO7Vc85Id4yXPlvv2plzEb1Ww2z5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA7EL5SUZ5LZ4Pk0Haa4HhcE6QxqN08upTXoNyqDVJNPuwLw1l
	wpL4MzGUvPGlTIwGJQt4Js3vKwaN7K9EUjjTEEWJ+MsXt+hkZaAzHWf0CkL6mQKAC9I=
X-Gm-Gg: AZFdTZdiky+B/bJ6cZNGzel5O6EtGAwgGtN9CyM8uYzoSjURuvEBJY8T0K/Q0dTtg4t
	Q1IGY2gcS7nMpsPtr6wt5Z65bEEw252xXSShi+HJVhkyOHtz6hen3npYwnlZMh4POsgeqOcRcok
	9cu2JIR82q/LoUj+X+v4kvR0lVQnjQ3Ak2kmXfreCo+J69aTP/af5wf0y1LJaSJ8BqHcg+cw+9O
	KZQ9tsOEdlrsMOWEsbBWtEHeEGBGIRpLrRruiHnmPULzLDZpprNT2xtKTYinON671XlCYiX/NRJ
	8aBaZkaevNTKU+q4I7QJkbLnHP1ex4Cxp4O3mtvM83Hy39rwUCMzVsg+JGogvI5tbz+QruNY+Ed
	sLHu9YhwN/ENzXFwNBdyw+9sNHzoBkK7m3iF9GXFYGfr65QIzoXTAyl41cANZ0H6ov1URdF0KAL
	zk6L9M9x35B6aJH48a+OxS+f8Ue8VzQSrb7pvKGNhkLyx8LmFvQbB9AD69YGQuqEyKullmt2R9/
	CutD6aweDC44IKEpdx349Np6aQHdJKi9dU3OOXKaeaaVivwET5sBmsFowGK+VLk+jvcjsv4f8xZ
	d3uSeKdu9MI1WoqkTR+loNNw4Vs6XM/4vDt4uX04Rkdk2PLAMHe0tUX5sMKq2F9k
X-Received: by 2002:a05:6122:468d:b0:5ea:c9ab:bd86 with SMTP id 71dfb90a1353d-5f0676a9482mr3364150e0c.21.1797021834991;
        Fri, 11 Dec 2026 12:43:54 -0800 (PST)
Received: from localhost ([2001:1970:3847:e000:1977:be2f:4a71:2892])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c638f3csm186339e0c.13.2026.12.11.12.43.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:43:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:43:52 -0500
Message-Id: <DNI72P3YISBW.2D1T7ZMVF12PH@baylibre.com>
Cc: "Trevor Gamblin" <tgamblin@baylibre.com>, "Hung-Chun Tseng"
 <alan.tseng.cs@gmail.com>, <linux-mmc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Vincent Legoll" <legoll@online.fr>, "Long
 Wan" <long.wan@linux.spacemit.com>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, "Iker Pedrosa" <ikerpedrosam@gmail.com>,
 "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
To: "Yixun Lan" <dlan@kernel.org>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "Ulf Hansson" <ulfh@kernel.org>
From: "Trevor Gamblin" <tgamblin@baylibre.com>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.22.0
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>

On Tue Dec 1, 2026 at 5:54 AM EST, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.
>
> Reason for the RESEND:
>  Rebasing on top of "Introduce tx delay DT property" [1],
> it would make sashiko bot fail to apply [8/8], so decouple=20
> the dependency and resend base on tag v7.4-rc1.

Hi,

Tested these changes against a v7.3.7 kernel built with Yocto, then booted =
on a
Muse Pi Pro and a K3 Pico-ITX. No issues seen.

For the series:

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> =20
>
> Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba025=
@kernel.org [1]
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
> Changes in v2:
> - Fix clock defer probe error
> - Fix pinctrl state check
> - Add macro for tx_tuning window limit
> - Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b15c=
5d0f64fd@kernel.org
>
> ---
> Long Wan (6):
>       mmc: sdhci-of-k1: No pinctrl state switching
>       mmc: sdhci-of-k1: Improve power control
>       mmc: sdhci-of-k1: Configure PHY mode
>       mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
>       mmc: sdhci-of-k1: Improve RX tuning window
>       mmc: sdhci-of-k1: Implement SD clock gating for voltage switch
>
> Yixun Lan (2):
>       mmc: sdhci-of-k1: Handle clock probe deferral
>       mmc: sdhci-of-k1: Drop duplicated voltage settings
>
>  drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++---=
------
>  1 file changed, 66 insertions(+), 18 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6
>
> Best regards,
> -- =20
> Yixun Lan <dlan@kernel.org>
>
>
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv


