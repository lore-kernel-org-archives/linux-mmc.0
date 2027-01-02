Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892743;
	b=SpWdyfsW8JZOXQ/a83vxdLN3KHnDlCRTTI2Vy8ILB4St87LOUb9288svJHir9gyaHGXE
	 Og9UzsPhMC3Hrkwlx7zh2AbwmoE655soOo/Lhzyuob4OFulUXQhRV9XmUGUHLA9f6klTn
	 KUHFBv6A/fNBwSMlYfTPpfWrA09TJlY5FFjADTNY+KXE4vQ2jVcO0rb8bQOcJRuE3z9Ht
	 ychik+GuU1vejgMxmsBiyC9PRwkluBeK1MFKnFuUjFb05rWtZn5r6vGOGpGbO0t6GEx5X
	 BPygiqmvx0kd9DeQsTb0FiNR3Sxc5gcEWqTtDF8iXGqZisVwAAusQAnAk8fDv016vWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
	b=Xr7vNoGZkhC82NCNL4j4pJS5L5au7L/jU3Jv2dtq+hhLMc/i3F4QLQuVXXCT4UViH7IO
	 l4Hrhnq6nWtyEjhrOE/gsZiI8Y25fXVhK+gkzWfZubR/PYooB0H4xXRYVo4MOAMWqfOMB
	 maFEC6hX2SbKkEtRpT3PxWDDIoqd5zYO4hx5pmb0YMyDDKXGY6PbSW4eOTD72NNZ3dq3H
	 7s46D4qrCAefYp/rZgpZZrJTY3GafZ69yVDQ7ODSxZb7AyWbn3njJ+uvwJWd+EJqgtKkA
	 eHnyCaqT7Wml5KDYEsRyNtWWfbQUWqepAhGM5Q7MrFstAO5+Dc0g+LULcIwalc2qeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q58mfeh9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B41606A31F
	for <linux-mmc@vger.kernel.org>; Sat,  2 Jan 2027 12:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q58mfeh9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf55591906so158415e9.1
        for <linux-mmc@vger.kernel.org>; Sat, 02 Jan 2027 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892742; x=1799497542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=Q58mfeh9sWyjQo1M1wXMeZ+3cbqq16uBl7qhvgylqARVTwdFEL1uTcDI5Xu2ZrM29S
         WwI4G1U7LgMuAeSgKV2r/kBV6r0+JKXv+W1hJnfkDexyuSB8ie4p/PPhkdLlRomHB8CB
         +msl+utyUex0P2htEIRBiQp6GaDTxcmdNRPqsLVfPAdxPJ8MG7P6ysh1eTC7djn66vrL
         sSDUAjhnHYK827Ila5qSeDksPIUVkNBexcLvLryxTIT+ippbcAV2B7D4UjEAzaJKuTPP
         Mqhng6jgbo97FiJbYVj2Un1jpKXlpV6WJUZ9mYY/bBkH1EoNmMcsHPcgroq+pPdIQqXZ
         314Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892742; x=1799497542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=E9xtBGDcd1xXChRmq99mfZehWgJ+oLdJ6ddYLHmYf8db/bRg53h9wTr/5hM7LrF4vy
         wsRwGnWPEkZCAPUzaMqzykr8mdP3V8hqCsikdXoMuQ+F/ZpHhQ1bqf4vQ3ax1gpjyYd5
         1tMAQoRBST3yIYefIr58Jsh1bfooJ852/EnP0/NKho2F+x1l4r3LAjtjo98rllJ2oK5d
         ydJDs/vHJnf94tkAVDciEuhuzYR8GH2VVEnMqs9KM1ZE9CpbQFgrr8qoQos5wJEUk61T
         hEVYT/kF3eUlXW+QCwWVHC85jwuUiqq8ZlaBJunmz+np/M/7xaSj74az2Hzd8TAsPKEL
         DgDQ==
X-Forwarded-Encrypted: i=1; AL+hErHkLjMmqfh0cLMAyeTBveRqAOCWEgbIkDQKU/4TlPwFW6DtBli2+ijSsmQa5Y8Z5nsctmgNWX6O89E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqTgDvrH7fY3sPcm6TKK/u8u2TMSYdyJtoiDzjMklaZBdkgNDT
	9cXtRSzRuCwcrRgUpnJnGeMrm4tsWUDD6F71tlGRUCZMhV97G96tzxJl
X-Gm-Gg: AZFdTZdtBXjgsniimWivwxJfocNSMTs61Vs6PlO+C70VvItBGaZ5EfWv/9kHbY5avLe
	MGCl6D4kDo8LTZmp8S3xos4DfvBfcKCx/I43Z5Sxcvct3dIJagZ2k/pxDD/kM1nbHnqPPPcvK4H
	apUbjfUhenYQ9SoT/hHMAi+ChkK0BDMeLTQpvLPFM1oMx5r7FI4oT3ei0OQ0MLXiAGdgTqIAzt9
	zCPCztkWoPrMpv1lKjlF6XVilfU5uhMk1sWbXvV/dfvr8Dxmd8wSJD5Xys63CyvPoBXYjhxpRGD
	kFis8cuU4mhKGvzTZGiOHAz8dbTAi90IOCz8npr3E70dj9MkzE28Um9CZr4jb8KtWL5KubWAYpT
	6464MDMOyklOqaSm+9xyblgc2M/D+hhHGu62uKYqkypuTaV/yJxvwHBxOHwoIk0HOpY2HDs4DNU
	iEe7UbnyOrprrngbSqNAXpPb2rcJemeFoA1GEY+sqMIDiCCSlRi0/XdJXSxAEEA09kl3WDpp7/T
	t2/pf8Nk1Po7wA/EMVSBH7qsimOCkdc2q8ogTJNwUvAsoBLY9i5Tc5xO+iYosKDAv0QEClhEZ2e
	lzIm2P8xc6Pub+/48Q6LgBCJirE9KIVaCXOde7aw48rxIepWo0C8sPhCGmo81ojEgYVTp9xn3NN
	VLDLdU5G+QQ==
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr334964995e9.7.1798892741684;
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm1061796925e9.11.2027.01.02.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Date: Sat, 2 Jan 2027 12:25:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson
 <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Thorsten Blum <thorsten.blum@toblux.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mmc: mtk-sd: use min_t(u64, ...) when setting timeouts
Message-ID: <20270102122540.179a6110@pumpkin>
In-Reply-To: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
References: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  2 Jan 2027 18:13:25 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> msdc_timeout_cal() returns a u64 timeout value. Commit e634d9873bb1
> ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()") replaced the
> 64-bit comparisons `(u32)(timeout > 255 ? 255 : timeout)` and
> `(u32)(timeout > 8191 ? 8191 : timeout)` with `min_t(u32, timeout, 255)`
> and `min_t(u32, timeout, 8191)`.
> 
> Because min_t(u32, ...) casts both operands to u32 before comparing, any
> u64 timeout exceeding U32_MAX has its upper 32 bits silently truncated
> prior to clamping, which can wrap a large timeout into a small value (or
> zero) instead of saturating at 255 or 8191.
> 
> Use min_t(u64, ...) so the comparison is performed in 64-bit width before
> passing the bounded value to sdr_set_field().

Just use min().

David

> 
> Fixes: e634d9873bb1 ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/mmc/host/mtk-sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index c9c636755388..a8eece861ff0 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -930,7 +930,7 @@ static void msdc_set_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_DTOC,
> -		      min_t(u32, timeout, 255));
> +		      min_t(u64, timeout, 255));
>  }
>  
>  static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
> @@ -939,7 +939,7 @@ static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_WRDTOC,
> -		      min_t(u32, timeout, 8191));
> +		      min_t(u64, timeout, 8191));
>  }
>  
>  static void msdc_gate_clock(struct msdc_host *host)

