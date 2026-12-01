Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115240;
	b=4Ks8A/t9rdcfKoB+lR2liKZz9eQ/j9ZEImjfaTZkKQWgZsoSK6wpD9HSGu0Vh0PWdP7A
	 cljTxG4EIjDnIOlsav3Xo04sh4JZdQ27enqHlLGKlBrtsr9TCI8GMTJmbSsmWh2EYb4ic
	 byuLlFQ7FiPQcpKfNhyWtG7XC7i57vPGCL6ZWzGOEYB/sEGNciXdaZblUoJNAmTvl59L9
	 vUhIgKp1/SFf2WToUziUf5f4f3BwSY2+ZA01bDVaj7CCXqZu7mgG6xXkHHksktAMZI2v+
	 QudPKgY5r0sESESHPvObuOXiF+p4bAyMG8kACW4yc5FtgpXYNxpAJGUo9ZxqBy4BNBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
	b=aOOxXTzsyQszFhRap8TWYRTT32BkLll9k2bvI7AeFgvP977zlyR1bJ1e3CCADu956Tdd
	 UyDpbnRyRcPxg1/be6/eTfYmewARknMZRPsm2Pm7yZ2Hp5WtYxamnQSGZWIuXFtbbgbIb
	 ihy3YJxGw5koy2XuuNgyw7o2OiWTTVEdMgwyFBXWyzdmax276rofqX1G5VEBOSVTXIE8M
	 qGxzycETppX7wCaYRm9ZIxn+5KlwaVDADNcjF5oM8tyA/iJ9uzSMAxkN1weKvz/V74VUl
	 iQdc1P9vO/RyMUrDx+rylgtPHlrCtpvPIuOTac1rCapTdVz38oyEvCpQTrqUPZHjEXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E5C606A327
	for <linux-mmc@vger.kernel.org>; Tue,  1 Dec 2026 08:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E5C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=wNKidoCB
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5786e099cso11524432c88.0
        for <linux-mmc@vger.kernel.org>; Tue, 01 Dec 2026 00:53:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115238; cv=none;
        d=google.com; s=arc-20260327;
        b=ZaImokl6SZrVXm0qjIZ/LG9b0h0JgLUGGDS4Ga/rJDD+xGmhWXakEUjrwiUYERjvIL
         ph70XOcbj6TB7nLb4NP2ixcMPvoJy+8V/6bqQ9D+S0qbOeZDkmAW2jZ5UHqI8AFRlZYH
         ePU0A0bvgph7oXzXL1BQfz4Pu6pkcN/1Gh87jXAQRnTNg5QGOxvQf+iN0mz1oJs58Fjw
         xYB4iaHi705orY5R8rXRXez6fttkceY4W5oGq5zfSyDf9qf5ZMCu2f7yak0A7YL/A9Xg
         PsEuXR3JTZlsP3WeN7K44aQnMlJsg8lwtBL0cSVO9gGvtBuPWzrDEVPtD2Ofkghay0V0
         VWlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        fh=Ih8DNzKnF4Mb7PLAmsQ4PgN8uDwlSOIx2SIEHAqWwGY=;
        b=X5UqE1IsIx+uv9hUBzLnYuaWGTwEb6+JxVAg3qNTyVKblfAod9UbMbA6kWU+GhiiI9
         VHg6ie9+rcPSS1+SSEn+Lo0MKJzaf01ce+13LpIstHFXbM1j2rVM05JgVMz2ZVPmWevb
         +6Se9+LDFP9zwwXATjOOQzm1HHbs/Fhba0Ftro+K/22eqtm003IZATLy+N8mzYYyRAlU
         oBDTEl+7tMKxnr9JCMFZdxwuorm7KnanxnkqjAap4iGc3El6vnf6SotMaGDeZz98QJQB
         tOEp3Dysdul/YxIlCy/p83kbKTVloUFXdcnyxBE4c0R9UiU7PvQ+qvEw5Y0enayhncMd
         BtHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796115238; x=1796720038; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=wNKidoCB3T1m44m24yxUtRQerrMgLO1Ziy9HjxZ2BNIe1vDu2WxtWZk+6c14mIENhW
         lti+L1OIbfpql0GVJV2IAB6zVCfxFPf/GakjAp2y5Yys2FX6hPbdFSAstW/MikMHZhv/
         fodEdXsnjALGMEWIDLXN3qBcKZ0qYCQS4DtRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115238; x=1796720038;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wS+BC7wjU0FRrbAS3QLrxn+c+KjxiWE0LZT7lYQLjTc=;
        b=Rqcpacc8kCU+qPiTqQ49XRAvUxqBX4GFUqUUim2GduKHsvf+sja22tXO+y3iXhn/L+
         JYuz6Z6If8JyVcZCcqT+ldZruB3EGeSMC0fskRBx5jg0xeXFCT32u/dreMgvqy9evRlK
         63YpTUldiiYFdFS9Z8cjSugm/hXAjIFcfEW+lV9or2nKsKFWAnXm3qzpBC5Q+5kS1dyz
         kAywJ+C2WyjXUf6ZdQxGGtSbnFjU5xUg2Phk/Hi7o1IlWmVkY2YC+lZsqFpyGKh72SbV
         0u06lTU4OortTDkiE11P5vVysLSZcPtaiE0rCCSH9zRS4awX667Y4/Q2iRyD6F5oxo16
         wgdA==
X-Forwarded-Encrypted: i=1; AL+hErFx/K+CM00ZGmIWv8fzVxLj0WAgrrTW+4oyYKYgZrQx0epTpZQZJfNnpf7zksfvyStGYyV/deaiCkk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VRHdj4nBnkqJlYk5vBj9o3jUT9A1jjtKfwJ4zlf0eUXrTy3bW
	aIr0LFxEq6oRC6lDS7NzT4wG8up3OF5GebEDvv79gOD+8ucd+it1/Q3ZxKLx8NTCnqRbf/dnjLA
	g3p3HKDPhGFivJUUvNG2L0rM1MWxRhgkhmczJJ4ix77kXhT/XNmPNRHo=
X-Gm-Gg: AZFdTZcndL10PO5B8jJXgr4OqUj5+t+zDKHz2zA+zqtXSTk6eKDiwyiu6mCbJdsSdVH
	phYDYCNF6OJOg5VwVYHkSvDFyTT6sPrumDODgz1+EWuvVd2I1T+K/OZDOk5UIFuVEzFxo61MVj4
	xl5ktXxJPnBfC9QYHOuGx4odFcD6hKFCJ5dt8rJMo2A6UodflRi5KO2pcoRhmjmuaay59bmOWRt
	Ngqb4vmJSAZCXQspGyy2hKt9fzTDFpmHpCUSdO7wsfwv+bnTp3VB0MNypnyPm0QC+7ec41CG4BN
	Nf85HAjkNDFxEGekiuufUX/XyyY8+mtrqctsYmemZy1X6YJMfN9Wf9KwDcrl5Gqom5wsaAb5VeI
	iNCfAezx4JKGncbdnxSaWqHaEvRfOLjz5cC/YSCTqVLJvErwyFJO00onN7RBUwl0w9TfPqQ==
X-Received: by 2002:a05:701b:2514:b0:16a:c6f2:60c2 with SMTP id
 a92af1059eb24-1b55689fcb2mr34337828c88.12.1796115238463; Tue, 01 Dec 2026
 00:53:58 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-1-arthur@aheymans.xyz>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 1 Dec 2026 17:53:46 +0900
X-Gm-Features: Aa3M54qj9WuLOCmFFsIdh5Tei_yrCt5TfCHVbPec57e-lZmtnz3natJFGA79rvI
Message-ID: <CAFr9PXnVmLcbj3LS0L5aOOMZ=JQT24Vg6ik1_nuUyjpW9uih7g@mail.gmail.com>
Subject: Re: [PATCH wireless-next 00/10] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Arthur,

On Fri, 20 Nov 2026 at 02:50, Arthur Heymans <arthur@aheymans.xyz> wrote:
>
> The XRadio XR819 is a 2.4 GHz 802.11b/g/n SDIO chip found on Allwinner
> boards such as the Orange Pi Zero. XRadio likely bought the IP from
> ST-Ericsson: the XR819's host interface is based on the WSM interface
> of the CW1x60, and it reports the CW1x60 hardware revision. This series
> therefore adds it to cw1200 rather than adding a new driver.

Glad someone finally did this. Is it good+complete enough that I can
archive the out-of-tree driver I've been looking after for way too
long?
https://github.com/fifteenhex/xradio

Thanks,

Daniel
