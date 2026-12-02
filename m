Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237986;
	b=z15gZ9vh+KuLL6Roa0aEs69faPias60wj3/wEkf1Ggi823MtK6an2IC6QyAWMbQWULY/
	 KoA4hhqrwpJ34rbl+1Wtu0xgKqAv5Ytf6BvqQldoh+Q8PAH9GooQL6aofOjUkgYbjOvvr
	 twcbbd8m+CJ0So80O/dgOstIQiZFAIG4kyl0kqrA+PsOts8KClLk+fPYmTKiY+0xLPMxU
	 HcmmiFI3pBKMiRw3DiSyDUkJPN90A5b/e2+RkEYxqNtPWEXAchgiS19WRjs2QF1TXSA7I
	 sdWl+RuxuaKgUOPTe6ULKz1NW/WHCm6johwYjqHt3SZeRX6pPKku4B0G6V4f6NOlDKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MX6ukvthrrL2G2a1fwG9NUIPOrwC0sXqaAwLbsr4v5I=;
	b=HjmRyCvYJmlLkULpsOQfqT7JRJVUwi4QnK9664QM4VUMinyAVBH7XGas1YqHUFkhjlTU
	 MyPs7eptRCmgP+Vt5opuQdsCsT1ba6qa3gOvw+zK9bg2ojB3+b+FGstKQW869frcSEmIh
	 Kx1aaCMwi6PxrhU8+7yh22Pk8utagnVR3ImRvZHdV81mnin3sRGj7eJ2Q1m7vxcl2vf41
	 akA+jAPiIMV0jPxvhIMxAfDleRjDginavW5j4bkBKZs9DFNJc/7hl+TZu2MYoK6vHijp2
	 EZM9Q5CvLAUV4v3/8js86gCnTA5AkH42cCj6TrJXtXEgFi5neF/xqIaDMYqr4XsBv1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcTSnzni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5994B606A322
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 18:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5994B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GcTSnzni
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2294045166b.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 10:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237985; cv=none;
        d=google.com; s=arc-20260327;
        b=SWJ7u4C5r4gHXeaoj+vnzrGPBn1Dk5sI5N9JAkofavRqd0yKy3UL5FtLyySKvQ4hlv
         mWRpC77l8bXjhB99id8ZIG94JW1P8emhqgTbVa3mJL7y9H+DbXmTonCEZnu6nfp/jQ/6
         rCU6FIOy7zuy2B+gQdVXxdyvpcJgqw5mfNIwh2C7SqMLYF/gFe7C+T/lMr3GWe78o0UU
         /kTOUGvpPfcBhCaEl486LDmkvm3ivcO+pjz9pBo/Tet45lQuS5bz+XVfoEGT1ZTqLxyK
         ynIyOWh16WG7RL6gLeI0TdEzfBogV0QeJqynyEJN6M/LdbIutG0wDNmTU3Z92pTWvEmS
         jzww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MX6ukvthrrL2G2a1fwG9NUIPOrwC0sXqaAwLbsr4v5I=;
        fh=4PpvGRbygAZBAbWEgXk26ruF5fMUpDu/dXlnwQOfcvY=;
        b=WEDAEYpmyCTtJtM49PngSwAjEC07EvFFP7XzogyCYQzkKHaD+izJ55Ke5cruUrNnO1
         HpNI9DaTMJjlRKVXsxKDEI5gL6obHYwhn2cejzie1gqDIUaIwfOHFbzzeLv7UG4xiMlC
         xHBYZEQHMVTdB3euDj/t166fKQblC0+AxS1B/FCzBfMHCNKqS5BbzoOtpz3BEdCSsOkU
         9343OJcUSpOJpmsK+CW1a472hp85SghlNhQMV1x1BjYuGke7WBQNA0Thb4NtI/IO15dg
         m9MHjLSxhyVmwQjD0RFnzWnk3kAgraA/bQUc0DNT8vAzky1vCwEDN51GI2boSgmFMJXw
         5NXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796237985; x=1796842785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MX6ukvthrrL2G2a1fwG9NUIPOrwC0sXqaAwLbsr4v5I=;
        b=GcTSnzni8VKKFTixgd6ooU43xLGsIqR5eY3wyOvVLxzXq8f5O6hykKwtMQDWxvRHJS
         n/FShfYYaTx7oGoBQVWysJXpH58nYDnQ27XgEI6iXc8tm+Hc0rgUZX3+xN0vO2zuxkws
         460yCZPuYPNVxnsPE4cJ6PRCUiM6xIbmmmIUrkOI1rbp7BGwzepcXt+zHfrehnHkYO5h
         9b+DiwekWaMofs0Dvj3dqGIAcAWQzG2ZHwd7o9zyBy7SPMQvMRFTel6ybn1a+iUgmBYp
         kVY/KzZeb8wSeUh6yYTZconusBqjIIKq/yNrDOhPa+AK/HDBuS5YCgvdHTPCXLI5BeY0
         IFxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237985; x=1796842785;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MX6ukvthrrL2G2a1fwG9NUIPOrwC0sXqaAwLbsr4v5I=;
        b=oovalkQ1H/AdsAcGvI6C4uGJX3jpf3tlEOI8rhlhfzFZeSn2xHcihBvCHaQz9bDiPZ
         zY5suNbztYBOnRfZBHrrgI4OlnttIrAFGePjopDQNtM9YgAeCiPSaPJo1Ym8zwY5XHkc
         KfgT+PM4y4bLPxlBRMFvbmzNTXqYOQAfmIRt8SdNuSvzdxldrfzidY8NZ0XhICLBr2Zm
         6Wwa7xF+nDhzx5gFnlzeM0rO2fkwGmhaGZbBj3kYm3L3FGOMKdeWDmKwfkX+qViIk3y8
         87Pn33RvsKY5Qee4e6wuM3WDs6qVzXhmEOyTvsKENfAzq7LML84yRYBL3pYpn0JWZzdE
         EgAg==
X-Forwarded-Encrypted: i=1; AL+hErHlAVxVfnfRQoy0w/PNvNHVS8LtA7Jh58N0DuBTXq06eYoeN3cx2b4+0ZJxKllauWQ/52C5yRb6Sl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mJtYPEQSSZ+lEqEYPLt2c1HYO1jHd+gzAGoKwNKBBy2GVUkFy
	UwH1zkyQGcqmvra+NIRyZxUTPUpNm5woUdAoPu6PnHwLzRekkXyw7Qn7sZZF/A4jxUEziGuR7S+
	8LCPjBcJ16u/VzR01HvHy9itPpVadb1xLlw5KmoQs
X-Gm-Gg: AZFdTZeSFoq2N7ani3nTMB37yCZF+A1Hnk5BoiMC44HDa9d8lC+MhH4fD/8Dj+KXT/f
	DCPxzoqdPwshbGj2W6W+M2BGLl8fPwq3phjNWdlHRIk2i7D02OeisydQ96FK6t/IVUCnaWCV7es
	9BOA9HGKt08XSU3aNaf0skHPKXp4JihJnIAMQ6qyv3tZ3ZBORxN7K1dSPlv92iMJBwtIx4mDaNk
	rWj1ps1tncUV/7YwYuephR5X8Y83wSINP6J3/cF5/ynmu2Y6Ka+CAQ5rvuoSuiAJDHNJUTbUB9C
	kUA/An1rOSXaEH8agjXrd8Ccv7DTHEtWHFwHuk4gqYFtYyTlaWfhoInk26Z7cP9U3TNJ8NQs4Y4
	2x+0UG8V1vkXq/Ok5yVWyrsxEawd/ttUl2o86N5xKOyN3FT32kVV0Oy/pYqg3mIzM9A==
X-Received: by 2002:a17:906:1553:b0:c50:576f:b39e with SMTP id
 a640c23a62f3a-c513ab0cf13mr2321955266b.26.1796237984308; Wed, 02 Dec 2026
 10:59:44 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124182911.3886897-5-wusamuel@google.com> <20261124182911.3886897-6-wusamuel@google.com>
 <4d527a75-0809-4d41-a26b-086a6343a3e7@intel.com>
In-Reply-To: <4d527a75-0809-4d41-a26b-086a6343a3e7@intel.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 2 Dec 2026 10:59:33 -0800
X-Gm-Features: Aa3M54rH477qA27MSxf_Rg8sVQ9rkCBzxloxPiPrYMVsTEtsWIcZPcWL4SAzkoQ
Message-ID: <CAG2Kcto8Bj6yy964xy+FUdjhdRa72HFQo2+x9XD5OBnrF-EeUQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] mmc: sdhci-s3c: runtime-resume host before system suspend
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Ben Dooks <ben-linux@fluff.org>, kernel-team@android.com, 
	linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:40=E2=80=AFAM Adrian Hunter <adrian.hunter@intel.c=
om> wrote:
>
> On 24/11/2026 20:29, Samuel Wu wrote:
> > sdhci_s3c_suspend() calls sdhci_suspend_host() directly without ensurin=
g
> > the controller is runtime-resumed. If the host is already
> > runtime-suspended, SDHCI registers are accessed with clocks off.
> >
> > Call pm_runtime_resume() prior to accessing host registers.
> >
> > Signed-off-by: Samuel Wu <wusamuel@google.com>
>
> Should really have a fixes tag.  Otherwise:
>
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>

Thanks Adrian. I'll add the fixes tag in v2 (or Ulf, feel free to add
it if patchseries doesn't need a v2):

Fixes: 2abeb5c5ded2 ("mmc: sdhci-s3c: Add clk_(enable/disable) in
runtime suspend/resume")
