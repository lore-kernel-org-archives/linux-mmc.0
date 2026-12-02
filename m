Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239424;
	b=SSSeWbptRurbNtLahj/E0lmJmY65gr4UU5dzPWKsbqJ37+HqJ4NubV5Ic3HDiZkZyNa2
	 ZcyWHtwZYJn43QrKWxMNjJ2OVukrJpj0svKBPoSKfWZKrPLV5367hnB8XCNmL3kEbzeiX
	 xAF/vf3yESbVyavaWWxL7BgriZAJRvEcQAn2T6Iw2oytVhJ4UqwKmYg3uPp08jOZm/UIl
	 k8H30ujhCuMVEvWY8y3WjOKkzEK832AXOsTmyNBegadFm6fQZUMdH9SWMyWVtAe+YVNBt
	 tZoA/yqyKkmWOxKnRi5WQqaxsqIQu9IhURKKMOBYAp/oYFO0OuPNUmniDUCKU+yMvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239424;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lG2tyZkZ8BqAnN5U/zsbEArtfkckqR1wj2LLLOLJosU=;
	b=kn1dszlZNuUEt27XAGkQW6TNIjbpqJ68ffA4U5Bdfm9FAsbwYIFvJ6sqUk0cxddlOV3j
	 4ME2rnTCeG51YIWQk6Jb/pvFlSKU9iDglqMQQlaS+mexlzIm4H1hwEmukEsLUdntV622Y
	 GfRoUyLsj3Ug32CrXGRllFGGyQnxwI1rlwxeX7xnwRiOz6+pLh0s7pgFoRfsVAm5BcRd3
	 g5Cn2k/1cStL3JaQY6ph1vmk4OBxLwINQJ9gqaCh0/CeTk23dXR1wTbqSbzkkV76YMS1R
	 zQMhvKrVz6kWjmSwlcQMUO6IOjxik6jb1wzfMsHcM+9mCDb98edO0PaeGNfKxNa5ddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=tu4VhL5r;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7875F606A681;
	Wed,  2 Dec 2026 19:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7875F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=tu4VhL5r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796239420; x=1796498620;
	bh=lG2tyZkZ8BqAnN5U/zsbEArtfkckqR1wj2LLLOLJosU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=tu4VhL5rfFUojVQocj5meHw6qJOP6JxfBzWTt2367ekJApb3qXsVIKNFsnNKA507Z
	 cQw7gM7KRSJDdrwg3m0pBgHTrSsBLoWHswWMswdSW2YuZze3G8dHdCSsT7RWWumw4W
	 Nc6Lgfwno0ojfR1jD8jNrR2f4Qhfl/hPo0xDi/83HSywM+N4p/Coug8dkUdeF1pZB0
	 wOUCvQICYQKqVa1Tt5X1egtI12BVpmvridcyMnqjCzUAj1sRV7KNcuZ+dAl9I/dGVx
	 HyT0KyLhuMWeV0u84K+F9EwVc3sKM9SpHUIEFGiQ1DZb45Fu2s1JC7eTBr1aN1MN4h
	 FvkYE86T1HR7A==
Date: Wed, 02 Dec 2026 19:23:35 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] mmc: mtk-sd: Add support for MT6797
Message-ID: <wpxsFy-rNcNNGf-3f3703b1B8CMZ2YoZEI0Mr6Si4jl8-alFNqiRbru3G-69oi21QHrBuYN97B5fJh3K1S-L1-OzmINMf8pfiRUUBG8kK7w=@protonmail.com>
In-Reply-To: <20261202-mt6797-msdc-support-v1-2-1e78263a95c2@protonmail.ch>
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch> <20261202-mt6797-msdc-support-v1-2-1e78263a95c2@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 3fa43ef773588dec7eab7b29f941eef1ed86512d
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

On Wednesday, December 2nd, 2026 at 9:13 PM, Ben Grisdale via B4 Relay <dev=
null+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> Add support for MT6797 with a new compatible string and data.
>=20
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)
