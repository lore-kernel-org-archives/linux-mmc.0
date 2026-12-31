Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798747150;
	b=SEObHg2R1ixkE63JH2nyqJJVZmnRdlZP00v670xQRyDzcOWw8uevo6dw+j1FS0HXbXVp
	 pp9sQRoyiKMAp0oH+bQmnPSe7zbxQxlw5jEsIAUbpvbpmMWmYRtCcA2qL5/DYxxgxVPl6
	 611/NhQ0pIB0nrEbAYVIH09eX4rY+1TQnMfIyEcMkxkbbzEBqCTCbHhI8IhKfDYJxqvNf
	 kCZaO4uJh3kpqR1VdWONzLl6aJadeFO/5AQZ4z95VXGX5xITbVrLmp/UR1u+GJd3nQxOr
	 444TbICC/7YDj+Jmcia9NVVHvp4WGk96xVPw7yGKaMJET9kEePSkqOSUWQOa0xUTFpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
	b=L4AjSVHP3uOKzFr2rxEuEljYcK9C6IKci+O0HUsqvd2XTu8KjYWKdJ3WkYdqdMo8VYpp
	 0BCCPnfvwDbPevrb1cdTn/bWdu4ODc9ECPfKD+NrcrwW7pbEQ5VMnmjz/MFLQsX9b6EUf
	 nENItDjPDc2eJ5YcqROfUG75edNTXDunNBu+L1+oXnq0Qz3RLSGWS9TaSj0imEVhkeZqn
	 s4a93MQJX+msLOfFJ/D5TLK4Ws290kGPKklG/iD0XH/nbg+yMt7BFs3fELomDdcYP5BeQ
	 n8PynLVJvB9bSx8QzaBMsIsqkFTU955n97IA0Xv3jD8OomKthi6RBwch9rDM0amsaAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDuPn9VG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186A3606A31F
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDuPn9VG
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86882c3d721so1809960a34.0
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 11:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798747149; cv=none;
        d=google.com; s=arc-20260327;
        b=MhwCL63P/WeQYVFjxH1DOTbT5KDAcxObTpg9CmjsjvVhxw6jtliIlHuepu0Sfom/3O
         Gn4B87fcpFnUtcT8tUovYaCc56/6PnWpt5i0VeDofaxbnhu3KzT9GfpVdjuMKHlhQD6B
         2kvozWL+rfYFd/7c17h8tI0dXwh9EynFoI3ZuzNNEsHd7+QkpJPDisVgsOCuuL6H/9fh
         XK2c2x0d05NSHmmeedNYV+bsAtVo90QQIjeGsf7a2uXhuopP2Otz2X7DBqqSPAk5JmJT
         WfE0GoDqrRKwNTKH7bL9hcg3qFi6HszI2DS59ohdSUbzN1DmWvfvddlw1YkPNdRbySrZ
         /ANg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        fh=/I5Whdo7RUuU2b0q+cIII0qhnbV2Kp4nUfT7GVH+72E=;
        b=S4DXhD88RrNtiv1kyv2t/pBMH8sBjddM1yvo2g/5monY1jnjDh4SV3aLi80y4bmF3a
         OGn8medNA4NaV3kpE5XirzSRn4/kn0T+0ijVmh0sFsVJ6Iw9m0oPQGmBnAi5M/qIUsjx
         iYkXdAHFSnUIAE4xvYTpP9/TFw1D0xe63sjln3Vmz/UE4DkVvr3LXECWnrKWFRS6EAA4
         RfcaPixuQ+R8BgFyMOSP9ZKVRJJY+TYMxB0CBmwwx+Uh6zuDGYR3WwbpDL5SPQGlag4x
         pAqOpm6VMuCGCSJbQ5lrhYVT3Ba+JLKLsFeNOETDVNcu0pTQuMukqUfDk0iGWwSw1q3+
         T5AQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747149; x=1799351949; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=CDuPn9VGMDwoddCMvP/J7OQnw5Tsa55RvZPrgVowKkZpq+Cyki6jTya3um22/5eTfG
         tqw7XEV1HfpU5Iac9X08tPFGo065T2mJW/+F6uNIC0PQfhuOUDfuwCgrfSdotO90P/Kl
         i3oi5FImTxA/ef8AiyCazfXkLMR8nciXamXrjs87Jl1hO7iYkzgwoQ66s6pCFOBCnw4+
         xLSGqxq8rCRbLwuolC/GSOysnPxPnbfxqUYl1gO9QDZwkYjG4bUlXikHuU4ePgopuaPX
         q5wpVPmcIcuAwaEENR7w0upzUouwbTi33L1kjRTUXAj2x96Z7FhLjK8SLJGLjSpb5jVI
         mquA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747149; x=1799351949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=V2GBIBqzIaLrqCYAICWecVAFinUEjcluUvD8TGNmX6lFVlIrQyg+2h6sx/Qivlpkm6
         k4Vn8RJ/6lvoNbxepgq3NQRet7XXD769IxvAH5qJI/psZhhCMEkekoWMQYI9sj9qQeCh
         SXW4r97Dskya0UYTSKAah7cFDuDMvqvY0JwavQnJCY8kcrK3Bqk+tbcoE/a7LFJU8LaC
         JMycinCbRvZLjCx5UwMU12yoVkIGdcrobWveMYDQWyuhTWJhtexSl6JKV7JmrIFITmGw
         w3uJziUk+tTFk/+a0os6ONUWLp/gpy1BE5Q25oqkr4Bo6qj1nZFsmAQTMd1t+zL/HH95
         6I2w==
X-Forwarded-Encrypted: i=1; AL+hErEiA6+ECaFpmb7rIk6sxbfQCoDs1S6O4XDxEa24UWoCYn5HDOP1eUNaPeh0wrHEscX/KopU7ji3N5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwLxjHhOm1/JoC+A72B2ZICVFdXXeqRSPpdk2H1vda+jzOIOxz
	Pjr25i3JYRw2VeJbNDNKJ7dnsN8/nss8B74dinnExAljs4VKP7fpr/Mjk7ulkVHhh/I4oaV5q1a
	G+7Zck6ZI6XFBZ+1fOoL6+2rOj+3Sr44=
X-Gm-Gg: AZFdTZcGbI2YpwjAAg3o+ZImANMd2fsSbJ3Hp1YobslvGLAnMFtTUKpO8u2bBx6Hmtv
	0PdabK2zNLAylMXA/zHbZ30KoReC9qLH7ChHAwe5SPIqqIq5QRlJF1mX32kjsvL+Mlk0lSZrPNB
	LVihH2ebsheaHE77N2+s4zpA/Pylgf32FOs1dZYiG6Us+AnxapyxmBrQjJn/iNEtVXLxdxY20bQ
	hVXegDdX+7zAZecINcTY4+rQtreVtZmL67rUV5tO6Dd2YEdNvoVxnvZ2CtFVLI6srYcxcSFI3Bk
	Sra4VGIrZOnZc/k2O0mdoE9tBpdnx7Jt7LcGk9CUnNa/n0wCyHbHVKSOerDQx4RtGA3ITnTAxxn
	kO7AAsrecOBTq8WGSArO4W4ehoM7lUKXI6j2Sly6fBAjtel7vjXY1/DyUmg==
X-Received: by 2002:a05:6820:2221:b0:750:41de:2dc0 with SMTP id
 006d021491bc7-75041def8c5mr13636457eaf.13.1798747149096; Thu, 31 Dec 2026
 11:59:09 -0800 (PST)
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
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com> <20261228171740.1393396-1-leow149@lucidmail.xyz>
In-Reply-To: <20261228171740.1393396-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 12:58:34 -0700
X-Gm-Features: Aa3M54oSqG8hNwUxZFpblLPJoz_bPo048A6jWSKaNOpmqpCoUp6ktRBKPucWoMs
Message-ID: <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: leow149@lucidmail.xyz
Cc: ulfh@kernel.org, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

On Mon, 28 Dec 2026 17:17:40 +0000, Leonard Widler wrote:
> If you have time, it would still be good to know whether Wi-Fi probes on
> your RG35XX Plus with plain v7.4, without my patch.

Yes, it does. I booted an unpatched v7.4 on the RG35XX Plus with the
mainline sun50i-h700-anbernic-rg35xx-plus.dtb. The config was arm64
defconfig cut down to sunxi, with rtw88 built in. CONFIG_RESET_GPIO=m
was left as in defconfig, but I had no modules installed, so the
reset-gpio driver itself was not loaded.

pwrseq_simple binds, there is no "reset control not ready" error, and
wlan0 shows up and can scan:

sunxi-mmc 4021000.mmc: allocated mmc-pwrseq
mmc1: new high speed SDIO card at address 0001
rtw88_8821cs mmc1:0001:1: Firmware version 24.11.0, H2C version 12

Thanks for following up on this.

Marc
