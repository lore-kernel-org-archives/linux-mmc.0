Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724958;
	b=IYrKnsubCMbdMCjhVkgqcv+C82fTuKrTN19AIsTtstyArKEOmchq3loisrBHNR4qO3RS
	 j3rZD93yiwyGu017tgYF34GxJ3yykT3n9vZRnOuhMt5teGlQgJYLx1IdTP0lALWAI7+jy
	 UzgdweMm/aEgFqWgefd10dzRY8bvAgFQjwvjKiCdVhE8Ba9q9ERv8kjKpEeyLoKKFr3AJ
	 +b0YpLmtDHY+GqKDTk3suAfUKLoTAch92mQ1tP4ranhSPGtFkRX5x2MIhySmS2CkN+gz4
	 3BUqWDaGossuHZ1TvYhQbZvNdz5oyq58quGHVSBDV9FeYLYekNh110a6T5yFlQ57YsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724958;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=zrVgI5MgBEznwjif3NkzAdrMKPnCkDoY64VeA2CV28k=;
	b=s2yLwx0yfwROBGNWIuwlIUUYIyiY6Exry3lJfGvN9jT+VSgj2Xq+7PHGRclB//jC+fbS
	 qMyIhI0OokDUep77KjlNGkOkKvzQVvGeHFqFMjQH5cLIFdxQYnbi0vobyzCvrsul1y3Rw
	 0Ue1xfOurBcQv9wbYKIBokOyKwQUUvqiUngWsqD6WOeGmbBu+YQa5pSEdVK3tduRs1pjn
	 EpeshZOexKlqphRXP+MEvZUh+EMCVl2a1yYN8XOJTSthyRyAFBbB31m1GFxSwwMMJybxB
	 lNOOwCtT/ToDCmq3Pw3CVCg7YmV53L/TU08IPeJ/2keTVK8t3KnMwXiE0D61RUwwacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XeVas7rp;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E55606A32F
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 10:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XeVas7rp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C10E54E41908;
	Tue,  8 Dec 2026 10:15:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 964C360259;
	Tue,  8 Dec 2026 10:15:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EE67511EA0BDD;
	Tue, 08 Dec 2026 11:15:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796724954; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zrVgI5MgBEznwjif3NkzAdrMKPnCkDoY64VeA2CV28k=;
	b=XeVas7rplX8i03IKab5JhGnb2Y7eqpGkGFQbPtryfZe27f0Mzu1/ybP8QUa0OYejsG91Yf
	o8/1vt8DE2MnTZ72ECmLP46fZw2p0YpppHGUSOMnbbkXiZDYyDvWT6lI9RyXhNtuwsBbAX
	ffWyoJmnieFfrIwRWJNb+cLLADS32G6i1IAU+FSw6FmhKCfcwz7ow5jPXEfSp8UDiSP+Oa
	YS4JwOGWmmMVRiTya9ky3kH6UisIFsLngStOOQxI4VvReJHkyxyqfCvrg0WDIZnWf3+2fQ
	MXV2l1EDLr+N2k7L1M1KMmfnXGb42Bqx8gt8eNbu4KtlN5zwTmXrkoVxXBwxrA==
Message-ID: <8327f24c-276d-49a9-91e7-a25ad57e177d@bootlin.com>
Date: Tue, 8 Dec 2026 11:15:52 +0100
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
Subject: Re: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy
 property
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Terry Zhou <terryzhou05@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
 <axLLnqiwDD5CCT5w@xhacker>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@bootlin.com>
Organization: Bootlin
In-Reply-To: <axLLnqiwDD5CCT5w@xhacker>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Le 04/12/2026 à 15:18, Jisheng Zhang a écrit :
> On Fri, Dec 04, 2026 at 11:42:45AM +0100, Richard Genoud (Synaptics) wrote:
>> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
> 
> The host controller can support any compatible phy, so
> "... do not connect any PHY to the ..."
Ok

> 
>> SDHCI controller. Document the snps,no-phy property to describe such
>> configurations.
>>
>> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
>> ---
>>   .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
>> index 9e663e24defd..9cbe4da6f757 100644
>> --- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
>> +++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
>> @@ -87,6 +87,12 @@ properties:
>>       description: Specifies the drive impedance in Ohm.
>>       enum: [33, 40, 50, 66, 100]
>>   
>> +  snps,no-phy:
> 
> compatible string can indicate this no phy. I'm not sure which is
> better.
yes, that's what sashiko pointed out, maybe something like it's done 
with canaan,k230-emmc vs canaan,k230-sdio

> 
>> +    type: boolean
>> +    description:
>> +      Indicates that the Synopsys DesignWare PHY is not connected to this
>> +      controller instance.
>> +
>>     hpe,gxp-sysreg:
>>       $ref: /schemas/types.yaml#/definitions/phandle-array
>>       items:
>> -- 
>> 2.56.1
>>
regards,
Richard
