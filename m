Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128320;
	b=5QfI5lxb0ZfHI8ItRsvz9BeBRlUkeVq+T3aT+0GztLVg5jM8VzV1EElUTW/ttEDt1GTj
	 IJGDhe6ss3Q2xEq465I3sb/hvEktp1DAZC7CbczUbDjl1WTJLWGIa81/AxiZCNckH9otz
	 MEqMyiGpczW8dCPvMzNLHCNqnieOS96T6R2Otxcc+BGIL8lLBlBzKP04Hv0vEtzJ4JUUG
	 N788XBoHJb7hNt6oKX4dyXtESlt0Psw9TTv1fHfN3hL0RI/JpmCyhbZMqAkO7bhKFeOUH
	 u1Ip8AhOv8KJD/yBFKuYuBZx3eot44gUTbw/GRaaLH3wsjDafqAP4w+TBAnTnWGk5dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
	b=NGPfA1T4pz1ModL13Upju+Q03SvS5WuUWQi1lQUuDqhQIdfBEWe+3RsEEZF0cQUvyiCS
	 7gZkhrqcQvxXpg5e9RbqKaFKh6uiK8lW1IvMLO9+LcNkhZeHxiuDtiTGuC5TF2AGLEIqr
	 xmTPUBtASFueTtR8f3gscsnHJ4Xbs9k7hV4xLbrie+5g7Ha92Qw2ml5nYsLuoqx6xY4A0
	 sYkLFaQrxA2SdCvLLLZyAwvRsgzAEwJ+JDDOTOfl6gRyngNJtcrTqqRPwIKZRtmcX/HCU
	 p+BZyWf7NuYl7DCOsnodHqX7GcI/eRCZHxEwM8tT56Paab5ht2ST5b9VDoV1IRxHV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vp7+Jcsm;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5063C606A325
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 12:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5063C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vp7+Jcsm
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0464dd6b6so71176805ad.1
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 04:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128319; x=1796733119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=Vp7+JcsmVygO3ITfAKl4TNX0XkGzO1soySvyGuBjRWmoMqrf0A3azUHAohnkftZEkN
         CkG32fz8qV18M6Bo134HdF6naEo7AVI4FgLtB0MSL1w14Vh238B6tRqVGUqfXCKpm53B
         hxNFPD5gVLvydStC8r03wC1MS1XjI8I1umJahVKO+akt/WwWGbt68Q+Z+DSqjaB4+BaD
         mjJjV65gbCA1BjsfARbITv3H/ko70ScUITmpfM6t0EtGOGNdOm2uN7nRRDqj+AINA/ih
         os0hNB0hQ4WLHcQQ16n3nnULfoVZzC0BpFbXuDbLI8FIYNFkG7DbP6vg8GEI/bkDeWs+
         vbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128319; x=1796733119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxputENLIQE5K2P0nOitJG+KOSXqXckYb+Decxw3+m0=;
        b=ioJbMP+C/F7unwXNMEzZY37iCT7R3hEUpBuYdBi/3c3BCHT+0NgVpmAOWVlzytB91Q
         fAwPvGh1YcxiuAR4yHTJvEa8rD/cY8lCd/UI5oFBT2yxFHunHyX+jnMas9Pp1GZcSWtC
         SMHiq+YGERUwlh+k8zOx2Ym6R9tHoK8X2Co8eXra8hkAUoG9HAgoxBRC4S3fHfBqsDUZ
         QAyki7zvPglJiz0p0ZihAcmrUztKPf3zcXuTN0qw6yIbsRFwmP1pKgCLB7mZ+DWOmwFl
         I6QZ+ZwMBCXV3UOdbWb7kh6BDSL5W1hvE73R83ZqP0I3IEoT7WNRKDOM0t0nUCIIQF49
         MG0g==
X-Forwarded-Encrypted: i=1; AL+hErHcN5MHB2vGPyZNhAsRNcQJqnu7KTlGp4jHYtjvgjrDoETARnte8NDB6qHfNeL8q7MpOyYbfqR3ZBU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AdjfgWaO5pFYZNQZNtsYjyjnANMKrXAGlPsSTb9oMjf/UkLeV
	zuK3gC2/3uz2KuMRXaJzQbY8ywXOokOtXWoaH6it6X6pGEAnbpPpuQby
X-Gm-Gg: AZFdTZed5dH6vj+7JxN2cHt2JnecXH+JBrIOfdBLbt3Y3n+qj24aETSWotV/kTNToi2
	jp0RlW/7McSNdUE4OyMVq30tPWPo44MCmvSscuVuy2L2Zt8/AmcIvi+K/QUpZo6BcXMbXuFj2Fa
	yc1gGhXppINbAsYMJ2Q2MeJgOrIXk0SXAvnAjJhPsVKxsKxKVTdchglyZQtKd/ZiotB/UXsZq7a
	Upu+maNRvruBrqzVjVhGrZRgHDcG/oo53/Fx/XOZtYyrDLDdSqFcIzb+ykl+IRSgfN2uacDGfCt
	CcGHjrF+HtEr8hKUE4p5J6scDE11zutfN7QYehHLNZMsbEkbHhP+U2M2Fnd+5KQVnNEz0vyhBIi
	qJp7n/d1KVwH7klXfuAKpMg0nEZcNP1Lv5B1OUSFqL5hIfFyVbBVIpGSkfaB1O8qzuUNqJXv8Gx
	GAi+pgygi036deCumSWLHRSmcIxdHDjLh3SshyN/HFmpvQknDnbN0WEFFdLvdP0lqlSXu7YWh7W
	6atoLEnUsvONNZwTHtP4aaQ5ilk2ZSLCJb4M4ndWgf9/eF6UeEYlfF8+RG1Qjw936riROXKnooT
	MYds/BYiND7v3tsj+Z9qHSYlft+TmN7Cqw7zi65AJIyvKkZ8nuxqmLPwcVPl2RAG9ug6qdF1
X-Received: by 2002:a17:902:e88d:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f03ef870f4mr391544985ad.5.1796128319469;
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm184324165ad.63.2026.12.01.04.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:59 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mmc: meson-mx-sdhc: add DMA bounce buffer support
Date: Tue,  1 Dec 2026 20:31:50 +0800
Message-ID: <20261201123150.105-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
References: <20261031200925.3364-1-yuanzhenpeng210@gmail.com> <CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com> <CAEDN0nDjYLE5hy7gVLQ3hv1WESVJQWgc7T_8aLqzRui036A-_A@mail.gmail.com> <CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com> <CAFBinCCxfp65Fe0D1UnupghgiOkTB0-m=+L0kNSOUm7DzRFKcQ@mail.gmail.com> <CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Nov 10, 2026 at 02:39:46PM +0100, Ulf Hansson wrote:
> On Sun, Nov 1, 2026 at 11:52 PM Martin Blumenstingl
> <martin.blumenstingl@googlemail.com> wrote:
> >
> > Let's wait for Ulf's feedback in the next few days if it's something
> > that should go into MMC core (either by default or opt-in) or if we
> > should keep it driver specific.
>
> I think I need to see an updated patch to see whether it makes sense
> to move this to the mmc core. And even it would, we can always apply
> it and make rework on top.

Hi Ulf and Martin,

First, please accept my apologies for taking so long to reply -- some
personal matters kept me away from following up sooner.

I have now prepared and posted an updated v2 series as a separate thread:
  [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
  https://lore.kernel.org/r/<MESSAGE-ID-OF-V2-COVER-LETTER>

This v2 series addresses all the issues raised in this thread
(https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t):
- Patch 1/2 splits out and fixes the DMA error completion bug flagged by
  Sashiko (checking !cmd->error as well as !data->error, always unmapping
  DMA, propagating ready-poll failures, and keeping mapping errors local).
- Patch 2/2 provides the cleaned-up 128 KiB multi-segment bounce buffer
  using data->sg_len == 1 for direct DMA, devm_get_free_pages() with
  single-segment fallback, and bounded max_blk_count for SDIO, along with
  the MMC_CAP2_MERGE_CAPABLE comparison details.

Best regards,
Zhenpeng
