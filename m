Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421360;
	b=zvcO5Y/XqBLH/Q8II7IEdzDsCtr3pza49Wj6/ZWGTW+YEoRgcPEXWTvFLfip1E4a2ofS
	 jLSltxwwGZdxMMI+WOs8VtRyta574YIUQvDb+OsLeY09rjao/BTYVGzXadwlZQBhxNNqV
	 JfkTbejtKtD14GelWqwaxou/NzO7IrAp2z1p+rQ79e85/w9/xXNhNHVb+ac0E/StEit5i
	 tgyRxEFT6FXTuZ8IBxn5TdpzGSkTW2KyVBQpF7n1ntEh8nbJUY6S7FMFX6Tgjft4QJLaw
	 k15GzWqNcb71s0IK99NW48PP4zjJjDxwHjuK8+ZUbEmFfU35QBxcUwsALsxZmVhaaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421360;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	b=psAMTG+SEs+wNlS8tAMu6dGADGFtspcptYXGW9GmRYUyRha8wHRXquVoLkWjCqd2Y49q
	 MV3X4akd8/FT/r6JaTDSjOoj/C1xi9Gelg/e1S+aaIi5y0fkiryk3yPpoZAikHOWefRn6
	 SDVvU5LQUb+6ZDtpZrjtDUF1VA8flEHWVTOXZkjzGdUFYhXGoogYZ5DCmleOK/E+Y6a6K
	 7C743GfPnbkQsLhGheL8ciuJC7cij0Olvk1oC5HOmjnzEnFt8hRPqR6FAKgfqFLie4QAy
	 JdNNBVrXyuOJ/b7nOJpkO0KSWUap/K3qHOdkJYRsasZWog5V2cfzJ/4mzHW7kBPWALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84685606A32F
	for <linux-mmc@vger.kernel.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUWMM1PM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147FC1F00A06
	for <linux-mmc@vger.kernel.org>; Fri,  4 Dec 2026 21:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796421360;
	bh=XyoZ1dkjsvwGiYhDVvT+TGgzj6CLOQPmeySwjxd/QeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CUWMM1PMkPseJO++1VafDI1Z3SrO4R5xI+co4J9QlfUH20boyi/MOcnSpPG5a8WmM
	 70UtyHsuAwbMq6VMJyC66EenrGmcrEzj8FcF/uj6+3SUmsROSnCiI/bGydz9TelCls
	 AZ5mq3aF1S6pjC7UsN8logd5mwhAW9GqkTgzSDL29aZzfH62WGTaD2Qw0EghPolK0d
	 +PsAhc5rVmgU7tzVKiQbrtclFRhoNUzSIUfetzNStTME/ldxfyeCxsEerGEn4p32Tm
	 4ywpsxKoqrnJH4pKAJLbOgHPY6s7/z/RqyWJmABHtc6QY6bkHRB35ED6COZByioaT0
	 ClpcvU0ZLQDvQ==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso10117361fa.3
        for <linux-mmc@vger.kernel.org>; Fri, 04 Dec 2026 13:55:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpFN0iXBafyXZpjX185lWp/AIXDWIDTPPzJ7NGB6HHbkUpwvZekcb9O+2uKHMBFsC7vn7SStKms4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KsmOtrtUPugm4A1oMKilKjQYNQsTkkX9gRqMhq9xWey3lWqUO
	m3Ekr3hZj03q646UQp1AqWkUplIR5Mg6th0wE8QCwrXSLfITZqXQbHmrWVoXKpvAPgfnvDmhu7N
	aCG7Wor8wyNYp3qaa9El3C85RkkbbksI=
X-Received: by 2002:a05:6512:3406:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c3861e5ac9mr939448e87.66.1796421358862; Fri, 04 Dec 2026
 13:55:58 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com> <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 22:55:46 +0100
X-Gmail-Original-Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
X-Gm-Features: Aa3M54roWhvJCyV-eSyOblAzVA6oE-Uyt6bH5vwyRoliAy94wPt26HotQrS_4rA
Message-ID: <CAD++jL=hH1q5jSLHXFCyXzR6A1UQDZOG9OUriH3ZW_m8sW9rOw@mail.gmail.com>
Subject: Re: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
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

On Tue, Dec 1, 2026 at 5:20=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The 4KB size of the MMIO memory window is only required for the PrimeCell
> ID registers to be read, so that the device can be discovered. When the
> arm,primecell-periphid property is set, these registers are not read, and
> the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x40=
0
> bytes long.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

OK makes sense.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
