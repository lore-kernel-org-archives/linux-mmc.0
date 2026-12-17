Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498177;
	b=1XzHCEiMdLzv+B9YfDqsoCU8GSur4XneoHUzSPP/2LatgFqOLj2DNxQjb1pMkr8dyMFW
	 wqteLoKRbUOOl0SU5zgJLTygucED+ZF0qpR5LdqZxMYC+nOuIvnJGrfzVoR5JTHyal+S0
	 ihZUuyW8kt57MleqzfPZLdmklgwTRsHV7ibJwYBlk6yLwwRGRbJi5EWOdaZTZ2Zq4ORzj
	 9FpDL3IRMpCG80O0yq7c3OO6k2f930sjERrEBsjyBgxpLZgYVeZGNzltXMuLCB2LN3od4
	 GkUDEddbKS7SIDvsfKgLr4tvPVRZcmY3pqTuqyuu8CzwmW50mClTVrWouB5I9zi5vzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
	b=Oig6SrBqEESMdEnkvV2qVnhXPyxZsraFmwZWQSPhVOAV+V8DD5kLoJWiltf6imsEY4So
	 WgbMmD0oWFF1O2LV5+7bnd+m5quLB3v4Zff2YAgQ1j9Oi1EMyIU7fASHICcyPYsUFSRx2
	 slTTEqzRNQ4e2bWfmz1/7iesRKZWjLXyrQdyuphnUj/qiUGbVAc50obFZnlDz1fe1HkmF
	 5D1fRosWfxNBwb6LelSBpEuyfUiT4sejJa6Mzz4Pxerra1EhZmAwAyE3T3bIpDKL6Ps3p
	 oUQyJrbVwwaz8r9FdeozQ6nVTlunlWbm+5TMEg99GHHZb/cj8L1CqSO7RIJTE0DbWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftxy+Unu;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1EA606A31D
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 09:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftxy+Unu
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so161202f8f.2
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 01:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498176; x=1798102976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=ftxy+UnuSIRWWH4QPd9jS8diGqNdJ08bUbN/FxzN8rtqvGeg416MTOUjL3sIpLxqok
         DBFlgoU8w2XeICd25GS8Acy7MtIm3Col4Wkz93Pu0k3BBNCqRvLMGSSRgODn5zF3sbmk
         OPlqAsv/XPGttXSNZSO+SqRr0UR/+Gz34lRJbmvrdtnusbuKSjZbg98vtucA8Z0Ib4Uu
         OwVxneTgoFVISoNYrmWbJ9B/FzWgY1PYwmYaeMp+1bETUzgwuHpVbepDfRN1ZK9qNeAt
         17091oWpVH2ySR+QYFpZaIu4DhroWhw5rtNSOwHi0oHUXTMUy4nMSeXAA3+dn7kpDDbh
         mQGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498176; x=1798102976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=rG7EE+sB1sHTC+H0j6vEfPM5qifqcTin5O1C1XyHvnsw9cs1mrcbUR5FstW0Kvlavu
         9g3fLFjTAQww/E72ZrwDcGfWr5rjhfO8aD0moo5YHDYBSQQhgek3s+l0XpqhaDK4TExr
         WadA3uXnePiWtRKlzTWeHxhofpbSp7uaQh0xR+O9KgUyWaFUQHDH+un8/ZhN22CLGqCc
         yQ6kYkdwzf3LKpZ5R9SOGgyAcmt4jFW0xvkcS7GX8i6cizVKbXoYYBJBxEiUY1xnva3A
         5l2jdXTschUV0Od3NsNkv/fANYhwESdGE2A8unnhudJCRUKvin2Hg27D29nmthpW30nN
         KiMg==
X-Forwarded-Encrypted: i=1; AL+hErGyNLSx3Vxhyqsxl6v3JWomZdhM8mXT0/c7duHSR3sOkp8dOWLHcdrndY8k/e8wfp2bbJCf4awNWl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiGgPVBqwIAeJl4YuKZvXHMF/UiMsdosD8S/C4XOvUEyoAwp0I
	ApBkWrIizdlh3YfuIZZUTxVFnkfU/Hy1k7ZcXwsh5LmIuZ8CGMDkCJdJ
X-Gm-Gg: AZFdTZe0PVoSDZ9dT8upAZa1XsCMqEYYdg/yh9Fz95IrOkYQWwNGHYDVAdFpWxe8HoM
	IRXChnBkJARRkAcN/D9IxEH04mFvf4RTexcsQLwI1SnZ8tCs44pGqd42yIoX549TYNDwiZM3fOB
	vlmfaoW6ZYvl1hwjPW5FgnelDqFK3s/jRvMj/u6dvxQpCXiawx3IaeEH1I1DBGXxPmqXH9g0eVP
	018FToYz7tl8Jq9A40XzQsISc0ZanxKsinFwRxwsq9n3AG8LncSepxagHa84JDX5+bCzw1TkEGK
	rlO/en+1ppMuz+BFcVmIlRMORiLHGhJNGcJcUgWUPdlW8cgJ7RoUFlziuc7Qu7P1BcOBvnvYtuj
	jN12RupN53QrZlmUnYwAJX4l75JpXo5CYqzfAbo+Qovno7jwxBxpoeWVhA85p13RlpoOtsBGMy8
	wsNy217o0SBYG8WmUks7ZbWXVV0/7Utm8GqtjP4XIh99NSTfWkQei52DjHJAl1+yu2nZMjAhJrm
	Oo1b78zAzoTGlTpUmbWG8Cmt7VCIUpioh8hjXX0Ox98rLTUhNbH9krzi2ydE6BGafAVDdSVZ5e1
	uHGLwlqQIjtDgk56ISw2Nvgvjq9ppC8q6buTXAzxfm1UluW0nrYwEnhPEYa3fHE=
X-Received: by 2002:a05:6000:1a8c:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ec1af37f29mr1875198f8f.1.1797498175251;
        Thu, 17 Dec 2026 01:02:55 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11167958f8f.58.2026.12.17.01.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:02:54 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:02:45 +0800
Message-ID: <20261217090245.408911-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216140334.5Buc99Uy@linutronix.de>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com> <20261216140334.5Buc99Uy@linutronix.de>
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

Hi Sebastian,

On Wed, Dec 16, 2026 at 03:03:34PM +0100, Sebastian Andrzej Siewior wrote:
> Where on earth is this coming from?

Sorry, I got this wrong in v3. I checked setup_irq_thread() again.
It uses kthread_create() to create a dedicated IRQ thread. I was
wrong to call it a kworker.

> No. Provide only a threaded handler.

Yes. In v4 the driver only provides a threaded handler and passes
NULL as the primary handler.

> This makes me wonder if you wrote the commit description or your static
> analyser. Because I would have put this part a little shorter into the
> changelog.

Sorry for the confusion. The static checker found the regmap access.
I mixed up the changes from v2 with the changes against the upstream
driver. I moved the note about use_raw_spinlock to the changelog.

> why not keep the cmd init?

There was no need to move it. I kept the original initialization
and left the NULL check after the interrupt status check.

> could the handler be moved one line up? From here it does not look like
> you would a 80char barrier

Yes. I kept the original name meson_mx_sdhc_irq(), so it fits on
the first line.

Thanks for the review. I will send v4 shortly.

Best regards,
ShanShanZhang
