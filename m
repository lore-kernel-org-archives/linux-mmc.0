Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798475716;
	b=cHjAUz0k0e5iESbOJi/B/IoKTCwdUH9bNqzF0W4z+YHUOZEMpuU9wrW/hS0wGszkoJ9u
	 TLoWCyAaLI9R1/jb8fDadp5HHruLIcNGOe8R8d+AM9iMdBD0jrGRz0i6HMJ1DxjI5BFwW
	 ggzpbN9sNj0yMZps2UW4pOPConmFj1uhOqN8H2LEGwbNCJy0wSXH/tS4mM2ONFPJaRsJm
	 HEZf3c2tI/uXbO3LdKvM9+ItpJs+s8aKa63P664Wb9zfcvRGKUT2JONm+ZxMA48E8E6oV
	 qWw6VZ2tJwQckJMkxUKy350ZC8sbz/b9pzbIL/AO19cdreTbwjjxxwsRdMZoSbhMYhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
	b=Ts2TQFClHSvWyc//xwaYUDChsy6z4B39bSdB4AdYoJAnh7ktlwNmpg9MKRTZ6p+gYebg
	 JXCxNfkMIKXvnQRBwtnWMbsLwPWTzUtQIpxF0+pTQn8OrK9JtpSw18Od4BAn1TIm1qS6A
	 8NLInuenokwMb+dDISd4KZhLVi7AE5gOwmN+8cpOWSCHw6z6TAT4B7ioiseDzHk7FBfWD
	 Fci5M0Wpt6n9H5oz4oXmLsbh//4ka6tEEpF1dtgMsBhL4wWvmZn3VwUA4JFVBY7wfJk02
	 VpHu5OmkEjQ60cB7ikm5McyKRGo5VoZfz6A2wF9PvoIgG+QYwWyl+uWiApT38Neejjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYw60MA+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE13606A683
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 16:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCE13606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYw60MA+
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865e37abe77so3727629a34.2
        for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 08:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798475715; cv=none;
        d=google.com; s=arc-20260327;
        b=JfXc3W3OtpumbmW1o+LAvdlt4IRPQJ0evTkyaAjdsfFQzKXV4zylbhEe+sCCe+UeCU
         Pkct8lESiV15QumvOzHHtQUC0SPesfWZNK2WOq0ytx8bgw1YQoNou1+MpPJTtS3CNDfw
         l4xzpOG8MthqOAcssDOYu/uIFJd5Xll/IjORqGuIu/wGEDoGFYOFaFtt0nbOnk+vP98+
         iSaP3cRTopMhTgna/PdQt2UmhVo1DIScx6vPIk2Uz3lVR3oUl1ufk6V5XO+sZPAu4sEm
         QW8ouVhDCd0byaR0H+ORCKghJhdweeq9vZfuK5ZF8INc9aYdsILpNUY8JYXBWVso9ci2
         QSYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        fh=626F13fvKa73/vCqGDnKim5Hxk5SOJ+6X2Y2tf5RtTg=;
        b=f6WihTAO/xd/zEhEw5ZfskcYplewVQHqzxCdxb/nCqHJ1COe0+MiLoAb/hJZn8JUgb
         GCSBSVtj0zIrqs1BxsSBRt+fj0KKQbLVv7IgOQiJQmbp/x/HF1bjqBOGR3QMOFa0K8uA
         we72y7C7/gazV6uB2i4j9VYod2w0cywNZ0IbB4sKCgDRQYZbYiyhIiPRFk8pe+IAxnUR
         n6pgDABkSMWTK5NLScHKmquvT4R+idZX5VwqCHQkZlh+IPYVIE9m+coDs6VR+ME55AdG
         Et38zwiujMYCWr2TQdVlntOgraBQaX5ndEZDRo/aBPCwPBx0G+vdEl+1a4PGMVAe5osV
         8thA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798475715; x=1799080515; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=wYw60MA+giacNl/A2PILORRKSSWSo1LBAjvaeHQzD+9U9ewpueckd43ekZddxOFelc
         H02xRRAYSLeRvvAD1cg+ijET1ASc7+4yUhUbcPoYyXOFOs3Uci8Itm/u/uNvgUzZJZ6A
         SNHIPYjUoCP9oOjlkGh/Aewze41buj+lmurZ2A2ffgTYPSOA2UGd9dSKq0B3m00zg6qE
         3/9v1zoueNogAImHlZTtmY0vsv2s5zM1RCOaS38cOTviae41F8lJ/TB+QpDEj4pTgblT
         sbZ6isCK/xZ6dYth0Puqs8wz2OVJHp6BIMqptJbjn0APl3MyjNlVvy+DUCCRAxaxUqCc
         rtvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798475715; x=1799080515;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nAoFyR9Vi4w9khgYbB8sJuSp7yR9gDXRDj/Kx6n2XKA=;
        b=NhJfPOXchFl4et8cslIMAL1xgav6rn85VbzG1OrYzBBCZ0wOD6UAeI+Tx8TjaZ30xB
         tpVv3LFWfxpQsoxcfI0KQ/db7A41Ea7jpzjHQLgJQjKu4CYMiaVkfdbzeEGQjohsKM+M
         OvooAv4uMKEfg05yE3bBx2NbY/ftLxb2EmJ8JnUZl1RymUuJugAkmg+eGzB/rWHIvzp0
         VeMUQy60Yb6b9fEp5j+HBEcUocoPYgxsxAl+3FkJlS/jpMrOb/9ISITr+VPk5ep6oM0d
         kgkg49JFgzlgLdMxCndIh1otKIY4aAJqrTTiaGP+OaqIR25uEPuzsRFiUmESo3KAYiuw
         CreA==
X-Forwarded-Encrypted: i=1; AL+hErG4td/i6Qxl4/CD9TM1JY6zv8p9eb2nIYAecGJoDbcJ0ClAYf4TSMDIXzotSvr1/VJ8iYnNyCXKBto=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwotBfc2xwBQpITHaKQxUUMTLmhkbV+FvImMJD2Yc9ds8vxQQk
	8Rh+SVQTZPhJKsGXjY7e/8A/0YzasZ/w+Qy9s1MTWA0ynku9WXwcMFoFD9kKoU1/tFwNhohN8Do
	H8pIv8U6Ep+Z8IaXnZS3bRVFQUvghg08=
X-Gm-Gg: AZFdTZdO+/Lg7bRKdtmGyV6eOemrGR4T6mxvhwd6zO1rExnddvplNwkwJ40DGa8zsKJ
	0kRq5DQwClx5rbz+SxBa7hAIGSnul/dL2lxHKTWZzLxCuGT4pWC0+ZxXDRzacXOaIjXcBRDZ8/+
	O8mtxniqpEOXxYPLI5unc9g0TIoo1lyi/BqQg+nKaPRQDMwK8VcomckeA/lr5mR5B4p6xhkHi/b
	wd7ZUaRDf99uHQKlR5KiecqsWMcRvZVKeg3TKT00axd7pJECUZabMdvmZ+cED5qUvRjL4CnwdqD
	/jYu42YnD/ENcxloudcY95u/OUTQGinFm1XD7aBbpPcthzLJSlr8laRLWIRPmJjkUQgREWclsWf
	0aPPavejaEraMOTy0HW2nK5WN65N1PtXiIb8sRiqvnsAqXWOY6ZrI4uyR
X-Received: by 2002:a05:6830:7199:b0:866:61fa:ec0e with SMTP id
 46e09a7af769-86683ee2b4amr17234015a34.2.1798475714668; Mon, 28 Dec 2026
 08:35:14 -0800 (PST)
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
In-Reply-To: <20261226014629.440806-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Mon, 28 Dec 2026 09:34:38 -0700
X-Gm-Features: Aa3M54rdht3U8Yg5nWGD6bNbr7rYbs_VCC-XbUn0wfRqzqoIL5NWNc1gyV2Wxv8
Message-ID: <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

thanks leonard, appreciate you picking this up. i've got the rg35xx
plus (h700) here and can test on the actual hardware, just say the
word. happy to add a tested-by once i've run it.


On Sat, 26 Dec 2026 02:46:29 +0100, Leonard Widler
<leow149@lucidmail.xyz> wrote:
> Since pwrseq_simple asks the reset core for a reset control when there is
> a single reset GPIO, the probe fails on boards whose GPIO controller does
> not use two-cell specifiers: the reset-gpio helper only handles
> two-cell GPIO specifiers and returns -ENOENT for anything else. All
> Allwinner pin controllers use three cells, and arm64 defconfig has
> CONFIG_RESET_GPIO=m, so an mmc-pwrseq-simple with one reset GPIO, the
> usual SDIO Wi-Fi setup, no longer probes on them.
>
> Treat -ENOENT as "no reset controller" and drive the GPIO directly, as the
> driver does without CONFIG_RESET_GPIO. With a single reset GPIO and
> CONFIG_RESET_GPIO enabled, -ENOENT only comes from
> __reset_add_reset_gpio_device() refusing a specifier that is not two
> cells; a missing property or CONFIG_RESET_GPIO=n already give NULL.
>
> The same failure was reported on the Anbernic RG35XX Plus (H700) [1], in a
> thread about teaching the reset core three-cell specifiers. That is the
> larger change; this one restores the previous behaviour and is small enough
> for the stable kernels.
>
> [1] https://lore.kernel.org/r/CAKNLDZPXzah6h_rj3YmZtf+WvAbFRNVxr2XGnRnuUpfMH-PB0A@mail.gmail.com
>
> The code and this description were written with Claude Opus 5.5, an AI
> coding assistant.
>
> Fixes: 73bf4b7381f7 ("mmc: pwrseq_simple: add support for one reset control")
> Cc: stable@vger.kernel.org
> Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
> ---
>  drivers/mmc/core/pwrseq_simple.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_simple.c
> index c95cf1662..acc49906c 100644
> --- a/drivers/mmc/core/pwrseq_simple.c
> +++ b/drivers/mmc/core/pwrseq_simple.c
> @@ -137,7 +137,13 @@ static int mmc_pwrseq_simple_probe(struct platform_device *pdev)
>       ngpio = of_count_phandle_with_args(dev->of_node, "reset-gpios", "#gpio-cells");
>       if (ngpio == 1) {
>               pwrseq->reset_ctrl = devm_reset_control_get_optional_shared(dev, NULL);
> -             if (IS_ERR(pwrseq->reset_ctrl))
> +             /*
> +              * -ENOENT: the GPIO cannot be wrapped as a reset controller
> +              * (e.g. #gpio-cells = <3>), drive it directly below.
> +              */
> +             if (PTR_ERR(pwrseq->reset_ctrl) == -ENOENT)
> +                     pwrseq->reset_ctrl = NULL;
> +             else if (IS_ERR(pwrseq->reset_ctrl))
>                       return dev_err_probe(dev, PTR_ERR(pwrseq->reset_ctrl),
>                                            "reset control not ready\n");
>       }
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> --
> 2.98.0
>
