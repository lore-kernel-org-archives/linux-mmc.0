Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414562;
	b=gVeO0PZykUsVJ6tnIUtWOFLhmMrZIp8/AbrI+uNKeC+o+S5clPbAimHLq4vZAOfKCMDz
	 POPVY9liqRi9W4EGAoj7aH67WfzCD5rdwazH+g+5g1fl0D7Ovrk6rXvcOh2+sXkLvOBAz
	 5dBYkbEFQGu/EQYg+KLcbjHpvW12d5qLweh+44N1EHU0b4ivscTBkbaBbtsi8nKQx0vL8
	 pqlOz0ubW7C4t67529RTfNmVGBneWLnIYW76k3F2JirKD6snLUfT54FL4jP2XwGyj1dFA
	 PQw7WeyhzUwqeC/kXCFgt4ylpW62RrKvERLFyBsPscNu160Ln67swVi8yERfoN5THlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
	b=XQ2z9hQtRUrzF5q+FhB8uJ4PizNfqxEfUp3KpSei7oIFUlP5TWwy7euv6X8pDfWYd349
	 acbu2Hiphc3YPISSAI320EUeNCpvzDjsZrBvLiS5ppRWv/9CCTST/N7ni2dkSA2u2P1TT
	 Ga3HAS8/RKcmoTgzW9WLGS/WV9fgP2A8qmZHSh/K3aczJDIOxbgZ3krpn5l2o/PL13EnW
	 w6Col+FDE4psnSFDrS4SLZlV3JVsS+9hlopTY347ZkNrv/8ZVdJmU83yFNuB4KdadqKgJ
	 E0Fj5EBTowhxuLKzuspyLdOhwhutrbZriveJsCGE1dqtiSWIdlODtdEAAtAYVr9ABHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogxm2bkM;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93946606A321
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93946606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogxm2bkM
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b271e573adso958174b3a.2
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414562; x=1798019362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=ogxm2bkMvC6Kf0lN6b3f0L9r+yPC4D7OblaT5ViGRLwLhu6GbQbgJco04AGWzEpO4i
         cPuQlpj7LCFw/SFmIG8Dj+66N6xxh55i4JTQvOnS/YkvguuWZCYlpy4Sp0ZRsL6pad4U
         QFRHjFJsXjpJG02X044+g/lpmzhIWbxVZf12D74sHxhlxrlCtZqdMSVTt4Q0VZapz5JJ
         FJe5lXCGcHrEHTFV7xBKyaJFvKLWBp/csKS/deAC1z8kNYxc3nv4PZyqxBAlOGnXiO1g
         /8Om6ppsd+32+9IbCis7QajAof74vQzaBdOSTJhv2YzdCopKlgQYvAdmGa4kJZ36rbQO
         YPkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414562; x=1798019362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=mcWUnE4CI4qg5GU3Vn+CiVEhOYCR56tNDOGZfqaH51Sx/Snox2k9oNlyGE5dC1RTTw
         h6Fq1THRhkQ4K0t1mA6lrkhR/3tWj5nIEkPmAEuSN07yrMcvSpBtfqSculfzLSPUJ8e9
         bBKjlhmtIG5UXTzm0q53NbQcjerrjZryyBGpK1v52vkm38qE4xvYfrCvo4Hhhf5qOWvt
         jFa/DVOnunpkLMibAlB1+3yOD2b2WtIU999KoJAVePT2tzhb4tG6NyA+gs/q7/Ly8tSm
         QKFdxYN8MPWA+e+S1rne6NctGAVtrrU1hq3Z5Knhen/LmECfX8xAtWt4sNDetHks+u2A
         qqww==
X-Forwarded-Encrypted: i=1; AL+hErHgJmnj+IDPKdC+TKAiEk82MPB9TIrfCz4rbFAaF4qy8Y9LTDfmbeKGFgE8emuPucuYT77BDr6sWS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVVYKXfuGm56QaD0I965NJ92dMXAQoEYL2DYuNEnR719tErvVc
	+t9Fbnd4CP59pZj57F5R/Kgsi2wNYukx00wBeN+nbNradIP3lZ+W81T0
X-Gm-Gg: AZFdTZeAQy1SpSuNlg5G8xSgb3ZVmYF+dmX/C4Y3Pmcb1p+I0uVyDHGXIvNnDfp6BaF
	WdMjJa16IpxUhXT+apsLjGn1ord7dbd+93k59SbMfWkKwCmHd5k2aGcZGI36WY5MrKqoYmnC1jx
	OFvPq3V0OkA/aLUAXVfBs2YEhhfsStGrYM576mtxioUnFdfkVlvdDZs+/agANPECl/VI5KTY2v7
	mSZtemCHkzu2SCSi+4HVJdcHo+0oW+GzHxuiscEHqYRD7wGIiqK1rPQGEjSiYy/B3EW8ubAkEUf
	aZhn1v3C1uCNgwPOC6SmWwGT44Jyi+zTHJmUubdpM/CrBapFkFS86d4/6k1LYAz276tWilYubxs
	qqjGGDgcJ6TMrw+RVJ4tzk0QjFHllJ9xszZ5uLKzybzElT+b1WMTvr8XODw0EOqV7sc0Zy41el6
	YV8AIPa6HQnlAUkEJwOWgnzfSQ7dkV3nHeUqyrcQL38rCfIZ9vAd2N38A/ZVNppTVOczW87aIur
	1bNLPn1HXMpm1m6A6B0nDomWfHa1P42Q4LyGxpOJFx8QGSXqerY8f7oHv487dNse20dlnSFnu9b
	vHgopMnryY0cp7JL5s9ZqUKeNed8++ZQfe+RRQxD08QfvNbPWHWvtX7yUW4mauHTF8P1M6yjiAb
	NaoYNDw4=
X-Received: by 2002:a05:6a00:4289:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f0a20af255mr1557770b3a.14.1797414561952;
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm4525768b3a.12.2026.12.16.01.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:49:07 +0800
Message-ID: <20261216094907.149179-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de> <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com> <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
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

Hi Martin,

As promised, v3 drops .use_raw_spinlock: with the NULL primary handler
all regmap accesses run in the threaded handler, so the generic
sleeping regmap lock is safe.

  https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

Thanks for catching the wording.

Best regards,
ShanShanZhang
