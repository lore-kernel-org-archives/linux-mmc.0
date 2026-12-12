Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797117736;
	b=ZgWNbZnFtGz6ScdpX/QgSjAuBFimNjdqexR1h8sjI3J8+UofV/Se6QLU9V675hMJZV57
	 aExGpRXiuPSPY+kb4PylRNcvUH2eeLfkc9G6eZwn55I3ByJAEqR7M/oBmT6sGb6h4VvFa
	 O6I97oa9aHZ9NiGXSXJ/ygMLWG3Nc/LUVfDuueqS4tml0irJZcvkE3szD65cnCVz2T2Nk
	 X/FEEqJkJb331ae93St9VjE8lktJ3ViWz4oGONic9lkLXbAbhu3jqd5ZeOFyrE5xHpB80
	 fGObSPLwbgIkuYZud629488KTlJi/RTuQesZX86dMHJoGkUzcoe3bc2Gq3LU6hcA1Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
	b=s7RTkvho7qEZbLEPULi45jWRXITOTlwo5c5IZVdtZSnZzSN/tGGGkq7cs99hv8pACjU/
	 Pv/zVaeESzV/aUr6rtVG3LJhtrWfG+9sI/BEPI1kVimb0w1obFyl/pgtsfbGF5NgCOcuv
	 gyehlxu1HfQ4BCcv4jBm2NYCvDdcZs1pTMmHeGlqojwJVsNVQ8gncCnD1Vq+1eFdSgXS+
	 1Gs41jYhdTDCXQbTCwyP7z1/QBWNSIcspR7m2D7zhhWd6vSl4okxTEIMO0L6ptE1OVKS0
	 BhCgJrn9kAdfmbVCrjraATetrWRPvJnsc76buEW5M00sytSNIR0fYg2NndHEF0OvyBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDlAygL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FD0606A31D
	for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 23:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lPDlAygL
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso15615947b3.2
        for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 15:22:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117735; cv=none;
        d=google.com; s=arc-20260327;
        b=k6TuxFDZW+H/M64pBgwTV89ZwTxsLEXsFLd64M+HTAe1eSj160zKOW1JYOHaAYUxus
         cfj2zQPR78n28CVoxk/Scyg6X17LpkH8PxzJc1X7iFraqowYT3YMbY4b8V7Ek0rgM2eQ
         qspWvHCj59AHG1hdLmnlDW/t+AqYdIjeQLljf3QKPNHjITivcepsmtPAouXIwJ8sbHzq
         RRQtUpGwDiw5xHt7Frjui7SjvwrYpWFyPhotdQhdxrZaPERrEMd2pq469SCPrKpnLGp8
         tSgYUhR6C4tidh3kWkVGV0B/qdQCD7PGxMMilzNaXtuL4d5FYgnod1eNkRqCd94hVuWq
         Sr7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        fh=IwwzK93BOQu7JY9fYoMua6hCZwK+3TF92jg7XwQ74Bc=;
        b=BEPDI2fZIcIbFNnnhtq03zVSh5fPa4UVApa9ODjR8IWN+jvj2Z98yZ5tcK9z8JIUrI
         hGtz2uXT5bO8T7mvwTgJzeqCNbrZ4thRuNQHbZna2ObRO46DFIZmo0TbuwocepNsIaYj
         wnMbFzU17FxnMUtBCzQU7SWFygh3eG+ZTTq6zpSO3MtZwS/RnUldF0rSubnnZYNd6kd5
         uX21k3O0d2vCfUIpoblUjT5vbD1qpVhN/nM3DZzCZb/x8nhEBOIgKps/V+v3kNRFuuV6
         J8l1oD+P28w4XvsbOwfSPz3oMWGi8eXAyCnYXdyYdnpB3wxtDI0Ihq0s+fccclz2bF/0
         xDnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117735; x=1797722535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=lPDlAygLA7Hblz/rJh441xlVZD2M/MJ6yg0wAAZEsh6Nc3FdwLrmsoIKEA3aikVhvM
         w7NG3OA8a5YwdBLOcHsqDc0/l4b6Xio6eb+6bCz4YINpUuPZuNPhhJojDgOXTn3GRbIA
         jO1FxXjkRorRVL3+vwCSdxlGQuMNstxsgt+FMTVRYwjzUaL1khasKn9YtnxClbBVKCrw
         TD6f1R1BmJEExQDKghLMGPMtRQ9qUymeBvW5n74NAwmreUSI/dZhvT8becxE7WZ+QGU4
         q3NFmWYR1CdpOdZKYsCXvBlQsOmRW83+cBojX6cuTc99Lr910zY4UeUmbAgVZcx70l3Y
         r3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117735; x=1797722535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDe0sueKPyKHoI7YrLOtHAnAlCPMrfHLdJvL1YM43Ds=;
        b=BXA4DRaibBiT5akHT0kzbB+sER4CimH5N5nKNKPlDSaIrKFSLqEcGGGWIUWhF56NYm
         344gK4qUMwnx6AFzy5xZCLqQXqPg8/Z0m7afOoTXXptJDvZ7nKErXaixtWUGPj0LaEDN
         SoH67Zk0hIT0zex02UqZSHxqr6IH8OGtGdVU86h2g/sK/LiQxuFTrk2VQnD6PyDY+g1G
         ZRFGD3mkJbskyqb2JzqYab/D91A8t3Grh1zC68lk8IcLjNA5tww7hXL3QWtOg/S+3jZU
         Knf4XkXp1Q2xmyhl302XN4NE9zvSpvbFRcACheRIlo5G/PnH6lAQa3SOd7qXMUCg0P9z
         rV9Q==
X-Forwarded-Encrypted: i=1; AL+hErGDZ9O1oFCmYcUfjBT6LUvTd/ggy+FvzgJ3Z3JFXQjeZB/ML0uVuEVCIZrP4xkj3uXbyD3A1ydzXrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFftuzr2p9GHFxvZnojPVIdTOSIN5dKiQi/ax6/LWyTD53q22Oy
	foJMJj/7GNTLEVe41ed17w1hFVSIcjj72fbt0GVw7XLllW8W0XilVebrFjKzv5vpTDsIAMqjO9C
	0yt6VwBP2//caNuVxOWAK6n2hFVHMZ3I=
X-Gm-Gg: AZFdTZet++pFr/kMVKrP+jwC2u4Ncrt88OPfpgVIq9vs0sfSVXboSOYWsMClDlPr1gO
	S7+J8ClXYgDCkkhm4O2b/AMUKnkcXDMOgbSWLRCCpTfooJgb4LVfKsjc9mVdSYS9VzgvVjkwf10
	wWOzUTk4KPgyN7Vxq+CfSpW5MYqU0hFJSpTQda2t8Xp1LYG6b5e3rtrhmLSG1uutjf0HpF/tk3/
	fZtNyvOW+wvwCIgZQZ2duaPkCd160KpQfYgJubvj1twLLDJglqZoWxXulAYLjIRjgOUZke+qnoP
	5R8sjiBec7CS4zdTaF1KliNLz0GlEYzKhBP/5J0czLHJ/XzPhiDnV44MWvPlOuXGnuaw4fFe26L
	Uk9LdmiWdD3fHKKq4KY8e6aR6r3ZUcqA+8el7qIkjlQi5EltQklYu7tk4EAPag7P2Dm8rWYQ=
X-Received: by 2002:a05:690c:a213:20b0:8b4:c9bc:e129 with SMTP id
 00721157ae682-8b77272fa4dmr7062127b3.49.1797117734681; Sat, 12 Dec 2026
 15:22:14 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212055706.33695-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:22:04 +0100
X-Gm-Features: Aa3M54o4edtf75bcEdcJ9HEP5yE-j-Ry0Uuejgkbesf1QS5Qg9hcCEe3YWsd6E0
Message-ID: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdio: Use raw locking for IRQ context
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:57=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads
> the command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.
>
> On PREEMPT_RT the default regmap spinlock_t is sleeping, so those
> register accesses can sleep in hardirq context.  Set .use_raw_spinlock
> in the regmap config; the MMIO bus uses fast I/O, which makes regmap
> select the raw_spinlock implementation.  The critical sections only
> perform short register accesses.
>
> host->irq_lock serializes the command register sequences between
> meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
> Since the hardirq path also takes it, convert the lock to a
> raw_spinlock_t and use the raw lock variants.  Behavior on non-RT
> builds is unchanged.
>
> Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register a=
ccess")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
Only two days before you've been working on the meson-mx-sdhc driver: [0]
You took Sebastian's comment for the meson-mx-sdhc driver and
incorporated it into v2 of your patch.
Did you consider using the same approach for this patch as well? Why
did you decide against it / why can't the same approach be applied
here?


[0] https://lore.kernel.org/all/20261209161130.Qz2Vnt0p@linutronix.de/
