Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813523;
	b=4ihYYUz6/m0RVByMv5YM0x4dJ5CibEioqebfjuDXxMEnEMC3C2wu/PTK1TsfxVEybMzl
	 cCOmzA6kM9hMZ7KWVQjfIakbkqXCJDb4w+4Tj7gTgU22QQpmpelF+O87qm/vYUXo10QXT
	 Zgl0eNIasReqiJ3J/Rza//i2lGE7//0jFW0hcvBbFMqPGo+/Pw6/cDkRoaADNrzq5Sia8
	 i3E3asEi28kbu03YTl5xuLu/5u5bzrEwFDxbO2ZkMT7YPjp8douVe4TWa+RjjTwllAEfM
	 WBMddNPsv9hVdBKbVVEfYN/Ltgm9YskpTuQqfib/W+AmtiM9EXObG7cqI/8VcBZoLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
	b=fYX1qtx5OxO2Er2ULP5xg2Pw0yk3R8U4do97K2ENSBYpL56maa8EJjfgYJXjR82M9XYL
	 bmF/Q6iDkoCheWKZ2g6FvkvBVU/LXpwkhGBpQP6TlNfLxp9QsoFpo2rl3GkoPbgOigqDg
	 hAYHdfebtHYXv6CQXynDbQPlCAu/mKXt3BVoalPQwqtyLGkiXNz1mQnPMqMDiJ1BT3LHq
	 aGUV1G6UVPCVAHPeRaCLa+UCH7OUziuWpwEfiWFqfxYfcV2NCJzcCeHyL/quwxK1ryBdO
	 dDfFBHw5E93hFG1D2K0VQYADyHrEvnEyKyPgrnAidgAftDMJb8S27MqKLGep5QE55rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPGBJfYZ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EBA606A31D
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 10:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EBA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPGBJfYZ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso5937535ad.0
        for <linux-mmc@vger.kernel.org>; Wed, 09 Dec 2026 02:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813522; x=1797418322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
        b=BPGBJfYZpviZ1w5qzS0Wu9BHL2UvB/c6oDgOAJWsC72xqoPjYQQ9KZ4FiczKPc1jWf
         K9JdjyBUVtzmZ4AjwvFvH6wyIbFHpymnCaKDxQ72UQ+qHMJcgeCbbSeQ9/p535zzSnf7
         u4hXyrYbYuJBUgAJMArQvrsgEihhKyvFtS/p5tgcV/3HEiXwDzDPdpJrgWJVLls6lwz/
         JCItr/0qQ/P0ztWcElSsvQ+t2VosVA56lFa6DI2NSb1upZRhWTHyhbkF3bmyJPrZoRDm
         +6cyAmA39GmAyuddcbdSfIqTt23Vx6Lhkd+cgLzl+7Y99UwXMfn4AcOIaCGuKeQrnwA0
         8rYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813522; x=1797418322;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ8MlMMtFxsRURfGU4y6Qa9XG+6W9p6dDIKztrjyriU=;
        b=SPmRmz+G3YmVi8+4OKTMqFZcHIl7jOUjpNFBQ3C8q7V58nO9R7p/65q0AuNSYIHag6
         mkwVXDC7jNleFUnj0wPO9avQywQfHXUOPJizrs4Ai2W8A6L9qqLmBXdheUk9Zg+DU6FM
         MWEhRULymjVZz0wK/S+Zhx4wB385moUn4rdR7qVbNiETw2DHlqGys7Jq3hkjBkW2CAlP
         wlLGnRVYmnxYYYxn1rb8pXGU6yoU+LnXHA1uOZQJn1LAU4dASxi+TTsvK8HDTJBSOqUh
         q7HcWQJRt2oyKn5o6wCfSKVdt6lqYiYf6+XRDvofRTcroon4xAYzYxFqfgkLykaLEKDa
         bknw==
X-Forwarded-Encrypted: i=1; AL+hErHjYi8JBL2V/QAWpnL12CnmzErdQnfjT7V19mc0phAFvKiSMf9QHis0EYPfZQMECIaFtLSRQTnQEUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNjOZgphSIsCl6bftCg9XSXhGn/HMGx2kI6Q3SGdVTkmRKXwtN
	j8pJjO6WocrPATQPZ6aLXV1twzdmr3rclkg9ORqBs7Zs8XFSYDe1wJXi
X-Gm-Gg: AZFdTZdFoGJT+9pc4TEFFYjJ443xQhGI9hjAsa5NSWJ1wNa+XUkmNT2gXTGSWB+21fT
	tS18rwJ/OeOXOFX+uye/sP+jlQWoOQ9V+R4tscAFgpuNfOu1idVj6e4WK36jNd+bAga+Orm6KhV
	y3o7HGwkObPx1el6G3DHWn0KL0TaR+8c90ZyGN8dM+kI4u9laNes51UMg6KkZaIL44AWXq7WY7t
	a/1WleSw+CiKObeyb17qjDz1JhIZCNVR27b20sdVCNmMOMgRI/YJ6NCfd2RjY6JW4QXHn4QRdJg
	VRVm6i5Tpmtjyrk6WaY5Gjt1EgvZ4O66yXniuOXtrXDj6qziV87gjCQu7wcFf8AJOcjeXJaYsgS
	1jB9AvXp6xkUxj+HlBUyiyLQnvvofY0k/wUfpeE/gk+WxgeuV3yIGvo47yLwmwAcIBBcfW4XP7c
	7LdOmDxyMiFL8SfTdsyzRc9uXMhGGIkcW/ALwWFxfNWhrOgMpJj3WKkia1v2qfhfnJn+FuYDQ5N
	6Lw0Hcn4cIq5WdvNI3EXd/d4Vqujg+X2iOy9VxFrbDP6sSJxu599FiHiwgmFAGR04DLeJC2NeqA
	iiun/JCw4YgveD4pjJWAhShxx+FGv2DosQLDwQV6
X-Received: by 2002:a17:903:fae:b0:2f1:185d:b2b3 with SMTP id d9443c01a7336-2f3fe7d3456mr44559545ad.15.1796813522448;
        Wed, 09 Dec 2026 02:52:02 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de237sm13835435ad.50.2026.12.09.02.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:52:02 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 18:51:52 +0800
Message-ID: <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209081634.ZQ9pFasM@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sebastian,

Thanks for the review.

On Wed, Dec 09, 2026 at 09:16:34AM +0100, Sebastian Andrzej Siewior wrote:
> However, this has been like this since day 1. I don't understand why
> this is split into two handlers. Couldn't this be just one?

The primary handler only reads ICTL/ISTA to identify the interrupt and
wake the thread. The threaded handler then does the slow completion
work: meson_mx_sdhc_wait_cmd_ready() polls with a sleep interval,
meson_mx_sdhc_reset() uses usleep_range(), and the driver also unmaps
DMA before calling mmc_request_done().

The IRQ is not requested with IRQF_SHARED, so I agree that the
ICTL/ISTA decoding could move into the threaded handler and the primary
handler could be NULL. I kept this patch as the minimal PREEMPT_RT fix
to avoid changing the interrupt completion model. I can post a separate
followup for that if you prefer.

Best regards,
ShanShanZhang
