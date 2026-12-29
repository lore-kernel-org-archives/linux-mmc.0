Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512833;
	b=UrCXWaulCM2p/XrEikpTgx24UVIfXWSuAqMpHDic8Hb644CxSRQxjtTzXZkhhAeU6APx
	 N51gLSs8yiKc9j5y0eIrWZtDHJM3J1Uu9mshDSs5jkERrZSsIR10xRJl+OIqmArG70wjJ
	 e+Fkhv0sAauXTrwzmqX8FLZkcxPuhr/29zOhZhvnZWvWpZZjRiM8f3Zf6qXTCWyjPZskE
	 N3FSp+einNGb8ydiz3D7hymOo1w6griwlNTYN5tewqitP7f9g1ENhnm6YueFBCBcOumPh
	 vkekL1hFHGRtMGC2NfXWk13cbUQYQQrOs9BfVUZXU+rBsr6KumJAUOZaW+2Gd1+xPpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QBt0u9yYpxJHAaErntA94J0Pn1Q7iCfGjm5iRXYti3A=;
	b=u96pCA5X9l26RuR6DCujQtJmnJ7S8JGmPxrGryt6nNMmxRy9EVRAzNMSTwIzx/SrhEee
	 EgeOjTC71Do67yxIHMedzX+mX3wnk4A92Be2I1ral3Tkie/EqP8PVJ+FH6BL2qE1Sc2RU
	 nQqf/bcsvbLfkTEB8MqRF3H2Ds1UG/j/SQfzz7tfUqBlK8bO5PWzNYO4e6yJqgWfdJLos
	 W3lMaL1p5lZu/Uf4HrzsFSBlY2scHMkSxui+AjkToXIa2jT7usXVvetMCT3i48XGQTKgc
	 oOLiKPp6rEbkxg1rYq2o1juWdLfxVWKJl6ZagBHbIIiGhxP966tjImhs8vKk3tF58Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2Blw2yQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B3D606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 02:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2Blw2yQ
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8654be80da9so4395989a34.2
        for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 18:53:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512832; cv=none;
        d=google.com; s=arc-20260327;
        b=m5sJ7+sTaXyDE5QwZM2Sl4qbQrtF/YY+AWcqtwFxq+EPYOpuLVE53lj66llXS7HsDO
         r/Iylq/d9Q9YzkdiHFP2ztOKHNSxsQ9zsA6yeU26pZvyeB3DH2Q/cBfHjFV07WA96pkD
         ropKUQ8Oizx8AGO/IDwXkInSAUWDc3eEL1SvhnCRLjqAGiHHuXjcEkP1ok1/N5Tsu6Js
         Z2llMz6EuTAlcyeWDPMfvmWh2FdqTVCRCJBwphl6Tha3Y7A4XxZrCdwlXxJXoxch5Zo2
         7NctV97zXULAFONJi9cUyR6U5ukhjMb2NmhFPWYEZ7IyKBKOvQsYC9aFjAztqDAY6mt3
         +zKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QBt0u9yYpxJHAaErntA94J0Pn1Q7iCfGjm5iRXYti3A=;
        fh=KG5qxHst8YE11a7JkUk9+f5CjQoxlgHA6zzD1MdMF5A=;
        b=X1OOezDqyO6wl5QjfO7YKkWUmqlmLLzxlYy4F/LTjKibrEPLYICHsjFQg0r+QhDl32
         LkM/jlzvDyQ6SsYRcnVB/pdfkoyTugPeSWiC3FeVJucJBP94evCpzUOx7G0Hgb9M6yOR
         xs2Pt+8uPf+wNxFxLXr+PxQ/MlOW+eJHvYZH3wO40CdDCDe5gR2MQMXu9fAiz1ZhhKUH
         qKpkzQLczfMr8HhpLlHBw4Vr1NtKdbCZeE4Y1SXPJYgaSDwQog5YbSOwh1sYqYiiVqwK
         w9j6qlbqBYIuEk0nAPCDsonleIuvlM/CPJcw09xEvAgqYIhNjxkoX5uEz5Rew9LZ0sos
         mtSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512832; x=1799117632; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBt0u9yYpxJHAaErntA94J0Pn1Q7iCfGjm5iRXYti3A=;
        b=v2Blw2yQbCBlYLKCH/gFyfWfjIxM9yxkeFMuCyuTnd6XPnl+U7pb16XkQ+Y+M34Onu
         4KJM4qnd0xZKkhwUlvD5iXN36jxzU6wRjyI/2yrOYeHuFe7malGgVOVhlxQGWIaeh1Cy
         1OOC5SjNGpbU00DnxpmwpXX9r3yGTnENWphfs2t0P1UMW7rgOQ4Npuf2wHcGLMS/1nGr
         gRxl0V3k/We3+kiOYdZoP8+O96+o2oj8FSPG2JwLceb8bdWYLmZtrZwHkHT5Bpw/Pg8Q
         dXcftpeo+/QBgBsGMctIFPH5a+z2RM6q0vca0+DRPWbF0jF9xw8OnxLN88N+WJqe/v7t
         C6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512832; x=1799117632;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QBt0u9yYpxJHAaErntA94J0Pn1Q7iCfGjm5iRXYti3A=;
        b=CNmZ39Tbqo0pMnefQOyqPtizu/K3HQVYtFUAxtREnbs1WhdA3DLFAJid+DMlmJmTwS
         WTbyg3qkmS8v0LzLu4PRNlilAnlEPkJUYEv1oNBMP1J9T9e1sZAGlMbuTB4nFTWHRP7d
         aBJ0D0aRFAv1252tFEanU4Yh1Xom0rt+GANmdCW6CUZSpqAFSktj9yz/Ej9fEQ1t2FRZ
         bUq0hCOTP+9cyPRkx9uvNOWteTmKNvxsIjKpp/JOSPiKEKa9Sr2jXAt3gwwDBVS0ak/J
         8TQHzvtKsGq/rg/ueIGIs5yK2x6VKMRZ4q2KK1fzvoQ08bl5IbYyOBYo4+wD+FT6Niwg
         nvnA==
X-Forwarded-Encrypted: i=1; AL+hErHQ7hU1e6vYRJ43VmeDwDPzPL/PrqeP0TLE1ikWW2SGNblP3L8aVWLNR7seaSuNZEZR9LremKU5CbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbsl6n+qLMoJyKmDxYO4+b3XyTOnOMWxB3v011wemmVoR09YF6
	OnGetCFgJjBWcjP8inyruIJ/1MqrTiwZGWkn/C9tvvtV3LlS3WvTOr5JeY+AYJoXcYBjD1CiYo2
	ivaNFg11LRCaYgBR+Q5iGa9x5Gh3nIWs=
X-Gm-Gg: AZFdTZeXqaTcNTQrkwYpk2XtTDvY6lHxU9X3YnwebBCA+fddbddMk99/wX4pa0cy4l3
	mlzE+pxnJITdLAvVt4uqzhGVFLYZfjIpc4s5Uv4CRBivgsuU/J/vB86rdMTIA7IQx68AHxFtVfM
	J40KJbmCk57atLQ1+g9wx2djjVcPChxkEumOfN/zPh/3ntpbrC9WSZ6ItYkpgiCtLLT2t0/hS6x
	bbWM4HsG7BFGZrZlq2kb2YCvMgD6UbkK0cpIHgDIs22yxatmjjHLmrsnouzzxjPPNO60fzJyrrr
	h/GNDBX/YBvJgqN+enUZQvg8JNs+DLYnVK6j02NPmbIYDHFJgTZWtXw5D4L2gaiIEaUZZL4dGV/
	uxjrr4J1cjEZ8Ie9EOnCl57GAqYa/F8p5umjxB3TYyQHedQ0ADROzCoTPQcuzriEKf+wXHnJVmZ
	Z+8CnwCcNmcWtvx2pAihd7KiKXNminvU7tL4EmGT/1LfSni+2hyzJw
X-Received: by 2002:a05:6820:3107:b0:727:f320:2110 with SMTP id
 006d021491bc7-73ac45c5c7emr15731839eaf.16.1798512831729; Mon, 28 Dec 2026
 18:53:51 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228190555.323534-1-hmjm081106@gmail.com>
In-Reply-To: <20261228190555.323534-1-hmjm081106@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 29 Dec 2026 10:53:14 +0800
X-Gm-Features: Aa3M54rU7-XGTo-79T7AzE6tC3tff2gQSNRhKDj_2IzcF7pfPQvlfttASEsmxs8
Message-ID: <CABOQOSWFii3cgW1ej=vQ=2mv6U6+vmyqtLcM1BH+RKJ4fay_Gg@mail.gmail.com>
Subject: Re: [PATCH] memstick: bcm577x5: don't queue card detection during removal
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 03:07, Hezekiah Mogere Joseph Mayaka
<hmjm081106@gmail.com> wrote:
>
> When the BCM577x5 driver is being removed, it stops and cleans up the
> memory card reader while card detection interrupts are still enabled.
> This creates a problem because an interrupt can occur after the
> workqueue is flushed and schedule a new card-detection task. The driver
> may then free the host memory while that task is still waiting to run,
> causing it to access memory that has already been freed
> (use-after-free).
>
> The fix is to prevent new card-detection tasks from being scheduled once
> the host is marked as removing and wait for any running interrupt
> handler to finish before removing the host. This ensures all pending
> tasks are completed before the memory is freed.
Thanks for fixing this.
> Fixes: f414941f4393 ("memstick: Add Broadcom BCM57765/BCM57785 host driver")
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
> ---
>  drivers/memstick/host/bcm577x5_ms.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/memstick/host/bcm577x5_ms.c b/drivers/memstick/host/bcm577x5_ms.c
> index a08cabe2c9b8..1eab2af0325e 100644
> --- a/drivers/memstick/host/bcm577x5_ms.c
> +++ b/drivers/memstick/host/bcm577x5_ms.c
> @@ -290,7 +290,8 @@ static irqreturn_t bcm577x5_irq(int irq, void *data)
>                                 dev_info(&dev->pci_dev->dev, "Card inserted\n");
>                         else
>                                 dev_info(&dev->pci_dev->dev, "Card removed\n");
> -                       memstick_detect_change(dev->host);
> +                       if (!dev->host->removing)
> +                               memstick_detect_change(dev->host);
>                 }
>
>                 ret = IRQ_HANDLED;
> @@ -820,6 +821,7 @@ static void bcm577x5_remove(struct pci_dev *pdev)
>         debugfs_remove(dev->debugfs);
>
>         dev->host->removing = true;
> +       synchronize_irq(dev->irq);
>         memstick_remove_host(dev->host);
>
>         /* Cancel the work before interrupts are disabled */
> --
> 2.98.0
>

Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
