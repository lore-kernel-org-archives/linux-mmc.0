Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797160584;
	b=RcltvzBT7DvPER9+iTbYAELqza+FXLhpCoGhENuCHH7vlmFKJK4D8lTgZ4djMImd3m/j
	 Hneza6nSpSPsXCAIagTFt57ja//LXDU27qUqGwSQZzrk2k2a1qd6F+lrdjb37SBw/xKuo
	 7NBwtbT/UnRXUc9XLiOZVM1JKIGm5E3g3RlRy+SgVbnD4/a/UUfj0s/UEhAl7Qi6CrLJF
	 dWHBbSDWwCixLQxMI0UJbgathIwRpd97jvv3vw1B6lmBe/Zd6BCyjpVPL7gQzpCAVy2ss
	 S+IhSslKiZMlogF8xpqOCLDDF1OcuYxOVgkYx2gHhQorEQ71PzyrgB6odCtPQHjChgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797160584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
	b=ckQZwHE1Mhm98/4qaa+5MmZnwWX8Dtce72XByNGJQVNZFgocswXu/og7hT8jrTukJvxy
	 JJUZmjc4yWYliVVtocHUPHFaVlhrNZvmiabkq1Byh09DtNyyWH1r/AEzXiDXnEwv5rU+y
	 aaiOfz703mNe7qkFOzbqNttIuAuZFSYDxOwNrh7iLopI34+GC7hb5iKpGQZLbMyfx3vqI
	 II2HtO5o0FY2tMRzhLBfIBTM8awVqhN7cN8YS7k7ZrigZZxqKz4j2U/M9/D6ao0Z8k5ZF
	 0htUhbNZusADbJL+Zqkb2hibiMYDRk0tdpDh2Kr28TYGYeGVJOZKTzjOlF8tMp2yzog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h62JupCx;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9789F606A327
	for <linux-mmc@vger.kernel.org>; Sun, 13 Dec 2026 11:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9789F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h62JupCx
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1005044a91.3
        for <linux-mmc@vger.kernel.org>; Sun, 13 Dec 2026 03:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160583; x=1797765383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=h62JupCx5RrypJhjrHWAiN86uJbX+INvul/53GRxLA/m/sB/hHq8nnroR7j4kKCZf1
         uf2BuDltAbALLjIU+5K6Ilcms9Llk/RElieCPgn3dG7zEpWl6FCqTMVov7rW4igwHQIF
         zuWEZ/ePixX0Vn6u4a7B0lGieJGm9JxFdeC7fKwArPMq9gri29QId8PiDj4KQuSeW7Bx
         XWMdPf3rGbaHyRqcncvXa1xKQAMthrqW0FGLwLsZCadnGrnQN+UiUDujY5ULZf94pnBv
         SIBAAePimUX0UpCH/D9I8jHWTFijhXbT5Zg75S/Zos2VDe1iICuDn269EgcQpwGOsGP2
         VumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160583; x=1797765383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=05XX2Rf0+OzYb6VOLYcFhpcnkSHKcWz/HZ7GCW2xVdPr83vXIusNcfPxMnXrPC9skg
         s6ECniT4g5CXcY63f1h5BrIwgHP3uyEkDoV/speDKG+/EXraWWiS+aqwpX+IdACRQcux
         ru49IdfNQ/XvgYsOG4Oz3Oh2omcOrTkDJ6SGxW6YgsokpdL/T+z0JcCkYPYMORY8jf6L
         VvMY4/5VsVmnQuXClpcI2/hpbWTyIJfyZ5f8FH5fHlrRyFJBOav2FBgp3RjT2RGqytgh
         XvXZqiE4lR1T/iWAFUmvE+VTcNokMSX/Re8MsBr4NxSj96zKvmLwiQqxLtKgX0rDBi8X
         UI2w==
X-Forwarded-Encrypted: i=1; AL+hErEilyIePPxOQlYyJKZlGSn1iAm9BEdc+eGZxh/hTA+9nX9CK/S+dEgCrTIUwzv19dlFBrS1Q1ahTQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt9oYETTrxNRmtHEu4ON2/paM31Xxyv6rx16/V1bHAEGNAimpc
	nGqvnP72BI8ToOgoNq44JNoo2Rveo/TksACsm0r2rsrga7IraTsyV+NJ
X-Gm-Gg: AZFdTZcbewNH3SRpQ1YcK16Lyp5+RJcy5dUQnNArPnFb/1Xwtd7QIQL515M7SfAc4ZX
	VkXaOCeApqRp20j7n3TZ6jyuIZ99/+9gIr5ECX1tXEwwk6hcWUKDoM46qhRLtxP1TST98H2iQyx
	pE8FhwDSuzDcMGKp6BB+njlb6DzG3fNrNee6QiKGqOKJAluVmx8nP1T2RvnmM0GEidSmMrPYMBY
	lKlqr8CyQ3YgzzsT0WGzTy4i36055AZ/eFZuVC9mWgHpmVIukHLbKddJFtCnyVlzGpQzFB7lmiZ
	GZNa4zE52Fs0rdvpu9unkUhi2f5T4l7IQ3vuHUVRya+S1KGbzperuiw1uv3Vk3GJUfMBdW5dEoT
	saUaFyZ4IK6J/m3AoSrNJm0dG7URcrJun3PdNdcG6zIbzEfzvdktStNHZMFU9kGrOI8ABnvGPpC
	uC6ZMugM1u8sduFH2Prp2ZNj6zLbE3uj4XpkjiYlC9tkJmP3mE6PYFcSYtcXJu/yhtFhs16hORK
	ycsm/iJ3V7U3H4XNSCZJUoueedy78YNCz/Rf3Rs4iRDOUMOcElJzU5pRe5fLhNIe3RNydHK/duo
	QAi81BlXyVox8mbo/wiZGJPfEDPbRikKjgDZddGDkdej5fyc5SxjtWqnhIvJPxgnfQrIVHDR7fH
	V/6oLf/B7/cMf9JJRpxDWMgqHJhZgtw==
X-Received: by 2002:a17:90b:3911:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b8e05e0b4amr2824143a91.15.1797160582910;
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-52-220-120-208.ap-southeast-1.compute.amazonaws.com. [52.220.120.208])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm6276143a91.0.2026.12.13.03.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Sun, 13 Dec 2026 19:16:11 +0800
Message-ID: <20261213111611.209378-1-shanshanzhang711@gmail.com>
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

Sorry, you are right.  The wording was misleading: .use_raw_spinlock was
not present before this series, so v2 added it rather than kept it.

Sebastian had noted while reviewing the split-handler version that this
could be merged into the threaded handler and that "having the use_raw
thingy" was "not hurtful".  That is why v2 retained the raw regmap lock
while making the IRQ-model change.

With a NULL primary handler, however, all IRQ handling now runs in the
threaded handler and may sleep.  As you said, the raw regmap lock has no
remaining value here.  I will drop .use_raw_spinlock in v3 and update the
commit message and changelog accordingly.

Thanks for catching this.

Best regards,
ShanShanZhang
