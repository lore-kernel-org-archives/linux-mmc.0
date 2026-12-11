Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998516;
	b=bH9oB5dlDHd2XhR1D+SoeyadAdGh9dGUUf8jObYsxJbwPJXMznkHDWTXbFfkUW1C2D4z
	 9y+Cntu/+IhcpzlLyi+Hj2U7/jxJdKE9h+p5ia4m5kCEKIzPifSxTvR58de1yM6zoe0Wn
	 UTlk2BJoXHS/aJ084emg5ujcGD+z9jCrJ3y+ZfFn7uPzQwrTR29M0En8bR2YKmINmCUOq
	 qbnmNsSeZkXkeI2ZHnbXFZyL+/Tl8OyTN+jODKpo5+mss8oLYI08/2nxz5wc4ZVy/iCSw
	 6EpWqoSvyaNx2zT2Sao7YhSSXpyrNlnCFv0mBEK8OkdmOdWwPbfZaKPdnW8U9TUwDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998516;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	b=OMz8aicyl8vsgGMmTlHdLHcNO7Dx3REAXyrixk+w1kKvqL9Ku0E7CJY+NpPZSi/33yVF
	 BPni5a1cbYFtE6/9AIXyKZ8dgJ2fPv23Cq1P3X97eXyU8xP72XElyvrYwauT8ASyKDoBY
	 kPCa4y+f68aCTtnDdGOLaNLYiCPCNeIV8Ef67q9m3qFw4vfgN1WKGXnhlut0yQUJUq/4x
	 9OtoXceHcUWmHVDYCj55WA+L+5Mr366uqD985OD0/zgX6wtyhjXJ/iiiVXPVJyX130ZFW
	 ALuljpB0czthLc9M4JlQgELG6YNXbnL+BO/pS2vTvUXYW1HLCZzNG/bbi4Xq3yWPcqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D421606A330
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66471F00A14
	for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998515;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oJrdm7xDo0GCOrW7zLHyXWfaV8pXbRdhiNhOSMvEbSH9JtZZy700nNeepnMiZmKfr
	 nN/tG29IFQle5xq+rZTj4Q7LMpZj2WS6b6Z9HbEPWzwqnaz08E9TyzzaxOMUD/D8bG
	 0Mx8K9yrfEO5t5vbum0JXEYHSLiCloxFv6Z+kD4oHeBUWnxdxUqC9iPGbkKcKRXNKm
	 HCAzUeywhFwPvW78hcpmbEvUIkRbFRQ4MiR3/AtAI3OqeUQQDC2l9++EkJSEluNsMI
	 0pg0u9Rzwonytt7GLljjtF/8c0+VoKYUWkzz25jbfraGfnzJw+zWVvdcnaoKhFzsk/
	 JgdpilAoZz89w==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso653599e87.3
        for <linux-mmc@vger.kernel.org>; Fri, 11 Dec 2026 06:15:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6dwZ2drAdrBppHfijSRpxGPX8im/rx6VOqNgHKQKmMz8KDM/uvu+RoclNVwMyooJh1rMLdjTwkMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFufaJl/VawyprqBUuIp7gBC6RUZ8wuIFM1ouVS68qggwmf/STN
	J5acyRYs/cjfktVfQ9vNy+glXb7sFyOJ2cko58xtL1lhFAzYeZpX3A2wVfYi8uV7Gky733zK6qs
	mvb/3fFYFYbF9KPQuLpdmf+6OuA29QEk=
X-Received: by 2002:a05:6512:6ca:b0:5bf:c239:71ad with SMTP id
 2adb3069b0e04-5c50552aecfmr682880e87.38.1796998514453; Fri, 11 Dec 2026
 06:15:14 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:15:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oNBgXLAe1nWBeR_fRAlwtdsorpZCv1N5PY8YcK_U3tS_UsMSi008Vao_M
Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:43=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> Without arm,primecell-periphid, AMBA tries to read the peripheral ID
> from the controller register window. STM32MP1 and STM32MP2 need the ID
> to be supplied explicitly. Require it for their SDMMC compatibles.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

DEJA VU!

I feel I have added my review tag on this patch two times already!
Are you missing my mails?

Pick up review/ACK tags in new iterations please.

Yours,
Linus Walleij
