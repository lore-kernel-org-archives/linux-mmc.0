Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114381;
	b=3heXXI7ve6vhcw+cqJUcN+Ve9HDKupYamK/Rg2SdHm/xmfOe57BQCmemA7uNPEQ/M48S
	 Fbu3LxK0ma/bdu2y9W5Ywk0IBvn+n2ao/az2hnNtphgtpOcHsrwIrluofzJfP4iL05q95
	 Ys9GKBwlLLRIauX3KAykLWL62f6aM9kawITOfKe7SejlN0zjUBnQpZfAyyyZp6xy546YG
	 3tNFRy7G/jH/Q3vptl5NipSUIrUTaKPElBTzLS46HDuFD4dU3zPbpAfhVhg99aaiJMBnu
	 2S8Sw1Qpc9zNH1e/ChvZGqO9pIFGRptyOnDDzUlM95xbJDL3wWZE6YfJ8+1qT0wmCdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
	b=irw/ke8r94i4C+lLLltJUpG9kJp+BlUAS2bDejGDkpDTRhfc6R7LI/FjhW4WvqmtVUMr
	 zHYNgZqRxY8wFQJnzcWMdhp2M51284UXfeyTmuj8eejjBU5MsGO0jBGN71FDmjLxTgYYF
	 vLwQWIpcZfN2j8y3xMFX4XD7OGHfIe+UguiGYqBG4XORHx3LH98ng2Vbm+EEjrbeCZa2l
	 d4rB1j1YNN7rj98yM+BqfSzquVq0gUVpvnZKIFGhFwF3I3IUDI2J75N7FmR4hE5BLnR2u
	 CerZTZrrpD16wGioESRUNJ3KcBiGKYSpC1Db4gpim1kFi6v73OtHwLYoLt09ZfL8RZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8E4606A32F
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RlBb8RW0
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so10925200f8f.3
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796114380; x=1796719180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=RlBb8RW0TKa2XRP2fMTfHeuAlWEkhhU4ZA7G/k+/2BITXzPuivE2/6NQFuSSIFM05A
         mIUuZi4Q8c8llCF+XM5e4s0XaX4dUDl/VmnW9LDlMQdiZZjlUZb9GgfTL8Hqv+ER2zwo
         SYu+eY4omcNVlCEGjtQHW+Y2JdDuORKFDWhB0BfawgQCmxTB8Ra53s4/VqHzoeV2fIyv
         Bl+JqbqoQAE7jbj/tQUbeOmOjccXFO5LSEC2fPqq2m6zvnKEV8Ipv2OSlpzD9AW6jxXk
         UGdBDirV20cX3Yf9LMfDYRZZU6pgHiyvV7Ga25KDs1tjSmKonnEkJ8K6Z3eP6g2BBYgD
         sh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114380; x=1796719180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISv8xxaW9KAS7zURj0QGqYJvLGAoW7S6eVUHZYPUgnU=;
        b=aA553gjbbQCd1ILbwskT1zcH8BARFOJdqjh/zPg30UzGRROqISz46JV9fA9cnhTrQA
         BB9C8TxcrbIpVsq+8LE42LYfe9qIMHSkfA+mJEK0rqu+u7XRCYrhC2PamhVHGJSuGsHp
         XAcTy+IpLgQILM4X9QIxYCm+qZyDNOS7GqUixIVyqzMD0n0M3NgeRuxKYuoESp6ZC98p
         7UZrsYP2Mf0ArA5YgGEZoP4ykiBLBuC0LwFpt5fQF3ehkbgSml/brK0wxgjcECsNIMF4
         9c3wGuB1HOk+PgmoWZpmVpp2P+UMFWtAhRhq95VeifW8ghKSRzns3jzLZLAVejubHIYi
         RWsw==
X-Forwarded-Encrypted: i=1; AL+hErEwQLLhPD1ia8K2P1ERB+sicxa/z0tJaapwvRSG/HfX/fXmT4u+LtNEDczKYXqxg63/Jy130CCA/kA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fa5rvaLZRjkxbgC9+ya3M8xxKuLWwlnatPSpiTYMYkQV7RQEp
	vsEmlPKlTDa2I7nwsv0x7tXcoqXm9NGxQUDKX0oF5UXoLQ81Bzh/dzR6yTLd2pAzBbI+wcXluXf
	QLWarvow=
X-Gm-Gg: AZFdTZfwQSuDHDnWTNQ5M+j5C9J9gFiKTBuzUqNwMeUi7wv/gMxl1O3mHamUKyOs2Tu
	3NTeiFiqe7dPi/5Fz4sd+IaaYFhsyWcP1j7UXX9rA943jBLA/C1liS6haZrIQOU6om6dLcPhUaw
	SUJkw6d5lYWytXALg1pbCzqI3V0fs0vXjocks563RXMAHEfEVnLepcchONA5+w0vm/oZF2qb3cf
	EGAKRMDabH+yj6/y0gRo0DVcBMNr2LSasX2k/tCau7OAJuaG6jcJl9d1EN2k9h4Rf3DcvfKXDYf
	iaPguCyRGFg6eUWO5VM/+APkFoBHqH+ZpLQwF1t7Zv1ijOExPhkIKYRUCsZtbY8oMCUzbQV4NxP
	4EWi+abQUb/3kDF/6o7Dujq3F93gUDi+mjV/xRYpkob89SSzPUgv1IrSnOEN/Z/05KlS6KCyXwl
	c76aQ49JWUCsncA4W8/1Mqk+2XUsICQxnKGyRT6OGim/w8CGYiud8Aarx3tlU4SwMbEVWDzxz4g
	r6cL2pnyjk9cp6lKKrQLyHD42MOwcMpCuSSe+Wsm7aUr8DkohT4Lgs5p290bi2riB036pOA3pSm
	rd1LhUC4qY1RghPiuDrOa0RaRIgR289kv59SrvX06fs3KxYaCpf/Kdf/InKQGrTKVWSNuJjtABL
	wgi4Xhy96hToALCJy1fRjPnFnTQXdvg2oIhTZpy/35+uFixFq06v1+D9JEh/9h8Ab5sgqXYig8U
	p8Que5HDHhwEUAF1HULas4brmnw+QdqszTBN1twonGlA5SCZOROYPNgU1soRRClZBykg==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr57240015f8f.38.1796114379553;
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-ad38-4172-429b-dcc3.ip6.access.telenet.be. [2a02:1810:b422:d400:ad38:4172:429b:dcc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm70181883f8f.2.2026.12.01.00.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:39:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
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
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
Date: Tue, 01 Dec 2026 09:39:05 +0100
Message-ID: <20261201083905.2-reply-ulf@aheymans.xyz>
In-Reply-To: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-10-arthur@aheymans.xyz>
	<CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 04:50:25PM +0100, Ulf Hansson wrote:
> Please fix the global_plat_data first, in a separate patch preceding
> $subject patch.
> [...]
> > -       sdio_enable_func(func);
> > +       status = sdio_enable_func(func);
>
> This deserves a separate patch preceding $subject patch.
> [...]
> Other than the minor things above this looks good to me!

Hi Ulf,

Thanks for the review! I've split both the per-device platform data copy
and the sdio_enable_func() / IRQ subscription error handling into
separate preceding patches for v2.

Best regards,
Arthur
