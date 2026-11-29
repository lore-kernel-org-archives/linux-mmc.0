Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945300;
	b=MO14EMXpHh+F4jZ/kID4rEolnKp01c5jz8SfPVnWNpUnS3xKieZlADvqj62EXt1LRSPM
	 iDpEOKqLgi57ekpdrGFTqzy2y/MhUUWcrq3czG0B/roCgYY1xQ2qBxLesVnpYuHrwUfsV
	 m1u13x871QxeYd41GDAzqikkmzl3NYro7j3cTCyqlXb8m42WU48vZU4iqktdtXR9aFuqI
	 Lweb+gKvpnj3kxuUEz+44mqeCylxUnAtSPIw5Qv4sIKKorsvXOWpzdcblDTSs6e6HR5jo
	 q+2mgAPfJN1rquQcMqrdXnXKdvbeIHMEw8bOm9zmf9m/iXmAlUSgi/s2TJwcXPU0jvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=cG6LJVatfNOd4PX7RWnwjHUX5ETG8sr0Jccz864y30g=;
	b=bKU2lm6eyvLS79n/yCMX6nrutdwE3V/v6Epn4jsKyrQGHcKCUlATiBKSIxbaLskqoUS2
	 biwdZ/ztLtv9mWxntabSIQEGa9wc8Uvip+FSBFfl5EJY48TCmrVVi+Fj4snjkMQfrJGV2
	 dUbuwkKxpxVkfoyuOoaabbPWVCfR2L7S8Szm7Ez7QBXmHoyogIM1K/A70dqPLIVNbth74
	 9z5j/AM9hbJCf8m2Je0Cs9WEhZ9Qrp/BebJ3tpF7aU5kWnQwAj3xA6mO7Vbz8dX7uscM4
	 MFQyKeAWHCWex4reAmzVhTAAtblQTbzmk7FqkDp2gz7ySLVbXv+Z6vT7PGt1HDg6sFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnN4jGSh;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34158606A31C
	for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 09:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34158606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dnN4jGSh
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so7398193f8f.0
        for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 01:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945298; x=1796550098; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cG6LJVatfNOd4PX7RWnwjHUX5ETG8sr0Jccz864y30g=;
        b=dnN4jGShJ6+h7rx5U9ofJf4wEC3EYn/F7x+q/SobrknwkKa1EJUWCQx70iaC/JYq1g
         0Yw50pS67QSVmf9xn5Ze1Do9m98gWIZjmF28vSRObDhJn+O5Y1iCN8bEc7t72f0FCFk7
         627muAFz+IKqN5yuB2vtPMPRHNt+IY/HOFgQ8aGGX2hDqy60rn0dia3Q0Cg105hk8BnW
         YzjNH6mFpcJWriA/PnS1kviuEkkyme7LpctSict2BPKlx4NAxERB2uaIxpsbJhNUzrDh
         f5wcSgN9OPzso9A1ocfhbhvV9w0jfd5uHotYbs9p6FdU2JoCR0an1LVShmLg+dYBZPHW
         Rnfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945298; x=1796550098;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cG6LJVatfNOd4PX7RWnwjHUX5ETG8sr0Jccz864y30g=;
        b=SLxmq6/noqdSn7MoH/qI2BGhUvzmDaBoifgQfEWodeR1Y0SA+XEU37Y+nWv/bwBGDa
         TeNbjLBRwJtbjzjIjwEGDLK/gL4XG/g6i/Q/QfbTS/6HnPxEk2yEv4C2ChhoG4iKMRx/
         Fpy0nwf3gTT1MKZMgwI1tymq2Wo5oa7RA3cNyr9SkoT3clWGhU0ApFFL8OkWRHaOm5ci
         E9ugUPFMjs4Lczq9VDImV8jxJvoNkgd04EKobJ0Hxh0DG/3A7FIVE4uo6/6arOEXGyLM
         lVmT9n3ls3i14Veqpn9dmi9dr6s0yRyclh0jrdmPdqngc6AnuXEmCWdLwQosYgoliMiM
         Sy3A==
X-Forwarded-Encrypted: i=1; AL+hErFQ6lX6xGJBN/5dcJGBpZrIQZ6w7g/moh5e7OitoMSr0T4HOsbj13xRWKCUcONJ2zi14c5r8iF5aEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qLeE9mp3k/TpwvBywy8pkRqzs9jP6J3MD2/vNd6ALat2gu4+E
	5Pwk7eVPyKUShF2mRHweOcT76xG799IHIZyL8H3hWqTXGJRLvhidaPk=
X-Gm-Gg: AZFdTZdUdNLL3SmSaKW6XqiiCz6CMAk84cQOvWYkg+FbctvFfb/NW5tcKvRlMd3LmJL
	cME2QBfaBqMPiYRlhYYcY3bvCU6QZHt5ZZ2iaAX/Nt6VrVQWCfBQwtCCxRleKR6DPStXCquGimA
	ocms25+la9BaBJHo8P6XN1naLJzQU1g+oRCDPK1HBjSppm2Wqlt4fA3zlJZ3Y7GhnYkmKFQC5S2
	hf2Irnhz96myW3z+DAyMsrBuwe9Za9i5xxEVBws68QIxv9p/WnvIn3nqfqUqx0KTh9UWZazfyXh
	wBiIvFJ2vHDw/zQuOJWEAPdjgJN7aQyzfknkW9QKS72mde5pNejE2KCZpYW274mTzZN4Zr3ku0f
	4anv00WOpJXFrlxBVDLddov7uB+9jZWnYS6OqExMW5EttzISMJeNCvp1rRv+5d0rqiu95npFLaN
	R75OLfa5keXKvpbb3frvmvWZZeKc1YkFu746FgMroxTwO6hAtCRnUd2v8r48VLYCFb3uYqCFjYt
	68Nnq2edlF8iZGzfLhaJ9nt4phtwu+DtMA5cBxj969/ayadVOG1wquuCoQgh/hJ2yrDUCV/9Azq
	xYnYDLmTXDL4XuBGqSbciFgPbQI+nfHnaw3FFbXOK1bYmwXowD5mHtM1zl/FS3m7cuBFU7+q6Cm
	aHkjH
X-Received: by 2002:a05:6000:481c:b0:4a5:ebcc:2260 with SMTP id ffacd0b85a97d-4abb2dda518mr57786137f8f.29.1795945298519;
        Sun, 29 Nov 2026 01:41:38 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm35658944f8f.43.2026.11.29.01.41.36
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:41:38 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] mmc: dw_mmc: add central watchdog and convert CTO
 onto it
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
Date: Sun, 29 Nov 2026 10:41:25 +0100
Cc: Shawn Lin <shawn.lin@rock-chips.com>,
 Ulf Hansson <ulfh@kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-mmc@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <80B31457-E1F0-4FED-B0A6-AF331889D274@gmail.com>
References: <1787817486-137277-1-git-send-email-shawn.lin@rock-chips.com>
 <1787817486-137277-2-git-send-email-shawn.lin@rock-chips.com>
 <awRdY6Xw5scc5V7-@venus> <5b7318ff-b41e-45f6-8127-d42eab0dcb67@linux.dev>
To: Shawn Lin <shawn.lin@linux.dev>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Shawn,

Same warning here on a ROCK 5B+ (RK3588, fe2c0000.mmc, SDR104 at
198 MHz), once or twice per boot, with plain v7.4-rc4 too.

The rest is from a tree with Collabora's rockchip-devel and local
patches on top; dw_mmc.c there is the mainline file.

I had a trace on one of these, in case the detail is useful. In the
one boot I traced, the CRC error comes 10 ms after the command, the
watchdog is re-armed and fires 15 ms later with MINTSTS empty, and
data-over shows up a few microseconds after the driver stops the DMA.
So it looks held back until the teardown, not lost.

As a local experiment I sent CMD19 through PIO instead of IDMAC, tuning
only. In two boots data-over arrived for all 284 tuning commands,
including the four that failed, and the watchdog never fired. PIO
changes the order of events too, so I would not read a cause into it.

I can test a patch if you send one.

LLM agents (OpenAI Codex and Hermes) wrote the trace code and ran the
boots on my board, and Claude helped write this mail. I checked the
numbers against the logs.

Francesco
