Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235524;
	b=INgPymAfp+GVJLNnq7xpSfw87GeAy9nFRycUCoNAc/JdWHHsM627WYvfpyJDHdu5dLfn
	 ijMhzeN7NEn0eKb1nNcog+zq67P1PucxaS3TzAYM4+gV71ZxmdeFF0Pr0gMRQ60RytB0i
	 1a3MdtKDdWLq+LJ4dc++QsxgV57/+yfelY8JYtLK82bmxqlZIMIjm9j3uje4jAj5vtwk+
	 HiTR2vvUqE9FLenwYGXUWg8lESFW35abHj0lj6GMKdSL0Y91t2D0lHaeAZryvzRNulkxt
	 qYZ6zVSsKIFS6LGKIqU/H7YiKfeGzT4U16qV6PXIFqCKpNtd+dNsIjuirOmxtUodxzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
	b=Z3Ope9p5DJ0NnHoQhBS8tKjV9nu2IoZAoTWDIIEx24b3OTlOuT6gxkxU8lCoIROTXQOY
	 ZBHfb5MXdK7ypkhfrm8TCnTqOd4a1sVM5Wy5K60ez5u6HbM8CK9I5AWiz6guV9pE00cqI
	 Db+HgPtJGjHzbYEtgHXFHKE1DY80Q+mXI6x2HkbTREhIbkAqQFOUMog4gi/Y/Pp1vyciu
	 UNBI4FE43YqqdJwINqlk3/AfN+W74R2/sBamQeiNJSVGcpJbMEQjy7P8oz4BOC1AlF2TL
	 zRnUOaobvaDTFbEp0DB3sHxqHjONDh5JIbG5fyKCLqYGIJ0kZ5wryB7Ibmg+dSSGGJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZomvRtwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFEF606A32D
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 18:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZomvRtwx
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04bea9a93so117512085ad.3
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 10:18:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235523; cv=none;
        d=google.com; s=arc-20260327;
        b=C9imUGEcY4IT+q4OQYrGUPoxt/XnsPjcuP6O2Td1cpXYY9H7OARwdARVKLom54aEaU
         L6DkjfCfPGo1Xomr2XPovY15SxAszuhgQcgDkuHlvh/ijSwXTZ1gqOjc39794FWtjFV/
         gd8yjSLjoZZCpd9n52PJij3pJquTMi+axuf3DWFm2+VoweSjcLvpJd1m0EAvO1PQK8D2
         8kUGlWgwMavAJmNJ/J6PKFiTX2JvsUPSVB29JDs2hAXAINv8YQQ5C40DDw337SAxeD0N
         3eJ6rt9vDyIxZDT7lnrGh2LxR7Qk+mGTTrakTEykmE2aMKCsTfjlqNIKDS7zfYKaUbLd
         7zzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        fh=4JoN6qocZby5Byuwda982iZIwd4uhzMOTaCfa4yVUxQ=;
        b=n44ndJvxELfVgRW9B8kK6H7HcNR6tdqGzgecWeVyfYTVNvEdQESnpZdGHwGDjtP+qd
         neC7oI2aCC9KR1TT4PYG+HSBgtutJGI3j9mDbJdrD0oogO1pecuKiheH5D4qsm7PYklO
         oqcvLO9/R9QNSt/TrVfo6XiInQfgzfZSSsMpTi4dMgUZnbg+idCQREZAyroJQqn8nbMX
         VoEjjRBT+cfdMkQ0bIroPu8vytuXG6fwK1meHmjyN2lIgIn1m6OgyGaDfVPhSEVUOwWB
         r6IhkXKFSQSWsxUnX0oPu6DIR+J11qw6/jXmQuikpej6i4YyC+uQd+slLdADzHZlJgwi
         5/mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235523; x=1796840323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=ZomvRtwx9PIjXjMVgP5Pm3ythXqto64XH/H9271CVH0t5O32BuQqLIXIIxhpmzlTF/
         1Aq17GNvFoXk2Ny4Q0j1qXHLHhKwxlpwLV/0yz8dKrD0mxSHMFIkehCI/VOG1rACli4D
         IiDUShFqNL2TJHRsx6/+Qm5WW4B02k3vaapjpuPULfyKghPA4mBlGDE3Yp+AHBSILoNR
         r1SOrfaxjMfdc/eag1QQbtp5CJzkR7GvS4rNxkk1SE36Wsx6+knd6RVMRlkIJUYv+PQC
         LKIz8uTUfCnYuseXeoqacTig4UeRSC4XiuEkBOs2ua7vX3flJFGKdUUeHUrBfswBFmQC
         ezIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235523; x=1796840323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I80boK6LcCbCI2TG5w+UbqGaQ6K3TeM891mlNjjwWuQ=;
        b=zuacBN58mA6WpN+EmN5IZvuSG8YDhKd/tTmCoJIi7xnPGrXIPw2c4IjNls/4iMlfbQ
         iDvnVrRkWUkuFBiJrQc7wrs2w7NVBCdrEofDQdpWfHbEBiiJRL7RqotAXwHhrthpqi4k
         HCCdFcS1HZEhlUpKG7BCTZxTS1ek+4KylpqhKEeQq1wZaIeK2OUCmhXX8CbSe+Y5awgq
         ER3tN53tAsRpgNNZZmnNznAPqTTAt40pObGu83C8VslpXW/2modNAAmbyUrhBGlSpoiT
         ERU9YGVCe96jdbPzxF1TFcoGwKbGuManyaVtCEt8hu6IlCPZfl//nXWD3vUJIdnkLA3V
         3fzA==
X-Forwarded-Encrypted: i=1; AL+hErHPrebAb8p7liLmgWmRvInxdJPSsQIaoAbglhzl+cfKzK6praj44V6TydBv/6G56EkU2rxvEG/BYas=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xlizOEo4LqjxqeElb/6GqKTETPFVFiOhxWBQS0/AXnttO9wi2
	ucuoZhPvU3A2iKJXecr/2ssV+rHL/B+4LvlbCTaetP11O5BtdjdKPrkmIOwF1gCtcWSDrzOYE5B
	Dw90YuJbYh5K0BFglnsAe4AadXFc10KM=
X-Gm-Gg: AZFdTZdywlxgiEelINDySkEroK+N5gq29KuYHTZAjddt6e6tHfkQ4G9W47FWK17djDI
	OeIgw1NSZ5wSYPkflJccIO0GSQ99u6P8HSSvnV4+uiP95hSD34i4lkubXkpTkX3xUjmsLQ8fxgm
	ZYC81+FxpDMm7NrDua+6GZJqwUYny3ZY+fDcNNCbwVr8XEocRQSTFnKxeWz4tvCavoq8unVn0dZ
	7UGNn2OAo5QB8ETzgC+FF3/UK6D1tJhbBFpoKokmAsoWt/o+p3bS0Wg46TDOBS9P4gk9u8fR8kz
	Wuouf+WyiuOj28UtHzX3FuMCSBlsF1XtxKb0t/Gs+gkNJW9im8KLtegil0qkZJL3y2oFFe6jPKd
	tOujJzmYw6czDt1ow7ugXercL+Q9Rv6Mf+XOQ
X-Received: by 2002:a17:902:ec8a:b0:2f0:446d:30cb with SMTP id
 d9443c01a7336-2f0446d312emr467209525ad.15.1796235522902; Wed, 02 Dec 2026
 10:18:42 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260902-07-k3-sdhci-fix-v1-6-b15c5d0f64fd@kernel.org>
 <20260907155300.1411173-1-alan.tseng.cs@gmail.com> <CABdCQ=Mi3M8vGCYjURicNWy-Bh22qN199jOdHA5rEfTzui2b_A@mail.gmail.com>
 <CACwt7EYh9+MZHC7Qn910iOxvnjd42u_NoSX3+YpjQCxCxtY=6Q@mail.gmail.com> <20261201063004-GKE27669@kernel.org>
In-Reply-To: <20261201063004-GKE27669@kernel.org>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 19:18:00 +0100
X-Gm-Features: Aa3M54r4yLPLy-QIEHzBUGv5ej7KEmocitB8oHaHM9aXm5MMBZp26dziP8WqDtY
Message-ID: <CABdCQ=P6ZxREgBDfdFyuW7TMuuXJLB-PJ9Ry7z0J=7Rv+Vo2Kg@mail.gmail.com>
Subject: Re: [PATCH 6/7] mmc: sdhci-of-k1: Improve RX tuning window
To: Yixun Lan <dlan@kernel.org>
Cc: alan <alan.tseng.cs@gmail.com>, adrian.hunter@intel.com, ulfh@kernel.org, 
	long.wan@linux.spacemit.com, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El mar, 1 dic 2026 a las 7:30, Yixun Lan (<dlan@kernel.org>) escribi=C3=B3:
>
> Hi
>
> On 19:58 Sat 19 Sep     , alan wrote:
> > On Tue, Sep 15, 2026, Iker Pedrosa wrote:
> > > A jump from a minimum window size of 3 to 50 delay codes is quite dra=
matic.
> > > Could you clarify how 50 was chosen? Is there a specific hardware spe=
cification,
> > > phy datasheet recommendation, or test dataset across multiple boards =
that
> > > justifies this exact number?
> >
> > 50 is not my number; Yixun would need to answer where it comes from. Wh=
at
> > I can add is what the vendor driver does. In SpacemiT's sdhci-of-k1x.c
> > (bianbu linux-6.6), the defaults when DT says nothing are:
> >
> The 50 number is a configuration suggested from vendor, which should work
> for all boards, it's still an value derived from statistics, not caclulat=
ed
> precisely..

Thanks for the clarification. The vendor's explanation of how 50 was
chosen addresses my concern.
