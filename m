Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729364;
	b=BZHsNOOXpvAH8sBgNBgGRhajLRqYEaZ+Wpq25Fb4tKfFYRnOGWLhhCGhBrn5qE1i0pBs
	 VitExRm69sTltH3yUG+CfhBrXefLjDPg8Ziba8cr4+Ec8cdBfIrCde+jU6kpU78xAZHQi
	 Tv1txamLieTYVdp1/24X3pgl6RQ/CTZ1jZkUmD4qLCsIWMmew6zKu8sshe0iRUBnghDge
	 RqDmmqmGkKwHtdZi9Ijt2boRwqp4se94ppq1+NJ4hrnIg3ATzK6XqbdkTTNR3UoJDQdY6
	 jPcfhE6C+DdlvnTZz6djTuZ+D2IJqzZJRej0yH9lmkvizqSyzG9k0aOrZH8PuY5g+gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729364;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=cC1SfoJm9VFYA6PGTQt0tGVdnYWVdImkdZ1RHwIpbCc=;
	b=Ndr6aNfXLe6uw55d+tbkCBV3LveeXS0KoGvu3SEyHV1lCLMEXJ0Jx0ci/oL29qzd/6ih
	 sw9GokPD4zyH8wUNKH/JVtLTUrV0y5pR/O0G3vJ7A3CNg0nitA8XymPYZTOjDrvonKC1l
	 a6J8vzHwK79Y/wNpaLF6cTUAUKiEVdoBeFLXo7EWpFMVw5N3vV/JeFoabbHDYd1A3Dj6H
	 x/RbJpKR5F+ZcLEcXrvSWdCJRv/U4XM5pBqUpG2d/NZ/9sZItvxbz5WptPJw9doGov9y5
	 w/XfLxrBakLAHZaKdPPmbYkE6+f9bXMBgQlPnyENqtdz0/s+TWYufkGY76mQNNrMMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=vIwKAZF5;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C92606A68A
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 15:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C92606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=vIwKAZF5
DKIM2-Signature:  i=1; m=1; t=1798729361;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LW1tY0B2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:jwOYbTV8hI5kba256vpEjIvIFXZ2
   BNeywAKmarpfGbI3ylLbt1zuw+Sv2UWU38Bo9hpSv+M7L/rwGum9mCOsz2CQ5YrycVhxuI2V5wh
   dz6s7SiXxBwxMkEHUVZfxTTFNAvQIt5/iTPoDkylfAhdm9XLbaYnbqyYzodtkZW/KsXbjD4mszi
   50gF0Kh7MpkplZqr6qzoZJwIdA5qyW6dvVRd2Sv0kXPwWdcgBwav/C+l8zpOC7yxF7IBArzcmBK
   r5J5iYDTFif1hYx5eQPmKMrwDic7E/Ikov5MnjLc8r4NFLcOe62mIMw03ilds1cRlEVh1NLooyX
   mHzRHoU73xQG0Q==;
Message-Instance:  m=1;
 h=sha256:
   u9ahhGbm+4GbnxefaN5qqxEvPZ3XAHdesGMpHapQ90I=:
   rKmXm+wrOULyBNiO5MXLhY7N7KAhJdqp8P63DaKPwAg=,
  sha512:
   8woYKNQYnJ1pUXXapU2lB4p8jR9dSQdGNq8XHI2yc+GekwtD3Zo3d8jD6j5HkUWhZbjsEygtpXP11ihxG2zZvQ==:
   9yYunZaKcW4kL5er2S9GohCI/aGxWozpedh2uNejcU0BAN22Urzyd1p9gB/r4FYexsd9k8/fk7rXoTuNUw8M5w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798729315; x=1799334115; i=markus.elfring@web.de;
	bh=cC1SfoJm9VFYA6PGTQt0tGVdnYWVdImkdZ1RHwIpbCc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=vIwKAZF5OmdBhsveo2Q2YDJZ3ArWnNEd/8I1jaXwmpLaOTKeMfjKirocvDuAhFgW
	 Qs6nEovlkx6Ss8dcnSI6g9wqDoQrIdSOKMIBptjoUKins/onpt368nzRAiPBR/3HK
	 Vz30sj5PWXUJMFtxigPU8emOWpQFj2RRMeXKSaE/eJWpFo4O09/w1MDi6NaZg0/uW
	 UbibJevCj/GCpQaVLYXIt2wTRdkkSN+it7OrC/r9p2Wx2bquR+qbjGejYDRLbJHVy
	 Ed0TRSn+mvA/DG14HKJ5AKKZVnTN0vLIn2z1D5k4I3F+3y1qvYvQ1MjfusNAUW6IC
	 ksWjdLSCMgzrz49Yqw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MZB01-1xnsDD36cz-00V1Rd; Thu, 31
 Dec 2026 16:01:54 +0100
Message-ID: <ef05e96a-76a3-435b-9dd3-23b864a3fd2b@web.de>
Date: Thu, 31 Dec 2026 16:01:41 +0100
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
To: Monish Chunara <monish.chunara@oss.qualcomm.com>,
 Ram Prakash Gupta <quic_rampraka@quicinc.com>,
 Sachin Gupta <quic_sachgupt@quicinc.com>, linux-mmc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 Bjorn Andersson <andersson@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-4-e74ed06bbc97@oss.qualcomm.com>
Subject: Re: [PATCH v8 4/4] mmc: sdhci-msm: Rectify DLL programming sequence
 for SDCC
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261231-sdhci_dll_presets-v8-4-e74ed06bbc97@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:oUm5fbATFuOIlfwspco8E5EiigIkvIGh28sjGWke8MYOO2BCfwo
 zL7IKX2a8SkpGhTYwb0rcdRRGJTjyAcoruizZZ+6w1GeQntgDzaOnVb88XRgalwM9W4zgsD
 LWN2kPfmwdGQCJAWjzwdqzFPNATkUCQKq9uHu50F1zB1utyL8U4GGrma2NNGhimhKi8lfZT
 NaVijbUIViOsCzpVUnsmg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ReM9sDe3xg4=;/Kly7C9PZ0aLH2AVgeyfnB18s+i
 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
 13DGsFU9u2MLiXciQsP52gDE

=E2=80=A6
> +++ b/drivers/mmc/host/sdhci-msm.c
=E2=80=A6
> @@ -813,6 +820,184 @@ static int msm_init_cm_dll(struct sdhci_host *host=
)
>  	return 0;
>  }
> =20
> +/* Initialize the DLL (Programmable Delay Line) */
> +static int sdhci_msm_dll_init(struct sdhci_host *host, enum mode index)
> +{
=E2=80=A6
> +	spin_unlock_irqrestore(&host->lock, flags);
> +	usleep_range(60, 70);
> +	spin_lock_irqsave(&host->lock, flags);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &host->lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
