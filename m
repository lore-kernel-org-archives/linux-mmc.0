Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832075;
	b=vfNsJ10R+1zcEjYuh5e58HsZtCBIe8CRcwiFNbMwwNhfT2QfTg7pgz+zmLtOC7TxVVkT
	 9I5mAwGfT27MVl4yzGLIdg3G7KcB0bb/OFOVxxi0PDrSglV6LX2w7QeLB6qs8oRK5CmaJ
	 jjqTws5w+F3R/w3hbszlr4oGI57Deajuoeco8PGLscPrgtUbtfnNUyNudCFwwCBZCmCTS
	 1cCfezXAUPOMERUBG08+LqL71nn2KTYB3EylPBcwZmCY+MnL7kj4m+KW9C1f/2nunbrvc
	 H1WcloT/AAY/2yMOVGzeA/5wYszUYTHVKvQ6WpJJCUVA9kpnxAGcAFxrTAge7G0EkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832075;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=suAslXYuoLGxb7f/tjB7NdbytwuNQQNAaDg5Ds/G9vnZ8HZS/Xt2E2/Bm5W4XNIU01ar
	 E21NanUpbhRz/B3LoZ0+Kn4vv3D8thonaYlzGCHDTOc5uf5nzbwsMWTpAaO408bhnIBc/
	 8clSE+MD2fulZIaTnxAMxb9AxZY+M2jtBewpAndibAb8d/Q7L+etDYrfxMDxnY/c+6zL/
	 Y3euWDN1TNKkRKpOI6WqX9989wQa/xDsvwiwDUwSwjSM7DSPnqUbBXpvQNzw1ROkIgr3h
	 mYIdkGo5/8vpmtLn1l8r3qt37rAVJYdBI0T+Kq77x8bEjt74nWrFR4dK9v6ouKcxwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zl1xpQCl;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QtGNImKz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00FC606A334
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 16:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00FC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zl1xpQCl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QtGNImKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796832073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=Zl1xpQCl7qeoUbVrvWK8KMAYm7JOTVcVLqLX5OewnIV9j8O5FjN1uYYSPICNs010DSTR2V
	DdsgtbWwjvjSXkcFpi0nQYI7uQgNBFMeL4JbJPrJHlHrWovOqrBNFFxANNbvpl2GIAUaNr
	h4ok08LtL8banQBCpE+TKducUjOonk0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-264-ZgEEpUDsPmCGsxiyqjWriQ-1; Wed, 9 Dec 2026 16:01:11 +0000
X-MC-Unique: ZgEEpUDsPmCGsxiyqjWriQ-1
X-Mimecast-MFC-AGG-ID: ZgEEpUDsPmCGsxiyqjWriQ_1796832070
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a799d93bc3so538403f8f.1
        for <linux-mmc@vger.kernel.org>; Wed, 09 Dec 2026 08:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796832070; x=1797436870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
        b=QtGNImKzuweVv3aXFl8Vxq8vye4gJJ5iYC+YdHYzG8wG0/n2BCB7rPBJhuw6/LPcjD
         OYWrTe4+/VmTiJCK7Lo3CKl8yjn2qV26wzxkoPAPAYa05oHtR9zNtYLie7w+6+FIP+IN
         Uap2NOJa4AZRDy2UaoYpDqz5D3DoDsPaeTgcgN7K75x/9Y4DZjJhF9sZ6PotRAZM9g7j
         Ev9e6FXBkPD60CjjWEIW6P1EuDAiEuCJAee5bn6bxZr9oOx+ApEpmBJzHVKGJm0l+ncA
         wQArxyoHgLlcGCG/aWuVLjHgX5xXQhtTA7pIRWci47y8g7lpU366wW2i2Rov10p4ArjO
         GWOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832070; x=1797436870;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
        b=KdC2tNIQZIW9sYErE8dauWajNqu2gYPFKoVBBHDIJ5E4yKINrVLfP5ydV3bmYo8etR
         EDIi2rfUu74LVYBqnqSg46TXXZ5gcSOXpENWIeLy5rvpsdiik2/fTsGHobaJnw51pWLb
         jAwt2ZPqtS0HIoN1PnKdnj/yS5KTjjbTkKfxGKGa5NM8wbbGbmoIKdwC2k6qtbP3RWQk
         B7uToqhRVBcs6qgXjctz6BJdalmx6Aq88aFYzdi71rn6NgJCAFiipjW/PJT+kCmYG0ma
         A+e9AJnMWjDSrAQwW1LZzA5iVmImlh7R5eebJkUX/TQSkh4b8i5OQrWHJXcAxR/Vq0Ao
         C9kg==
X-Forwarded-Encrypted: i=1; AL+hErFO2a2vcwBetF0EMLtT0mhAvwhrbKpu16oodQ0YLXXV0uXl3jtsZbH3QLwjHwdPyUhRKGY1irKyMrk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ada0oqxhOGkdvco1WDk+c5F2MClyjwzQe8nlDZVS6UOuZnqwE
	fJ52vlE4X+rrhqCsTH/qjxoFuRBYTVr7xZ2i76kv8Cz4pmLCqIa1rl3iL4VuaU3b9nSArMr/629
	McfpJCZFe7WVr/D/E9duNuVx5wiyTkgCNW+oS3lr7zebiVHjjzMjesVeJU6dYyw==
X-Gm-Gg: AZFdTZcG2MkP521Jz9hLP8tjjaRgf4qP5Rg3+bXaXitUlR8D2zCuZXABks7q61i9Dc9
	oG8dIZ0iuRWcNR/II+2QHc5AMHbRemoKpQDLwv2U2QvmfM/dgcNyoVpHhiYTY7qv9ILPmtQD3Hl
	OHcezT/1zSBfwGLBk35iU4r7Ig5bcE83pTnW55/3k/giUduPK6tbxyCXHkcnOs8jiYLONNpiGWZ
	HL2ojyjbQbzwCJpEoIkUYF3ILTIrpyVOhBXDDjOcnzt6KXTweF8GMM8XyCXXoYVY2uIMsil3Rlq
	Ku9i+clsW0fpcqhK6+tsOK+FvA9T5djfYChU2PPCTZYBiaSjEFK5EbN253dWYx/3ab1Wo/bUnM4
	joATlolNPJPlM+pArGTNS5dSXAKYtpaGOQ6069EboW98lWJOGsOAQogRZUH9Nzg6Rd+Z3ogn1uA
	Qvw4JwQpZHObBMzbCAxKt7vbhh5s4DqXTi89PgtPFXu9SupjoEbeBCQIMubqMNd9d1JVM0dGaLw
	RYbORZiDNonsGDDYIOh1psPR/KwTlTnYR0qzCPBM9cOS9feHTN4aYU=
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256665e9.10.1796832069713;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256145e9.10.1796832069194;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f187870sm52004375e9.4.2026.12.09.08.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:01:08 -0800 (PST)
Message-ID: <2eba6cf9-7f5d-4ca7-9ce6-f00fff9477b7@redhat.com>
Date: Wed, 9 Dec 2026 17:01:06 +0100
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
To: Yixun Lan <dlan@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Trevor Gamblin <tgamblin@baylibre.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>,
 Long Wan <long.wan@linux.spacemit.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 Iker Pedrosa <ikerpedrosam@gmail.com>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:54, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
