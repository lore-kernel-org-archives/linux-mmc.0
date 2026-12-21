Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858402;
	b=s6Fijb7GLdRDSLMk5l5JP6qEgaPeOPXYa7QyyxIt4KE0WD/k7LW3IY2EZNf41PuGAJHa
	 VvyoFObDRdR3AQHPx5f3B7O29TJQPyIA5rkdr4NKpMwWQIH2L0XRyMOrBGusIYA79i0vk
	 gWtIjj3S70Tgc5zptdkMNlF1dbld6M8QyZW/VdfARfp2OBpsPI8TI0javFT61SBhIswcl
	 IRP9ZeGF7GLlq+VyACSq3LP45WlPFamqK0ZmJRZZSRu+gSixagfR8wFIxpDCilUKH6JHn
	 5/UPwjq3g8NncA4dc7oYtGZvXoXw9dgQe/OyCIjKmkn1E/Jc7objZ+Kx5n61GDRHBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Thu82PIi54+qhnxrYGv8qMJaOxk2Z+rSd9l1sMd9Pw=;
	b=1pFTyDnvfQQqqIO73t1LOGzHe0RQbuF9ZOz65HR0wcT5Ai3glHW8xrsoVS1TyVd1sD5L
	 rw1BKH3dTbIKgr2rdezwT8lVjLxw5L7ugZCrN33YRgNkzJ30fUWSADRGtCOGLA+6H8Y99
	 r9Y+bXnG0L5JFiRJ+4qYlI08EFgfzpAFiO6RqgxDXZIq01NShUaLZHGCGX5tvNssbSprO
	 qgk8WF2/ZusB+HEBgBiHBWeyfYvwpdKn9w6btu6RYtQMsdCLVBhMoOPwLZegYx/mCjxut
	 A67s4awhtynuywsA5i9RWttLQnwS+GFPOZnLtpZa+Ff6PoA0KLBZdzgNaKEabAXQvWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szbdd2Pf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC976606A31A
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC976606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szbdd2Pf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2981995f8f.2
        for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858400; x=1798463200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Thu82PIi54+qhnxrYGv8qMJaOxk2Z+rSd9l1sMd9Pw=;
        b=szbdd2PfDUXvKFMGQa2eqEOCRyp7Q36hA5gwgsfMgMn+igPHd51BkiLT1ptYDVdlCW
         3+IhxRaTAzRIS0mfX1j/j+U0SNjSsjUR2zVSK3eF+OHbaldY7ks2BmarBwe++3BQn+EM
         QvbMLbH46DgIlf9VeQ13HBZQuvo+EwPg3tbevbNBuyCFYtsNQ54/QzoFanpzxdOeyPHf
         jGAiaNugvjABjwg66+TlLcVPPpJYF9PCdHUg8u0j0C6uggB1AcvhtPBIPxy63MkJ4KGO
         7Zxk5C2PkX4b0BL8uiQ8TUp8mwaaNFjxYRSd6y4fRrt2MOkuat/gs5kjW7PQOcLKlbxp
         mezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858400; x=1798463200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Thu82PIi54+qhnxrYGv8qMJaOxk2Z+rSd9l1sMd9Pw=;
        b=qGNxS1pJ4AAEWnu4s+8EIiOk9orK0C8zv6HRLvKO8hsU4BB2Ch1moCjbfPZsVACLFH
         m6a/gwMEJaNBpru7gmxQx9WOLtdZ6ZBlygroZCxWemP9tk9HOYe5c1qkO+jeevkZdLhb
         /AEpzsEaAswJBMa2/Yf4l+N3ui/MI9TBfz2NSWl5GqtK+rmTkZ4MA/URV+d9uQmuhCaU
         vZQFn8aZfTzouJNQxO5MEnV0yTf+4zwqu8x5bJqwTwZeHZfi0snxppffHh+CVP/k0Mx+
         g+Co2/p78E1k5ePTIyyx+Q8cipN+rg42OjNskFcktS6/j1SGjAdG0LC6P5sC3nMkaADX
         70pg==
X-Forwarded-Encrypted: i=1; AL+hErGZPAKzg8oFkGNbfqvPFMQGGVXG7odVxPR4PwOim7noonwq+p4DSRvnMnLQBbG8m29JYQeAlrc34Dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKbwQGixQyBH3TKe5Ocd8DbC3GYmtunswMaSc/QmhArdyGF6sL
	nfZAfWKvqd02/MyuL5BBangzsQrXqIa82akyzn4x70DCx0Mo3T7ODZ3/
X-Gm-Gg: AZFdTZe2Ko2K7A71gVfScLIODxIAV99nXP7nPFGiDAXe1FNpLsDwVHPaOWQlLyRNh2t
	M5jfDHPXk8DE0hxmOgtBkysRBmwG42HWLc3NTRHa6zDVTw7g8jc0g1N058YCQCrkWjJi8Bcr6Jp
	Uyli+64w+ew8FMxdOr3hkYwDdkOKIMY1GmLsutundLXrfOS6C62sFS4BgjgkewN52JJyoiCUI+I
	Af4RMxQ3EN9OwMARzRVqV1+OW55EAOpzqg7ChTT7eu5fDuZUgGsiNygo4rJX9Dcmo2oFmL4cgn3
	FBNtwbKCrs82yY+M7E7PWnHRQV1qX1cleOc4YPOW0F9AgFYOFmTsXCncfrOITBzs9Tsld7Vm1ZJ
	rEZ89MnOj5LJJVhff2l7O89zKE/+SNp1YHlQkaEn7vkHNB9lXc4V9pWksPpnzvwCZvXV8NzNEN0
	EP4tfvXsGF2cEtmHNkO/tnwnJfSrAoctfnjaJoPFHX444lBfD2eM7mOwqx280sF12zdbMyadgpE
	OY/L2lYPY+wIF6zcDwlAYSsqvwEIwkaVmksk2UPbTxu0OdfJDtckrR0CSlKx5XFH7/6xYOR/KGi
	5XvVWDHSzELcvFO/1wArA2516a2pq1D2n55Wbx1UmWdji+GqBTtyk+FLottZYQ==
X-Received: by 2002:a05:600c:3b86:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdc422cadfmr37264425e9.31.1797858400052;
        Mon, 21 Dec 2026 05:06:40 -0800 (PST)
Received: from [192.168.1.10] ([95.43.220.235])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm10278555e9.1.2026.12.21.05.06.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:06:39 -0800 (PST)
Message-ID: <3e758368-87d6-4afa-9f70-48f602ded88f@gmail.com>
Date: Mon, 21 Dec 2026 15:06:37 +0200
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
Subject: Re: [PATCH] mmc: core: Skip power class compare in
 mmc_compare_ext_csds() for EXT_CSD rev < 4
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Mark Brown <broonie@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mmc@vger.kernel.org,
 stable@vger.kernel.org
References: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>
 <2026122125-aftermath-rummage-9de8@gregkh>
Content-Language: en-GB
From: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
In-Reply-To: <2026122125-aftermath-rummage-9de8@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 21.12.26 г. 12:43 ч., Greg Kroah-Hartman wrote:
> On Sun, Dec 20, 2026 at 12:09:58PM +0200, Ivaylo Dimitrov wrote:
>> mmc_decode_ext_csd() saves the raw power class values into card->ext_csd
>> only for EXT_CSD revision >= 4, so on older cards (e.g. the MMC 4.3 /
>> EXT_CSD rev 3 eMMC in the Nokia N900) the raw_pwr_cl_* fields are left
>> zeroed. mmc_compare_ext_csds() nevertheless compares those fields
>> unconditionally against the raw EXT_CSD bytes re-read after a bus width
>> switch. Such cards do report non-zero power classes (the N900 eMMC has
>> PWR_CL_26_360/PWR_CL_52_360 = 0x02 and PWR_CL_26_195/PWR_CL_52_195 =
>> 0x06), so the comparison always fails and mmc_select_bus_width() gives
>> up on 8-bit and 4-bit, leaving the card in 1-bit mode:
>>
>>    mmc1: switch to bus width 8 failed
>>    mmc1: switch to bus width 4 failed
>>
>> Skip the power class comparisons for cards with EXT_CSD revision < 4,
>> as those fields have not been decoded anyway.
>>
>> Tested on Nokia N900 (RX-51): internal eMMC now negotiates bus width 8.
>>
>> Fixes: 60443712195b ("mmc: core: Fix select power class after resume")
>> Cc: stable@vger.kernel.org
>> Link: https://pastebin.com/QZy6eULR
> 
> Please don't link to unknown things that can change at any point in time.

Shall I re-send with Link: dropped?
