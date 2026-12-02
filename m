Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=EIZAzPU0DtSR2GIC7oePPglRVNrxVUBl78cQxp45c7M0OjWVSrmkubnkqhlj1l+K/T/2
	 1zu1E/1+hBRlnfHGiQaUZTx3KJh7w3uPgecbI3pFvTkVu0BbWewQrJ5zy0c0flH+YAxCX
	 s1il4FXriH2Z2R7CRsp/O7JKJqSGrgqR+3xbivasOmF9ernjYNpnZFr7Yw5wSS5Hj41iS
	 PoCXdXsz9vjqNUe9YCdz6JlnjFsq4x7nS9fv6rxzu4UV6Rai3O8Hwwm/WyDp2M+Wq8lFc
	 SeUE48XhPrqIMmPMBzjF2uLAZNOVFyzHh9O+FEabr9XYnG4gh8Ots0/DBlr42KCDhAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
	b=OMKH9ZaPfKPUclz5ShtEd6lx5EAGYFyzJ+DS4k9ovugL2m2PuHyeh+qj/73T3QKVWa3Q
	 m+vVGTjhPVRYw72QtDYjmxjpLuqdL2jJ9pQlyiw4SyxArHIu+UN/VeIge8OV2AWjhiTDx
	 6TJp8IxVF5eYwImSFuU/pKEJ0HA9RFVYILOXOSP7jeS4ZKoLwJ4MbPS+OsUN+axDCVyTM
	 7Zn1EDXDmItCPG7CKIlYfqSHT4bxqPJNtIymK3dx3wiUoOTYfJ+0S5ngJSQ4DE/IjvBD5
	 Qk47q3lAZvNaphROd4+gMOYMbNUdZy4r9XUd2ESgmvLTip0ZVW1tUXTyHKk3GvVRJxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7611B606A32F
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7611B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pvKyLYwB
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11808862f8f.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207660; x=1796812460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=pvKyLYwBB0UKqjFElkvqFShLCYRuT77tTpN8N+gzNwWBeXt/MnFqeknrf7gKYqO+5V
         8KE1aNwSScI9l3BJ9fAbsBjQZBk0oWkUjCSTAENCFmk5d5LZxi1/gqZGxZZoVPr6Y1Bb
         OR/G/5cGC69UzC8GQL9GxBVXcw/7h04HjnPqPqPt9gkKR7vy82u/qmSzkbnbRrIbcs6Q
         OsxmNlDJ+mtH1EfNQwbzsL1WE4VF1zp0kcQuULdQJHtZrktfwFpMY6kiSk3RY0iF3e0S
         qMh7HT9tYetZ9+P/BfSVmX3TTDOWK1n73rwyAebU9Cg+3TiGsLFN5YKwEpAgtZFLOyzD
         ERqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207660; x=1796812460;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V+1zRS5JZRkqfEZBSG6xC7kI6eerHdl0RvAKyXX8M40=;
        b=E+M3wsA3+J8/PRreKdV+vVScy6BWbYQb4WamVUF5Rh1CBqFGqPqc57Q//G16iLoyyA
         vj+CryfEqaWfSRNlGTI9Ckwt/wL5DQkRA83Hr6y7N8b4MxbT91i0xOv0ZAxmHKSjUal0
         pVpVBAMieQyuVf5HitT3C+FqBWQJ7fzAWU93L9DA7jZIN4Co2XqYgr+tSgeTVcb/FR3u
         BajaAxlwTYvtphneWY1g3O/8zIyHx7MVPQ0Qdzklb1ZhwVqKYumlf/7f8ngQoy5ybKER
         PWL0L9XwzSfHofJfxb0Gel4ri7hnfk7axtMUyW/DLy/S9GBC+MC+4C99CLKOjegIvvm9
         I50g==
X-Forwarded-Encrypted: i=1; AL+hErHvJl9i05F0xOzSAIlXnGb4oT9wX7pL4T54FgCIODrvj3a8jmdLWANCWrsjdjtNPjh8tQLOu8U2xhQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GwLTFzRSoh3V/Yhl/r4jnCgDOmna+HeWy66+ZGDvc544lGhEk
	XybUEYH8N6o1LFxk30s1Qmv3xDZ91aEgCtMWlDQGn01+rA4QVGeGZI14gBTvoGCb9wc=
X-Gm-Gg: AZFdTZfhk+I+dOdpgw2vK3+w+0LuN6rf11xw1mIr6MdDo8LGnqJUISipHQVc/Fv61kz
	w2PUK/H0q4+P7QMMouOMAhbYRxnH5Wsf3f/5EErrz/QPPIHEFNhoK1kiVE5gEwy0YuF967cshie
	sz51su29kahdDK2lmLIyp5hN0NasyaA8jmydtnZw+NJ1obuvQ8rvFCwVcOWW86RziUag2OzuceV
	vRIEN4mDGFKNaZ3FIjiUhwkmgkzsAVfIx2UnpuDcXbTcWQ62grtpVwZbLVZrMvPuqJo+ntREyUo
	A/rotT3iQOMdkUtMII6ywjlgOM638p0mcrkD849Fgk/yVxDTXpwc/JIZOBEiEgtlKBZhsDVxE20
	LZS8ZEgFKUoIi+1rQysBkWUNFzRqo0E3KAAFpVKOtbMhVA2rrkIhR48nTN18FP2c3UQgqoxluBc
	VeKQ0Z5OcLiM+l8o5bZ/JoNSqMWD6PlNufuOS09fjdTm7fY+jV/QRW9WAKTssFeLk3HAva0qeRE
	Ng48kXZcCB3aSWYw3IYUgw4McWNBFAwO52DGmpPbdL/j4XPSdZmwNorPz9tI17cjbgNN+waEAhm
	VvYaTZYf4t+ivoNsfuMQ0be7F2HJ3HguAAF2yX88biKI8ITuHGP8Uar2TjsFpEVe+EXb/0CnqW1
	IDizWKwuDyS7A7+XkVqtHEYoMt55MwF2HB5O6M5s7UpS/QbJW8ut6F/Y6cRUe7iR4FBXb+H8/7T
	rF3TiiH4AcnJVQvnV7wNNGJH0DjraXIEkoRU6ZzcAYLXQflztRuVzII6i5sDP7XT/OM7bJUBDVU
	mkBWvdFJPj7Wfc=
X-Received: by 2002:a5d:5d0e:0:b0:48d:f831:2681 with SMTP id ffacd0b85a97d-4abb7d465a9mr88769959f8f.38.1796207659789;
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm75012151f8f.49.2026.12.02.02.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:19 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 00/12] wifi: cw1200: add XRadio XR819 support
Date: Tue, 02 Dec 2026 11:33:35 +0100
Message-ID: <20261202103335.2-reply-pablo@aheymans.xyz>
In-Reply-To: <20261201160713.20869-1-pmazzini@gmail.com>
References: <20261201083948.2283803-1-arthur@aheymans.xyz>
	<20261201160713.20869-1-pmazzini@gmail.com>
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

On Tue, Dec 01, 2026 at 04:07:13PM +0000, Pablo Mazzini wrote:
> > It is licensed MIT OR Apache-2.0 and builds the three files the driver
> > requests, xr819/boot_xr819.bin, xr819/fw_xr819.bin and
> > xr819/sdd_xr819.bin (this one is pure calibration data).
>
> These are the names the vendor firmware already has in Armbian and
> other distributions, so on those systems the driver loads the vendor
> firmware, which then asserts on the first WSM_SWITCH_CHANNEL_REQ.
> Could the open firmware use different names?

Good point — avoiding a collision with existing vendor firmware files on
Armbian and other distributions makes sense. I'll rename the open
firmware files to xr819/boot_xr819_open.bin, xr819/fw_xr819_open.bin,
and xr819/sdd_xr819_open.bin in v3 and in xradio-open-firmware.

Thanks,
Arthur
