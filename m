Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221959;
	b=GgGc1xF1a4s1yivBdete2KXdO3KGlMoTWOHzkHameoUug0h6yJS6ldUOQ3zVz28cwhtb
	 LSaslseaPLpIW2eLiyC9Dhr+Jd+i6jP6agVKcCJKFj5dsv4+Rx6J3qiDM9Oxb6yyByhl7
	 i1ycTRD1RsNR7BsL05EcIK5u87PGoM6B29jWgZs4ckqWHne4PR8QzkFW0CxxZqeVwej2Y
	 etVhtSdYvwHSqD3C0Ds7RsPI8TTdemuuxBG8Py8cvwnuzbM7BeXRIw/Tn0VzY3ZiIy70e
	 swsFSB5PkjEYagIdudUGwuB/mqjnbwgH/I6KY9kImjFNmYQ1Zo5Wma/31qK137LTKNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:Cc:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
	b=e3VxxZtvG6SXRj9tn6YgsGcN+3GbkBVZ9oDyp1Nj3iYrckVczQBUvM9tRWt28qEswzHQ
	 tq2f6RzgHVzHHPcZYevCn3wEj19tUO0ZP5rMY3s6JjDZwEaO4UCD0uOCChv/qQ8Xlka7w
	 ZodOIC4B5srmwD2+25bZTa9RM/PzLmVNHAQUeOE7XbURupts1Jfypd/+MSmufw7CrPifp
	 OO2BWwVNg407XKloDozJOrjpjFhBc0yDM/xk9L5XJeKMwe+458aUvrqhlF2Piq33X91JY
	 DSqO+EJRp2DrCoOFhOKkVnqLW8xWUWm+62BvpGXlTy7xNU7vTauP53AjxzB8dMpYeQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0waE+Jsv;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D8F606A321
	for <linux-mmc@vger.kernel.org>; Fri, 25 Dec 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D8F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0waE+Jsv
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso7626969eec.1
        for <linux-mmc@vger.kernel.org>; Fri, 25 Dec 2026 10:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221958; x=1798826758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=0waE+JsvnYyPXCusL2Nfovz8Rp8OfuEthaYqGLLGl75mhQneJ81CVvjlYuWLGs/fgn
         R2NOOfopMCqC6c9AseNCnYDhTErl1lhN0Xvtotsnc6tmsHmI0FcRL1yJRSy6VHyXY7X0
         iyHPx1dsmSUN98YdImqcDzVl726+2qnVVbefIQ4ImITv2DxUnckvIlQ5eEuFgQGr8262
         3P+CQOTE6PbnZUR8m3iBik/jkvhVEpbmS659o+qwDyIlT0DPiko5da7R+h4XATQK3UYp
         yZRybyn98F1Y41rU99npMm2KkaKSzpUcwRmstzFb8MjAsfIYJjlflOq8k4XdcX9JmxB4
         j1Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221958; x=1798826758;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=H5px4bDRL2iOMZvOF7haLuvo9Af88LUKW2ha/jP//uC87MSRhDKiBOFUuEA3ynLQ5z
         wsKF9LcejEntCZFfDUiKfMH6M7LLiX0Si7a5m3UtUb7kldASJ14yVx1c8qmGfbzXLD7C
         fsTRtx5PYBew10Eo04fbJMpJLrzWpOdfTonWwFe4CLChEOjASqv69VI7ocHiECfM6xqn
         gDqJCSGNe0Q7uqUu5PNCZOOrVziYkmeUf9RipYGGiGTjn30aQOXPWC9K6VXBasluAJuR
         TT2OCMbs318yOayWnG8ZmM85OM1JOzI2qRarIbtWWZ8vmkUzepbTY8scEuXrAwyQC440
         2/vQ==
X-Forwarded-Encrypted: i=1; AL+hErFyA7Li20NEl/td3QuYAZIP4JRFTppOiziFR0JfIycx8PiCuAKhQBUzuPKeu4RFW7w7fcTjyJS+Y3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyKcRGzGU+ja6hL7jL6KVoMqIA8CDT/a1IrkWM5TG5rvcUhcCS
	MPwdF4BURGYPhjKL5R8iivFhDR0V4dDRdfTX/dq3ig35ImXkVEx1eiUi
X-Gm-Gg: AZFdTZeYU3VvPsCXkynSUiD1XkO3XCmyOYBbzePgV4P7SALlwxT8E2uQKg8uQv1PctD
	y0FJ16iEGOJnOHYcBBKJNdTvZckEdbb1L/nHtzI4fr1DhmuKsvJe3RZvEohLIXP3yGSMcUdTM3d
	yJDojxpVq3fczsQIaI4gFPAOszgHwUCQfTnO9rDeLGhlQvurA4wutD5d9NrfBJIUpYEhpMuAaIQ
	2GGgmdCGrz4wyLaTgLAIR9hp6KN7B67q31wIDRplaZN8B6L/gMpKz3reX8G1Bl6njaxL+BfvW2J
	Y5jngAg4HoYPzDjthIS/SDI3GcKuj2KOQgYSgMSmCE402Vc50WSFHgHKqxX3CuJLBQQVUZYbro6
	QWtxSQ9qzcg9kuYEuqC3FLe6Hp9p3egbg1zp2lUoXHzDGlYdUBmiMM3QhPz/xqSRI7ukcslxo/t
	Lo0Oez1hC55hADCrDX03DbM52QaydGbQA0eDZ/w077BvHLs5/OeW4L9NA/74LadOV1g3jD8LX5t
	UOMSAVBZDzgot6rYfM2nfN0nmFzGRpmGk1eBnVQbLH5M9EPSqRVsx9NJF7pOH3Ngsfpc+raxF9+
	s1ZFjt78sqTSTaMD6k78iMhEGdZ/b2QwZf7VU5XwQpXETqOcSXMTvR9nv2ha9X4Kvn/Tulcl2gT
	PfRVRAJjQs7FE6qlKPAqzHkKz+kySwe+HJyfK8FQmJn0W712M7mSJsnRNFkNeG3b+W1KGBe91R1
	PmED0TlDsK2jJPsXDi9gx6wfzb2NcCJOUi9CYii0JZdL6wOfy1fTWEEIOn1WJ1qTRxogX+Xw==
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr18621296eec.3.1798221957555;
        Fri, 25 Dec 2026 10:05:57 -0800 (PST)
Received: from ?IPV6:2409:40c1:1020:42c:322d:3b66:765f:8445? ([2409:40c1:1020:42c:322d:3b66:765f:8445])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm59981802eec.4.2026.12.25.10.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 10:05:56 -0800 (PST)
Message-ID: <a733c8d5-408e-4502-966c-1046bfaf3f49@gmail.com>
Date: Fri, 25 Dec 2026 23:35:52 +0530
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
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add BCM43756 SDIO support
To: linux-wireless@vger.kernel.org
References: <20261220171539.53547-1-surajsonawane0215@gmail.com>
 <sashiko-outbox-280565@kernel.org>
Content-Language: en-US
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
 Ulf Hansson <ulfh@kernel.org>, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-mmc@vger.kernel.org,
 Suraj Sonawane <surajsonawane0215@gmail.com>, sashiko-reviews@lists.linux.dev
From: Suraj Sonawane <surajsonawane0215@gmail.com>
In-Reply-To: <sashiko-outbox-280565@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 20/12/26 23:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] wifi: brcmfmac: missing 256B F2 blocksize for BCM43756 in
>    brcmf_sdiod_probe()
> --
> 
> commit 203334500e273acedac3ec75afaf16aa11e78c18
> Author: Suraj Sonawane <surajsonawane0215@gmail.com>
> 
> wifi: brcmfmac: add BCM43756 SDIO support
> 
> This commit adds SDIO support for the Broadcom BCM43756 wireless chip by
> registering its chip and SDIO device IDs, firmware mapping, and chip
> quirks alongside the BCM43751/BCM43752 family.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> index 72dd43b6fe44d..fdbdcbc838535 100644
>> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
> 
> [ ... ]
> 
>> @@ -4292,6 +4295,7 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
>>   		switch (sdiod->func1->device) {
>>   		case SDIO_DEVICE_ID_BROADCOM_43751:
>>   		case SDIO_DEVICE_ID_BROADCOM_43752:
>> +		case SDIO_DEVICE_ID_BROADCOM_43756:
>>   		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
>>   			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
>>   				  CY_4373_F2_WATERMARK);
> 
> [Severity: Medium]
> Should SDIO_DEVICE_ID_BROADCOM_43756 also be added to the 256-byte
> SDIO_4373_FUNC2_BLOCKSIZE case in brcmf_sdiod_probe()?
> 
> This hunk sets the 256-byte CY_4373_F2_WATERMARK for BCM43756, matching
> BCM43752 and CYW4373.  However, brcmf_sdiod_probe() leaves f2_blksz at
> SDIO_FUNC2_BLOCKSIZE (512 bytes), which brcmf_sdio_probe() propagates into
> bus->blocksize and bus->roundup.
> 
> On the sibling BCM43752, this same 512-byte blocksize versus 256-byte
> watermark mismatch caused CMD53 scatter-gather block write failures (-84)
> and halted SDIO backplane access under sustained SDR104 TX load, fixed in
> 29ab31f3f271 ("wifi: brcmfmac: set F2 blocksize to 256 for BCM43752").
> 
Hi Arend,

Sashiko pointed out that BCM43752 uses a 256 byte F2 block size in
brcmf_sdiod_probe(), and my patch doesn't set it for BCM43756.

Since 43756 is a sibling of 43752 and already uses the same F2
watermark, I'd like to add it there too for consistency. I tested it
on my board (AP6276S over SDIO) and Wi-Fi works fine with it, no SDIO
errors.

If that's okay with you, I'll add it and send v2.

Best Regards,
Suraj Sonawane

