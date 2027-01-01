Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765183;
	b=eJfZc1IjbsGK7kgmnOqMJEjQ3ptXBDRSH0jJBmN5WxWheunOG0eoVSDIpAXt6InhrVjC
	 KiD9UxKyQHo/SR6S0H9FFpumuR2aCLai7FqLhf17nBdrog5rkfqXwBFV7pzlHP/mK2rY2
	 mkPYSAbwr26OKPzZDiUzGiigNMwGxSCF769iackQ3iEg/cOro3pNmsvSQHzCBwfo2nSXe
	 buKw6UeILryNvNASZv0offPiCcjOsoljAawkvop4E+A4lxp/7owWc4JlDW7RpzE2R07J4
	 Kt8HNiM+3LpuFq2cjRfGJRvN/UCFrZHMbHxkzy02jE6SGhMIfr39R5XuQHj6KYfXVFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
	b=4Z0rS30v67l8lDJlpeiucE/MXv8vrT7rwZMQq463E9/bk3UhS6u4dTluGp2Y9o/nhIRD
	 JwvAxtSh4OVB3YPIMDpYGboB17yB+RbLUlRfNYcVa/ztioOy9HKf6WJrM/6zJY4tbcBRR
	 zAkFGLEpFjE47hU0z1Fvq5URWhVJ+YnYxArf4AznTinURStPdC6hT4cDuRdUb5ctbwiEQ
	 s0xP2H65KEPknqva29jOY3yiYvCQqOwTLk799r7muwFuT9vsucb141XLPArjaG0QPW/hK
	 ZBNWCDREFOjGi8jGEDOoWDMPkFOV5/EJ2D4Ai5m3Gogx/DZmjLmZKoTVtrKlBMeuL0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoXw5tkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186A1606A683
	for <linux-mmc@vger.kernel.org>; Fri,  1 Jan 2027 00:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186A1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoXw5tkP
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86649c37069so5881249a34.3
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 16:59:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798765182; cv=none;
        d=google.com; s=arc-20260327;
        b=iFoIfl5yEGgWWDjVrKghmRD1OpaGjQet17bp0YZdSfuAz8zY05Yr6NBTPvLakQWEIJ
         zXLnIzLy66yshJ1Fq/CKimW02n58zeE9qBhvulUEtEn4O4IYiWXMHfZHkHcS1rSp3y+x
         0dh42N8KNuZ9cfYmY+uh4TAkmK2ntrPwa80L33H0GJDcSnW/ULcs9HeiSy3nZLUO3lX5
         MDwsXXn+G7xTbCGavFZLRBCGqmdJTV9SIf4abwJqS5Q03PnWQW+l0ferNyNWQEtEpRog
         QJMswNzYCfLAgPpaGuSZKDfkdAbUXvBiDJ+GynTzmUXcIlWEjevldl9CBrJYULaflNbZ
         TmNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        fh=pZlbeyCkSRtc6wuU8UaNwKRY6lhZfQTlN5/d6wFow3s=;
        b=PqTW3X9Sn1cvuW+A+XNeibuvpUBwydfpSugSmR4fY29FF+ACIoNSeSPjpEisbPycZF
         WcKqwFF+HihGBvpDYNc6S3fz1qXGTs/IvNtXVpBF8vmO+VgbGOSY6X7knRUY9LaiwzjC
         rUbmiXZPaXDbQBGfvZekw1cmC5x0vz9LRC2kpX1MY3HgiMvGeBEaywx7ea+7UPfgIU1v
         /XN7gDjA3lzErH05+L7JS2Xxs7qYgBsfaotP8VlU0OllJWpZv+5pnMXwqNBJwgvpcm0J
         mkXP9vlrsHr1BGyHFXenL6inb4pnUp+76IaqpzZXmq5VkU/oq0ocofs//c6xSP2AdRIO
         zRtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765182; x=1799369982; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=XoXw5tkPn6WXuF4ebckB+xecZGuuYPE63q2YWYzI25B5Lj7/Y/gkVpaUe4G8r0NYCy
         y+SPrMCQP7qi+N6GsMP24iag5dYqcSL9GxyI1QFj5Oy2ITgcIQWuwjQD79OcF4edqYtT
         cBApEHJyZLnugGLgXWN8ZE2WAo5eoU9AErUY/ua/jUzRwlKYOzo1eLSMRdBxlxUnpRIM
         2I5Fjj8UEBfMHSTfn55a5vRYkGXhDrO8SCV0qsB6tXKCOJHdPd4fSJanc/yrKOVP+Smv
         F0zUYkcBLghD63ozc38xa/WjPS6tomQOe+c48dMbUlvsyKSHZUfDbOIrS5/YPH5XCLbT
         XtYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765182; x=1799369982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=krJwXs+P69j3R2ppEyUHeQD0RwziKEmQy7cm3qLlYILwsVxBMNLUipFwEyZB0VDfnu
         XaQqg1agnyEbIvF7S+l2wSZVAbKJ2ai0SD2X2CMfPyE8RzkVVg+DGKHWixzH7qLPApPp
         Ejf6/ZyhRnF8rsT+y3GyozjDYHyhQLYyPEeIUsEK1h14tJIN6T3eEGc9khkjG+tpuk7a
         8lYTzsSuz6ZoqWI6wPRTid+CxsfiTBJlSYQiJm3sDitYx8K9k958tF9gBW4QVDr6GbCg
         qaGp3QnWjkXF2aSV8xmv3V48axoGYVj5XwJRoCxLpHXOA1V8nBNcZ7LvCzRDMlghG6qY
         fQjg==
X-Forwarded-Encrypted: i=1; AL+hErHeC9RuHd4ZFbG7tiUQc0aA1V9b84Zx8yr9rYpnsOtwaTaFz44k5alZVfBvU+SABeTGR4gVyz/THCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9cRmLd/24ddQor4Da4w42UkW0AO/mZixfg3NSnalN7GH2KKDT
	DwxTEc6thuT6jXMv1FPwfTucYRTFTXSwxYu5oKb0MPQYM143FwIe8JYhMHJGsZq5vJzeTaPHHml
	Q8fpzDoPCe05uBzoqhByJayvaXn4gXg5AldIz
X-Gm-Gg: AZFdTZfo1qcmgBLpO/wl5YSk4kudRPtfsoaNcnobjgsMV6TlyTXqd2hYQPhimHgoPeF
	u/re3vkKkWzk1U2MM0OgKKhq0UpSiPxFokF4bpzd8n+l49i8qs4HBqYLaywdrj/ynnVqRRniN2O
	81n3NhIWD2hboyKKO2mwoCwVDECh5GVGMqb5LihZvBiWeioaMN7NShiYwwE3a5f4ybKODz0fwGA
	1AF5JutFmqc/dR7nffmevZNVpJAa3v9OI8lFfDmW1NuN1dgnzhvHaCfouahu+X/0pFDCPfQRR37
	HG5N7V2pjvKlPnaBFqn6EKj31VdPMEBtfd+guY1mIiD/gRGvk0pQxXLz7weYwnwAzNMpsadR7sE
	GzIiePtR+Egz4ZNZcxHB1tRHC1afxlKShsitET+yYqeu/QJIHahSd/UlY
X-Received: by 2002:a05:6830:4129:b0:866:5cc3:3b96 with SMTP id
 46e09a7af769-86683ee540emr25939749a34.2.1798765182072; Thu, 31 Dec 2026
 16:59:42 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
 <20261228171740.1393396-1-leow149@lucidmail.xyz> <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
 <20270101005104.2984094-1-leow149@lucidmail.xyz>
In-Reply-To: <20270101005104.2984094-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 17:59:07 -0700
X-Gm-Features: Aa3M54qPSupoUKpMHzj514_4mq0pFsn1CcrGZ_L2axrGMnA8OxTPC5dijkfaO_Y
Message-ID: <CAKNLDZO8ZdOCGAeWzRGE5xF4HNuCE=WKGWNGPOR7ga7wi6bk8A@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

Glad to help!

Happy New Year!
