Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635413;
	b=J8mYEgCBDXocKCsJXzUNIJpcwg0YHJq2YjPk/3wYzupsS7wICRYH5phcH5+xaPCH/r+g
	 U1+Y8ss3SLdGlKCnm3pOa9aWyceOoA+dD/ZNYGinjgMeBi4g6ToUstWAk8d1bewWsX1oA
	 AvfQGNo5nmQrXH8f1GQIGGIc8F0bNe//j8s37p+PYSI4WS9Dulck3FCZHSsT0Jo9cU/4E
	 M12VVOTwrcAJV85MUnq0zyi1/sR4hImTiCMSVU6PbvZZ6J07vyWh4JH8Ns2yKb0RPIcdV
	 eNJxflrDRBSuCterRohZMBpYZk1/bDFBTati0h+QKyuh4OHrneYYWg/q/NI7f0rl7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635413;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qfuU4F2Xcc8AtfkAylaIX2gYBZVBL5BOEvimTOrNCTE=;
	b=egtoB8r0Z9r404SOn4+ulyJQTsO9npgvqGMN4eACU6phnO1LOJUbtCNq+LKG35scIjNH
	 4Hjm4xYgVsZc8w+BzYV6ila/cGKYgWSIvES98Qr0A5PWkj6uws6wpdALRgUPwNS3H7Xko
	 8hMfo1NAoQqTv95ld2rYWb6tIfqin010RdA4GQbUoVIKW4iVEyuuOL4Xoowb9LK6heAE9
	 AZdr232Wb74orNvbZ3u+srrKzxqeQEMnz4cfpeY5/eu0jjHnssgonGmTabKoA68E2JQV9
	 GBR+Has0xryMwJArXRhIYybbxC1Fmn6ZyIUn0TzopeVLgbPTZS9U0JObfKSwX+wNmKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cmjiexz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95211606A31D;
	Mon,  7 Dec 2026 09:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cmjiexz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64521F00936;
	Mon,  7 Dec 2026 09:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635413;
	bh=qfuU4F2Xcc8AtfkAylaIX2gYBZVBL5BOEvimTOrNCTE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Cmjiexz02BTKBw1X1ZPG2Q0OJZ9nwiFtRDc6z11kbBpr9RHlYvR2aaTLUD+mqpZ9X
	 PpUUKQQCGhyYE6X8uOBq+VejEEohAj7TAIDX5lJI1G3/+VUlBydRPfki8+E4MuxORa
	 16kAaX8wdRQj2cNHs9kZXOxnwFtK4IcawZlKtgtsW2lVKjx31tWQrC7uy/9FXBNieJ
	 szJ4Yl89zu/F3V5Goe8xnhgbeAK/ziNtN1gnOh+tK6uYWMb0oSm421/zwATlTpJxpL
	 7KkF1k6Jd4I9AfQ3ETtmduQW5vYgGBVdy33ytBrPkDrI1E2O7JPSKGfApQW6jvtnfy
	 MvHezZQ6NeJvQ==
Message-ID: <c90f76d7-54a5-4d13-9220-18a8fa06205f@kernel.org>
Date: Mon, 7 Dec 2026 10:23:26 +0100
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
To: Richard GENOUD <richard.genoud@bootlin.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jisheng Zhang <jszhang@kernel.org>,
 Terry Zhou <terryzhou05@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
 <179661742416.531324.12085542099772852530.b4-reply@b4>
 <27677433-4423-4cb8-a21a-98dfe57e05b2@bootlin.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <27677433-4423-4cb8-a21a-98dfe57e05b2@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07/12/2026 09:56, Richard GENOUD wrote:
> Le 07/12/2026 à 05:23, Krzysztof Kozlowski a écrit :
>> On 2026-12-04 11:42 +0100, Richard Genoud (Synaptics) wrote:
>>> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
>>> SDHCI controller. Document the snps,no-phy property to describe such
>>> configurations.
>>>
>>> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
>>> ---
>>>   .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>>>   1 file changed, 6 insertions(+)
>>>
>>
>> Ah, and one more thing: no user of this... what is the point of such
>> binding?
> Well, I have driver cooking in my U-Boot tree using it, but not on Linux.
> 
> So, would sending the binding and the dts using in (but no Linux code) 
> would be acceptable?

There is no DTS using it.

Best regards,
Krzysztof
