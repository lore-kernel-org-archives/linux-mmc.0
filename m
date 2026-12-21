Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857537;
	b=t/2li0WT76rS4+OZ2tBnkfLk3c8Blm69aMNTp7rDMnjtSl0fo/YoP6XqnSxP/wEG2Rgh
	 /MwvUnQ08FuDppMfDFW/okCU5ZP7TiDFmNS1JvUHRSZsPgVXmJblub9ra5njvsPXIad7G
	 XsgoUkKKSPlOORCCxBrGIYApcmtA4UdEAN1FUWlvVlvE/5hdmA4KT/ik9SlIHHyVCYCM+
	 rhX9432MyaUCg+aSAnT3UH5U8zVaG6lny3gI53s5+Om/coyNe0XHmLgvwyJelj8upEjgp
	 Ilp9i6gwVXE17mcWZg/o2YZ53CqdwG64aP6Lo/mz217METe/T/mX/fkwpPCl6zEoF/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857537;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QK7XTkIZFkUdqalcUHfDr6bmrk5cxvOC/naEL0hBxto=;
	b=ntNH44zaJeOUQ6J1DIfUKQ3nrVj9IIyIj9efmbAl8gLCTqgBqR2AI5CR1ZdZiRcdHP28
	 VARKJolkCwWCTJHMTPMjP9sfRFHw7s+cUMJ4YS4frlr05vFk3KhiPiT/13U2o35TZeoqN
	 GMuUTgOUVfEqsBTvbfPa2vfuaSkWv727yxk/PfxYBU2cCFXOPbiDLMcSqUhc1eWyNbqGu
	 2GuIs0OSnHeqjme3OMpD+auywyqPJOD6V4B1AaChda7qYWhkk6NSmLAowKjyWe/D7sA2i
	 evamUG8pDEI9JJW23ZL9Ft2McRbekqUfcmJfQWJsSHEGSDwXRSzSm69ogY5Qeqz+nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VpDv92BO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EE8606A31A;
	Mon, 21 Dec 2026 12:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VpDv92BO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797857535;
	bh=+rVVz+cizpHp+IG4g8+Bksmd4VKW6GGdjWQlGtRZPFU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VpDv92BOCbNc5zs8oKHo5rTDnyNaIPyp+xeuxVBgbU4BMwSjd58vUYkw5MnyM57CW
	 E9q6re+I/TqjeWc2K0V4j09+pWmznUM3iWEU3ujdagWh42AVhBF/6O7T5IXCh9xzci
	 LrW+UgtQwQhmMsr1lTk7xGy+TSH9wJUf6r0XUdOb/DZRLdnhf2JctI3MMAN3dZoZLj
	 NJZAUcUxW24DEhv+fEw0aHt73C2xZMZ3ycc8q0YeE80i5qljNjT8efJo1DCqMUA5Tu
	 7Pmb0ZDh8stBnQSZBY7mmn2zkhhe3b7BszZHpo9V07tGuDCtVqzOuax2aMvP8BH0+k
	 WLVqEO99Sab5A==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 162C317E0DBE;
	Mon, 21 Dec 2026 13:52:15 +0100 (CET)
Message-ID: <718d063d-9eb3-42f6-8a47-57b1a5d6f69c@collabora.com>
Date: Mon, 21 Dec 2026 13:52:14 +0100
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
Subject: Re: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson
 <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
References: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
 <54d000a0-8d5b-4b79-8c67-3310b59767bc@collabora.com>
 <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <z8H_7NNeeshPlh2dI_gORI8dGCSOq3YlBWwlNF7VGMEfz1OWFFzUAP95USwKzye8xPK53kA1k8Z59cLuqEfgOP58v9s4m4jKshEc-reDUcY=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:04, Roman Vivchar wrote:
> Hi Angelo,
> 
> On Monday, December 21st, 2026 at 1:57 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 12/15/26 20:54, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Add compatible string for the mt6572 MMC that is compatible with the
>>> mt8135 IP, but doesn't have a source_cg clock input.
>>
>> I bet (and I'm 95% sure) that it does have one and that you did not find it yet :-)
> 
> I'm pretty sure it's correct and this SoC has no source_cg. Unlike
> newer SoCs, topckgen muxes are pure muxes without gate. I have checked
> a lot of downstream code, but I wasn't able to find any topckgen mux
> with gate bit.
> 
>> Please add it along with the other ones that have it as optional - you can thank
>> me later for that :-P
> 
> Do you mean add other SoCs in the same series instead of per-SoC patch?

No, I mean that there's a big section containing lots of SoCs down there, and
that has source_cg optional (as it has minItems: 2) - add it there.

Cheers,
Angelo

