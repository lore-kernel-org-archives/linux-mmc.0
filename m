Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633780;
	b=OVW6wHc++gHzllyhVSJTVkTmf+qXkREarreg+japg5alQR3pT5szajiU/JSBdb0EyGtm
	 Lgd4ioPo3Sncx3GDrK8p/5M0I92nfBpd+womfLF/WtP330RDFEp2ExtQGMhGzUUFQuJ8o
	 L5/wBoWspukxrKg6VCazZx3fJAnpHII7Gco+AmYIllzdtDFomu3qqYYT2INkA72zpqBLj
	 sBXYxt1Bpdh3uNP4xO+SnEAVlPsCyV6XeCqCFGBhDJ8xu0/F30DYMOQ+OewQd+wqcN9l6
	 NJhgPs6OyOvgebUHLvg4qm95NQjEoNVpXFZhKJYWdWSCwo+uGYFNGMo0SxO1jS69HhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633780;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LeEMoj+UWg2z30OuCqiT8NcJ8jEWBjk1+M2PJckGy/I=;
	b=X+w/4Zmc6DQW2bHvAQgsO5j3Vmj92Vlz7seWQpTQXDuvisCAa1/g0IfxI7YeWGG7LF2l
	 1iyMAmWFdeRz6K6Ryzr7XBPL/43iBDkDk/GhhkFvbyKmDwZ9+XxDFqEsNUspFdNXDBXwg
	 JVAfoCJAh/02HrXmt49pqE4uX4157iUmrJqaPwg9lWROqFAGSGw4iNGwxpyKjOoHyWPZP
	 PpUnsM/QkoijJumPoqcaGiZhNlEStc2UaEDKO9wFtvaEpMEV+0eOCxw8aoI7JxvL0ULlk
	 cyGt+Yy1IHAKTLCDOXzU8+mq5AoXPX6urfUEUCob4CKJXsm37vcIfO4LjMBZSoInGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V1kWLQCr;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C19606A321
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C19606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V1kWLQCr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A88D31A19B6
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7CDDC602E2;
	Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 90F8011EA1531;
	Mon, 07 Dec 2026 09:56:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796633776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LeEMoj+UWg2z30OuCqiT8NcJ8jEWBjk1+M2PJckGy/I=;
	b=V1kWLQCrXVHEOlJIs2sRHgpd14tRVusXP/AKPhx3PZtCqdQpNjS3yi0PN7pABkn1TS9pPu
	wcq/AbTU5abI1uaFO3sJgrSIhBln0pAwlBk1wiHtH+eE4LaYt3wyOdokaJ0FP9IzoSPdYC
	jWXp9sbnC8Y4ektH/GOf+YUduqlXz5GXj2o7HsPnNlU7RVEWqXmA/m7Dujsi0cHe3XWi2W
	V4iBaulYNa7Vm6ANTEoZ0D+H2OxYwH9jOi2E9FVRAMzfKGCSAYqnstM9tmIVowMsyCWiRU
	SPTy7MCWSvhLDlhwAqypRa4JlugkstkY6y1Y6hAQfPxk7/slLuN9q4VTE4pb/A==
Message-ID: <27677433-4423-4cb8-a21a-98dfe57e05b2@bootlin.com>
Date: Mon, 7 Dec 2026 09:56:13 +0100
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
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jisheng Zhang <jszhang@kernel.org>,
 Terry Zhou <terryzhou05@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
 <179661742416.531324.12085542099772852530.b4-reply@b4>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@bootlin.com>
Organization: Bootlin
In-Reply-To: <179661742416.531324.12085542099772852530.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Le 07/12/2026 à 05:23, Krzysztof Kozlowski a écrit :
> On 2026-12-04 11:42 +0100, Richard Genoud (Synaptics) wrote:
>> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
>> SDHCI controller. Document the snps,no-phy property to describe such
>> configurations.
>>
>> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
>> ---
>>   .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
> 
> Ah, and one more thing: no user of this... what is the point of such
> binding?
Well, I have driver cooking in my U-Boot tree using it, but not on Linux.

So, would sending the binding and the dts using in (but no Linux code) 
would be acceptable?

Regards,
Richard

> 
> Best regards,
> Krzysztof
> 
