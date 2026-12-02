Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220328;
	b=acszhww2GFoqh4aIeBrOpOQBx3g9mambz05OnmiAjbpGdahaHE7wgD8B1I0hYRvi0KXm
	 Z2AQXqDk2MBgjRDR5BdNPZkcWT5LV0L3ZlqjcG6sbvc+bUmuokUr3LTTGRAdUgjGMOStU
	 qGVq9xpe9Ch7xrHFWKmn4V55MvinfH7333qEx7BGoskjFiXEwmbRKnNw4swMvVUNbrjje
	 Kv03l6AesOA1vWILeKDbKGrwdxAxIrOkewUxr22A8A/kIfVJ866eJN2Gfh8HF9vx+IRJA
	 Uq/UuT5nm7ynlgEO7BC1yhnB8M3cgT6Hq8iuV2+e2nnpe8jVVXhJOCSgiUdFXSUDLJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
	b=o5PpBjDK5vPYPu/lw80X2LFRgQwi9v78kLnvWw+iul3MUgfSn0MQ5YvmxGdcIhZAjbw5
	 mRzWnrUdIEJdtQwM+kIw55+K+D6usJITeVAtIfiwX3eGarBNbeC3BP+ZmyhopXkAybv3T
	 J/o1TPTLsgvZYR/RZ75r9Et81oxaxGfBQ5FgSKQ1ONMUnGWU2PITpcfFhTsBNo1hhR4sX
	 c8C6yaAzOlVAxZ0RIqCOjLrDH1+iXo8ffxT+3IpYxfeRme3dr/6v8HmOnMQ+qcjlLaLwg
	 S7wRuZacmxbbTmV1uaUS8iSIqc72xdTaJ1f0+2w/QF/rmbyDuCUsdXCdOhfz3+amwYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE44606A33B
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE44606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so6521926b3a.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 06:05:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220327; cv=none;
        d=google.com; s=arc-20260327;
        b=rg6dGIgKUzCuma63jGi7N5A6zRiKmOmqwohsa5GIOn+dJl9QY2emRio13uj7zPVcnE
         PjpkGJFuvQN1CZc733RwQa+R7Zy+B4hM6LKc8lwdex3n+/FlTV8cOnWcc+0k6al3Gdt/
         oNTLMF437p1klqC4s6F8n7S/FEK6WvvkX9c7FdeIMZkc97mWiODeYB+eoYETLfm8G21s
         eP3IYDN9UWt33gSBepFQ89qNiug+RGVAlgesS9D6zFC2BpQSPtpNfWL+Rd17kliGZmK9
         KBSZAhHxvzY8bZvkYyY2RQgMJw+ovqL9wcRS4bBneRY6ZKafi/1U/rE9ygMUBCw2XkP7
         1zNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        fh=03CUERPGijGDTWvIpBAHnZhyivfyX4zpRbydN7+dUt4=;
        b=BlRmCBXxsoXS3OSJgg3T3tTWoCgvIRNddvLA5dIKf6Z8Yo9ZGfoSpUKGVo5YytsJfR
         e0CbLNDCdLVQmgHfqaVJomL+XetU4x2pvp7VhgxHgd7KzUhFYqxh3OJHEngei7EE5lfE
         b/4Mh1X5BzrFxjF6l2eZGyomd93otFT4aSYpkguBhRRM58gMSLu+Zo4V3N2kcvfMxHRX
         zSHPOJ1xNGc3Ng+9SRfW8GC6hxWMMnkc71fp8R8BNYGL4Vo5UlXmIm9DsCFwLnYI7B0E
         c22daKB2aMSP0qtYdBpde1/4Ade9n4t9OJCiN4NqSJhBRj5wF0zuszSQtY826e0Dw7HY
         wcqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220327; x=1796825127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=ZkW1UPKKgjvs6VgQjv9ZPbtJneCjohq2/0WV0VVkAd9aAfYEco77VlkGC4EYe6na5b
         T9CDrkpCKGV9hUTBIg1f5/k4uuEgEDqgfWDflc1IDCRiVWZt6Hf1BkMUhcaxSX8vMz5m
         Ymg5jaoE0Ct2Ztk7X3Fmb1g04wjfQCdtZeGb0lG2lGdv63RSmIdrsRPIw4P3+tO7XBXk
         B6R3sHFVP4pUGfS7IiXJMuPYoDVSLhxdRPyxojmusqmCZz86pI4jcmPrp8fJBNQfKg32
         sAgPipD3HNgnXigjhuTMRDjedf8A4KdRalARZgf9hg3I1iLDpMLD/pfmyPSumRyhk96k
         DtMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220327; x=1796825127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=hH7rdXrobm/aWQgiYTv4mGcphkbSq4mKR1geMSpgE1uu+ca9AWKCRaSD7/E3wsipBj
         /jA8lPcF3CtY0+vhdBBj3aSX+iOdn/WnSJ1343yPQusm9pnDx0d5ljUpcf3SbTmxy56q
         tjZBW/7S1cc/wBaW7xfnSyrAFs9LVJX13lPaU7PaJ5CqRIMxy8AaBlNUC49Z1zaNut5s
         DmfkS2sqMspI91WVQTEXDgPeuUnYY2W1Tw6Nchl+9V/n53aKQPq1ciuoDWX7Yvr6jqce
         tbZe++wnllw4h+OIhdv9fA5S8kBMFz5+ByaADQyLXx5pbHi0+VvJw0e6lzv9p5+uAMBG
         YAAA==
X-Forwarded-Encrypted: i=1; AL+hErEobSJMtTfYmpJuwLFkzyDoQlhdm3bwAJZlXmVgS672wGVOMqFWr0louwfkRYbCCFULsjldxaql/qk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CpEz4rvIHgPw1nUxcb5fn4m2GBflgJrt/Ax81VUI382CEKvWB
	9gAo0t6NMDWpZFsO7mqn2SWTnfYEmUUlWgip/Ro80rYYB9Hfwub3QGHA3Yab2hRR++h6cUX082B
	hpjoENp5ZXII4enV59Ceb3bsrMvAaAZc=
X-Gm-Gg: AZFdTZdRqROWyNj4r/LgEMKApb+pSCGgJiUy2eZa4r+AcTMio9awFJ5HtDtTOpBliC4
	k1XF1W8AYuUEkIduSwo/jt46tamQuNKd2n8oWZZfbMFY8V/EHbzxcd8DzZqVv5n65TQXIocteMW
	PwHRuW3fxGAbki6+UxkmWIiSKr3MiVCj/L/T6Z0xCsdqaKHPXft6DRDbLNHYPN4wGEjWwz5mGnm
	K9LDUib97PFiZ2HwxF0esbk2oiDzYvlfeKPUl9qcgMlEFtHBzkQQ6i7neQcX85rlN7FLOcMcPDO
	2iLXZWQMWokKdqj+/DF+sv8AHREkj5XyVqt9NGRSGEuU/ZK0m9oC6OAQPme8sW38M7dgK1dBidS
	KvepWBrvdPS7+6g9BW9NAzCYE/kjCU4Z/MavxSpkydSCCga/ikUJR0wO/U3XueDTXtDeDOeH5EE
	GyzcXP5FtzsxlF627Cw5AyhD6zY9p0TohLWA==
X-Received: by 2002:a05:6300:8941:b0:3e1:1e99:9463 with SMTP id
 adf61e73a8af0-4014d4663c7mr42479994637.38.1796220327461; Wed, 02 Dec 2026
 06:05:27 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202123225.45487-1-pmazzini@gmail.com>
 <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202132255.1-reply-pablo@aheymans.xyz>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Wed, 2 Dec 2026 14:04:23 +0000
X-Gm-Features: Aa3M54qFqxBqsk6Qs20UXDdjqZEqEP-YoU6c47ZiPat-teRB57OD8D87mYCpl_Q
Message-ID: <CAAxh=jtF26vsZhS5j6N0usP8G-M=34_1qs7-00KKT-0jNjxMRg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22 PM Arthur Heymans <arthur@aheymans.xyz> wrote:
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it

Several upstream drivers support firmware that is not in linux-firmware.

These are not workarounds either. The vendor firmware supports a few
things differently from the cw1200 firmware, and my series describes
that per chip, with flags for the join and the channel switch, like
other drivers describe firmware capabilities.

Thanks,
Pablo

On Wed, Dec 2, 2026 at 1:23=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> > The vendor firmware is what existing XR819 boards ship. My series
> > "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> > from Nov 2 runs it in station mode. Now that the open firmware has its
> > own file names, could cw1200 also support the vendor firmware?
>
> Hi Pablo,
>
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it =E2=80=94 maybe the maintai=
ners
> can weigh in on that.
>
> For what it's worth, the open firmware detects the host WSM dialect
> from CONFIGURATION_REQ and works with both the upstream cw1200 and
> the XR819 vendor firmware WSM dialects, so once it's in
> linux-firmware it shouldn't need vendor-specific quirks in cw1200.
>
> With the separate *_open.bin filenames in v3, nothing here gets in
> the way of adding a fallback to the vendor firmware as a follow-up
> patch on top if the maintainers are fine with carrying those quirks.
>
> Thanks,
> Arthur
