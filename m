Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057907;
	b=sc/FN1rXo3d3COf77yQkqRCj471R9++/z/9ZO8VP8ugreKd2gKsEZxHhJ8c8p+2tXULm
	 CyGg7lwAck0NE8LnVTIsmRnTWHOozT8QxDMozrhaiO9G2XUcHmFFsyDA4+EPH2EzVeTI4
	 qcKitaH8xnTbisUbUxq7UZzv+UVvYZoqIc0Y81KdlRi27hGnFjyCHW12s6OW5f0DqQSv9
	 kgdq+Mn5qACBDySzvB9UoI2sggIJvGSkd08V8s2D121/6We8PyM4qAcsNk8GGcVRyRdcX
	 RGcji8fA27WvRuvogImW24NbNN07vGwUmP4D7OgYOUSYpuFc2Ff+IZOlIv0TQeIfI5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
	b=S+kYRcuMdQPk1ZB1+NSfiR/4XbpdH/lQZCrFlCICsGgHj7lOOMYBuoetyi80J/M/chGl
	 +06P/5ZlZtAB7q56QTojd4X2gmKUvNyIbWz8HLQxhB4tC1j3g6hgucEtb9Os+0rfMloJ5
	 /muLzxXfi2ZSlEtTL3CVtpxu5O9KetzDrk/O4x010Jh49Y6JRCL8h7ZmNA6yfjLzQnlkn
	 xW34spy53Sp7L0Wxmcwp4CY1m+44R8j7eMU8KAXQ78isuMwMAc2gBwJ9Gp2xwpe3gTC08
	 o3074lwsgBBLMxRG0bkZcXbtWS748DhhA1WQUqWrG9bYpChHdN+xONQ/HUbo8d98ETQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNLoS+9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3749E606A325
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3749E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNLoS+9Q
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4af81963f35so7650278b6e.0
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057906; cv=none;
        d=google.com; s=arc-20260327;
        b=BuFStnWqQ58D5OUK6D6t/rZEYJ0zt+UisgQOtXL4cHSfv22TE1uQ9qf7qDMO7V9LkZ
         ZgHafLF+kRQ6ic4wcZcnje3wrbIXtY0owF2K1X1qxtEhmJ8xj7IBl+VLPPDy83Bvsged
         +CIeShF4ldjZ6gnjTUBhpWrx8hQOJh+6k7eGnfbnkCOrIHT/cfWD8gIo0E/FiXgc8ICX
         oDCP3K7JW9dRFb/eRqiaeui1l7o1sX8N8lRo7bMD2qLumeeKcznjE+d6aHAhQ59bWYJD
         WsrZPGmSd0/dKUs8CAcyWecN+E/rFQgDww8KBQ7kLcgbUJddggpAv4tRYxQmWJYaRqPZ
         HQ7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
        fh=P28bVdJU+A/77yz1tX5YPRpwcE+tpHk2s+AOGBHmrkY=;
        b=OgRMXhJxMy6FWYFkWs3wgQmtE3jRr9I27FvXchgsid3S0CYX/nVbT9hrENj0AmDlgi
         U3yd+xCcAsE6kuckGqFlzj8h8MP0aSo8tzW+7LSjxYrundTmDebM9MZq6pgWbmymCXsU
         4KpLdOqcx5a2zAOpPE9hoauOARxmEczelPm1pFVQOoKhWiL3Pmkd0fp0vt/fxnt/Z8rL
         iaAjRlhBpQAJhmgd12yTpeqoyXDcxDZw7Ggn/G2zylNSr0CcwZ94Ua97eaVJ06gb6bIv
         Xx+a6mhSxh9NkhwwzU10OWiVY95fbtuyw0iqcnwPOlNU/LYf61vlLCVqKTaayVrRCvwD
         /AzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057906; x=1796662706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
        b=aNLoS+9QFrAdPOLoED6wL2VwrGEaHBAjata6dz1Ov9DG5i+lzfFNOPOaNwiNBsJ/fE
         Du+VOq2TDgUberwnw2wvTpubdliByMpYiv/+MGVJen1DQxj5eOmzx10qQxOdyrajWsN3
         4XGkZ6xkocDt+n43e1DCGFR7fzgHs7W++p3Oqv6houg1ROMBS6uiaYl/NtJWA0gAa2Qq
         O8OEry00k9LAK7GP37dkAs2DEGz0hxiISLz0lLCl+rOksIaca659MLTMUAJU3jziwW8R
         4aIqvbTarTSacKZaj08mknG0tcun9xbCpJiqKx5pWH0GSo0ZdLM/0hvX3Y4ezMLQ/UUv
         GHHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057906; x=1796662706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yT4tLJoT/XHQlb41LRY2G/PNNgAKTmXa7CWSXYDNAVU=;
        b=YQp9Nrqihz6RJKqJ3sJq5X1hqM2j2BziqIF71+HmjdFzRByIr04ekcZsktAGrkb04i
         NTBeS51AiXUiutsq39/Zt2PsLHpWHGiZBt3BSZ38sllgM88ZBzMLthE6NdcQABsBBaen
         39r5Bnokt+Tzlvho+J020h3bnkYpXnMqz/iLYQDlCFazpYGmKibF5JzQPrb24hXKfeiU
         T8IxzZAUyXUb9RfU3DFYKn9akyyiT8/DfcKiAlnxKMuMNm8dhqN1rrxzZIJJ2AYlI5o9
         M+l0wSOiFgnYUtSgckFUNaYcEKrjfKIwkciVp5iFxyYODe6IvIjgjY13aiBz1HZ6+SwY
         eW+A==
X-Forwarded-Encrypted: i=1; AL+hErFYehmemDWmXVZ5Y30eI+lztqNGHjMCMPSlo75dGlCOpI5WN0WSCcmjrz8Rr7/P8xFbcKkRts8ok2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y8fDBSLoawb9Vb9bR2rPjD2tWaYKPJhL5vchuCTuvLdUofv1X
	+WUi3Nz1oCL1E2aQ/UmeiLIVuaqRjnCpHa3NDDYohXFiQ+AifaOVmFETDeDX11MhSBU7EyfBbAi
	rE4IS6DHICMGT4z7oNcj5QzYQCwVjZ/Y=
X-Gm-Gg: AZFdTZfh4t/N+4ZPO7/jiKh9Fje4azU5MuME6MF/BsmL2DYSZneQ/uh0FR0HMjnSL3g
	SRJiSt3MQ9FWw+X5dC5cOKHKlWA5lHlXKM7aFLE9wGA0qS9Fj+Y0hAzOqjU/zUg7NlAJhUivr/b
	1XB+OBj6XpJU8yBaeHx0H0Nqa/VzTQQc0eNg6J5R0OEKpnRzxZDmg7xTeaLlogOZEZal92hPGdi
	JZMqlfFp/oXPQXDGM9TJHw63mAZ/q3Vhn9nqt/KWgS8XSNsCx4mJzX6Tfnhi5Boop+cfkIFVs3K
	tEjFIqn4yeD9LWCwB0DbhiJenyhnZ0GdD2cR+gmg+dyFjTzAihJHgHEvq69/9EG+4Bf7JyZdNe0
	PO6w3WfWifi2FXsce6arigGscB+ssmyMPlnYIuKno7uo9gxGZMI0moi+u9SjFFCnY/5OFDn7ank
	VWq31VX3wM4G3WC9x7kCb5EqA1DVIZ9kYZsTYpNCXov5hHsFm8diwdbQ==
X-Received: by 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id
 5614622812f47-57a0a404fcfmr34881332b6e.21.1796057906139; Mon, 30 Nov 2026
 08:58:26 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com> <20261109153832.7377-4-hjf3108@gmail.com>
 <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com>
In-Reply-To: <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 1 Dec 2026 00:57:50 +0800
X-Gm-Features: Aa3M54rt-EShIQwdeWcf8oG2JdZ7axV-_XEVu3XR2Go4DNw1_1Mx-oXmzh-R19Y
Message-ID: <CABOQOSWk=zN=s7XbocKCV7=_Am=Qbh3Mh5OSKeC025ZRZ6M-=A@mail.gmail.com>
Subject: Re: [PATCH 4/5] memstick: ms_block: keep the power off during a full msb_reset()
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>, 
	Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Hemanth Selam <hemanth.selam@gmail.com>, Yifei Gao <gyf161023@gmail.com>, 
	Maoyi Xie <maoyixie.tju@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 30 Nov 2026 at 18:49, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wr=
ote:
>
> On Mon, Nov 9, 2026 at 4:39=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wr=
ote:
> >
> > Keep the power off for long enough so that the card properly
> > power cycles.
> >
> > Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
> >  drivers/memstick/core/ms_block.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/m=
s_block.c
> > index e373eaf92530f..66672235a4584 100644
> > --- a/drivers/memstick/core/ms_block.c
> > +++ b/drivers/memstick/core/ms_block.c
> > @@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool ful=
l)
> >
> >                 msb_invalidate_reg_window(msb);
> >
> > +               /* Allow enough time for the card to fully power off */
> > +               msleep(20);
> > +
>
> Why 20ms?
It is just a random number I picked. I can change it to mspro_block.c 10ms:
https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/memstick/core/mspr=
o_block.c#L867

> >                 error =3D host->set_param(host,
> >                                         MEMSTICK_POWER, MEMSTICK_POWER_=
ON);
> >                 if (error)
> > --
> > 2.56.0
> >
>
> Kind regards
> Uffe

Best Regards,
Jie Feng
