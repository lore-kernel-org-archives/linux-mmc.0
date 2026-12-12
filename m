Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797116956;
	b=FGD9Xm90r2WCzfJB8odB5rAFTlwSADfWpovT+8MBVeL4xWB6TbbwMABvYhj4ZQZp9EJt
	 Mr85X4Y53Xg/05MhQk3ICr9h94DaEWEyzlNm9nujFwQx0uPAFDen/+hE+Vj3Kc9Gr/0u8
	 /WRCljE+h4U6lEj3ICrPqE7AK4K1C80RofD4RzzV2wv5VOU7tdL0DW4dQCWknoaWEFmpK
	 bVNtQrDRNvG6tDGK5gQ6wH4pmM9YJHYYDFlpjsoDEtSUC5RsmFfAT+BRNnw6majG3+w31
	 0hdxDLvTdjtITkure2yDJ6yURR0t965HbBhOFl2Azy+WD3QnZh2DUnhrZAGeyMFOI8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
	b=ivf2EDOFfSH0BBWkFIarVyZ+hulXwR7ZlPAJdkG2tyaOb8Wq+zVkVtxvfvwVuGBsRJuO
	 IoYFMgbnaNLolJ+wRdVBkjt6T/ee8LotZQTJ6wPV+RyUiV4A7n4QHmr79sjGzB92J7wnk
	 VglcGyN/Ayp0YyoLo97xMZiDAqqDKQtFy8ZsA994KB+x1RbJK0g9KlWAergiebDi6rG/H
	 FXRRqWyZXdYaXo/Op48L1hrnayiZ4eldaa93v1EsgjJWdAI0Y3NGSQg+Xkg5FJFwQK8Lz
	 mIvMy7IFxrjDzcxKhVjICjnQ0YTpVxjTaFhu0TP+IAiqq4js9dRct1AFEXdhPPdF20g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=JY9QqgXC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B05606A31D
	for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 23:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=JY9QqgXC
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db1f6f50eso2013395d50.0
        for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 15:09:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797116955; cv=none;
        d=google.com; s=arc-20260327;
        b=RZTxm1fb8nR0zIhuZUIPXWM/cV+33aKppmaq/LolUCAOTxm+u0h5zDIZTxrbCmGJqr
         VLJg+MqEz3RbMRGBPuBOhuEtfqAt8ryYiyNUFQx6f7UjfwVYZJXg6N6HlIPmGvkQ6mXI
         ueie8nUKpuqGJYzGhXUxqkb7IrShcKRCAEg0Y8maCblQDxR6LbtCf6YJWFyuZ27Bp3NN
         /ljC+XfCPDxmv9H8aZO1HmOc/PrHhEc9vqms5EekYeSq8Rr5nG7sMZdT/nDjgvGwBnHc
         XqDVVy44OlEVAup6euFG7Z+QElNZdSwZ+2+RvH5pgBTch0WlZMILEFPOU1kqGQ7Iz2f5
         ZVZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        fh=FOG/9MXjGdhcwDnRGWBwkT8NYx5iQP7E5u1T94Szotw=;
        b=XcDacBxa0HMy04sbOtt2+G2vGPK1nJKxpeLbFEXGeHwH6rcXLDKl119pVm21FDUxZq
         JNKUnEpM8pcyAN0WdQoVwuPFJD6hC0hMGuzzecK9smXt5PP1kJJwukqAMNIelChuTMl4
         PY6p8rh7dW276qAW05W/pSSU3Vb8MaEJYP5rk59/I20jvDGMSirM4cR8vUoeHf5MH1vL
         Zy3X25zYBdLkAGuCYQOMWe+Nx0DQscsTeOthZFLs2dWhdvdNobGomqWgUFwmm+rGuOmb
         GLkG35FP1Jfl5qO63vw8MS6XQPW4J3TY0d2x/drpPat+Bnq2W+/EDHWYUn2eLs19FbJL
         TEbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797116955; x=1797721755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=JY9QqgXCcpyHXvzhBrZClUBFou+Fut/xdZwSnmepgZlGKH/CMxTaLZqye+JiV6Awwo
         1Vfdds0t4I/OXzuyqaK7EX+vAYQZO0I0MpdNggOZMEWcL6jL2F5HhkIkKKuhOYLPptzV
         2j1eP7NGWudvj/og5fTLaB9+PHEDBdFYrE4V+ym8JL019pLb4BjSL/BHdu+goHjeMDKS
         kD2ue/nZRJAtyeDDlwXWc0TzE0YEm2FKjQhV5goURiuFiECp1SirpQp9jtaCwtxCu8lp
         oBqIftOxaAVx3KhzBb56xkREybhi8qB1uVc/3KYs6smxh1K9DddtwBCCB6T29gnMQMhe
         RlBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116955; x=1797721755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=GXmiY/oU7xQcexEVo1WDJ98dh9gIL3qdC3FDEy3Ifu2Qu65BZlZq9VtZcdn8GCkr3V
         DzpA/QSuvauTAfwmkbDw6wE8NlEoVPSCoEiqjgXwJQXUSHQZEGlZrlOha9AKJHP2KXd8
         ++ub7GftCmkqTKBlatGlTPrK2l8hzvNtb9C6l9JayAWk1YjxCMhbAcaA8TSNPqoiM2kG
         ES4/7z4464P8pQGYN4WCA9EhflihUeI6hemlQeMtAcZhUHJvfZHqPyC6DxeZpXqk0WCN
         lnEdC0tCMXfFx+x4mvB1iUd/tY8BuYq57U58YdoRhw23LpeBE+51bHsxZrLH6NQWZdvC
         0f9Q==
X-Forwarded-Encrypted: i=1; AL+hErEt8peiFUzqBcXKpf8NnS5ZGO8JT5g+A5zF7d50QQ9eLk09/+7VjQD4NFMsevA/fCpBiiCri8cIQ6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyulugStES6Mi0vScLqs+3l3kxdXZ/gMMooPqZKvbYlJN2FUaz
	hMTCWIduKpL1A8PqjONjVS9bxdlFvHSfg5EXs3kikqF9DhrqOg+yrF2Oeq7he5HH9/MO6E9q4yZ
	Fwe7eflHkqk6Z/rbOEUrgZJm9vUrRxu0=
X-Gm-Gg: AZFdTZe8nn7bNPRtotFycYUxYdM7c9yhQ3XKG6TS+5+2c6YMK5QOc4Ee+jeWu93WtM8
	BQesnRG+NLHIwOehC5TlR4FLJSIZ3IFm0MY7O5yNyXwmzT5qsDPZweQHG7IxT1vXF7ZvTPdklbu
	nbV6kP9CHAD5KGYs/Ru9G/YddXCq3gLRn5r17AEYugb41x9FyQRCoZDp0bjFYk/g06BVPeE6xnW
	3E/xGaM+xnUBrCSUYL/OmS3DVh7YXutwQxNWnG9RFc9vpVrmulH367v8CoLAFiWLW6Ia8bJe9R1
	IarO7DNT453xBUYgQMzwQae/RRPC509od6IAHcfqLhaITEVzbtBzfwsi3iqJ5bcetwXz+JVjaVn
	+eEZlK6BFdeLj52KUpZXox5UlFFpXVDkYkva3Du8QAGsS7bvr+6SsK9aH8cWWggMJGownuA==
X-Received: by 2002:a05:690e:4799:20b0:680:4421:864a with SMTP id
 956f58d0204a3-68067e3df73mr391635d50.70.1797116955105; Sat, 12 Dec 2026
 15:09:15 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261210070207.367475-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:09:04 +0100
X-Gm-Features: Aa3M54ojGu8Ax0SRqZLqJ7RsqylMOSZVjjJIFTFt6C2f_xTEzI0GGAtoOZ1E23M
Message-ID: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Xin Yin <yinxin_1989@aliyun.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:02=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> The IRQ is requested with a primary handler and a threaded handler.
> The primary handler reads the ICTL and ISTA registers through regmap
> from hardirq context. The regmap uses spinlock_t by default, which
> sleeps under PREEMPT_RT.
>
> The IRQ is not shared, and IRQF_ONESHOT masks the interrupt while the
> threaded handler runs, so a separate primary handler has no advantage.
> Move the status decoding into the threaded handler and request only
> the threaded handler. This avoids regmap access from hardirq context.
>
> Keep use_raw_spinlock for the regmap; it is not harmful and keeps the
> MMIO accesses atomic-safe.
Before this patch .use_raw_spinlock was false.
What the patch is doing: setting it to true - it's definitely not keeping i=
t.
Please come up with a better explanation or drop the .use_raw_spinlock chan=
ge.
