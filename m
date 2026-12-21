Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854699;
	b=IMmavP5CKsaD7FCywXL0GYQmUHjQdisAb9FkRSAAsBG1Jl3cT1thWfjZxISHRt+j26N8
	 PFD7kwp/S5XA+N8Ctfs3JDbSazsmpqxPvpm36MCEh+u12RMntJ5hD04+p4XsaghoZ9IMO
	 Fu4MK+bFNxbVOB3L28Hzl/T3ORhT8N+CyoHOkgCKv90c/V7uqJsa99XfP3bRN1V92fnFN
	 a2MhJXIGPhTGuHso1vONutsA8aZ9M9I/loeggceNl0RUauVpxRcED5tby6i4XLSC+qy0V
	 C/9uFIuExv1XtBszHqhc9zJdEjdgzb/rlh4O1J2nd4BAHzEUF3rfFo2PYrre+T2MArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854699;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	b=YM6z/z2WkaV/9sTbghmMnQDJ9d1P9Lgjbp6TNXTnXfsB3Ij/dygiH0Oo6ejweh8fMcAL
	 JmuEIvVevlxZ9eyd+SMfh+2WLaX3LcoIQnQnqQExYzeHxbddyavoq9PxKfbH2dLC2MGZP
	 sFPp1zCitM+vfbdmpdFb5pUNmA5eEqKKMFOcf8gEMTaGlRkMEYAZOjEM3YmTvTpooMSxV
	 tv195+yVdx+1FoseF9UADNO9HvEE2C3XgKCAPtUvYDCs7Z62NrTPSe/6M4sLc/mjJ72WG
	 xtFAkz6YBjMffm182nPlGHmfxjUQMDXWfHPuhYt9U2UD5dWkArz6g9S3R0fYVA+lQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5386D606A333
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 12:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5386D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=e7JVYjy7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797854696; x=1798113896;
	bh=Nl9Q+sJx6OUUaIyl3nAqhkGt3MiwigG9t74utKMLE7w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e7JVYjy7O1Ha2UyYULgK4ivfFWmABQ7//uM0DXm2n06KlR1/0Mw/Xj6NbWvRQz49D
	 fINIIJ+HQ4gy2dOrdQcFEWKFuesBUQD9yilz4KE5rAttlQT7fRapBcDF5vKbX+WFiD
	 92uuhp98hbufUnFAdKEZwV3t7Iv/qrmUzVDNJxt59BBu+uX9z7N1MI+1/n91kqplFe
	 KE4fSPB0ji/NQ1Ct42zce4aaE18QAf44SF5qY5Yvc25oHPDCTpGhKDUK81vwk67ZYL
	 MMNmIu3B7Y2+7xdJ2QkzU9WbAMt9wvpwyWD9KfOLtP88Ar9/UHHo1MOJzW6lPiiZcG
	 DgkKVLhszBvPA==
Date: Mon, 21 Dec 2026 12:04:50 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
Message-ID: <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
In-Reply-To: <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com> <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a47b904548bb960568f96b733499e833eb8ee88c
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Angelo,

On Monday, December 21st, 2026 at 1:57 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add compatible string for the mt6572 MMC that is compatible with the
> > mt8135 IP, but doesn't have a source_cg clock input.
>=20
> I bet (and I'm 95% sure) that it does have one and that you did not find =
it yet :-)

I'm pretty sure it's correct and this SoC has no source_cg. Unlike
newer SoCs, topckgen muxes are pure muxes without gate. I have checked
a lot of downstream code, but I wasn't able to find any topckgen mux
with gate bit.

> Please add it along with the other ones that have it as optional - you ca=
n thank
> me later for that :-P

Do you mean add other SoCs in the same series instead of per-SoC patch?

Best regards,
Roman
