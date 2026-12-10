Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935862;
	b=L4Vobs6KkHhVlR4RQXDDJtgsn8vaIpQpk0NX2eFTfq6NllKhfLq7R+uXIktlhXJBg8Ni
	 TKtGvVWk6b/+BDtyszL02oV4foZc19DB9+fOMTL6EPXBDyXcbqljxDVR7ihZ4QrZ6doZ+
	 2A2K6eNx6H8TcKq7MTIziVhaUTdd/BQR7VNhYv8k6lhe8/M4LM/zNl722zykYOtb8PryX
	 l3rClRYjb7WDp/vrGRsn6+Q0zaIHQ383w787khjk3t3e3zM36W5NcpR8mhQS6vUftJF8V
	 zG6UQrAdgJo9pkpQRYMB0M8/cd2bxVfMTaESU4Ozp2yYm66j92p0FmOVwWC/abPScCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935862;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z8y40MwRr2dTNFBDcUcwrkGfjrnz0TmbEcxUGlW3AY8=;
	b=mZ8EtTziSPDeGxpSrkEsC6pixxn0i2ucA0N1wZd+VI+hAZcuPrcTudftL5FvBYvHBE7U
	 uP5qvQOPttYyOrzke0GzSalHVkAS/3bNgzOxQbxFZnApP9px3b8TPxmhpTVIss0+L944J
	 GdsOXS2TBY7KtrPh3c7YrfAnL3j9p1BPhXgPKF8Zci7qEIj4trO8wlkIMHMemXix+fyyk
	 27zSlqqpufEnmXw5OgrD3DtwvvFsFhH0xl8/x8MM4IfQ/3gZGc+XiC5E6AQLsLyQ601rf
	 abJ6pC6v6W5i+uKYd94t0kqTBwjOag6c2NIJ8dXjxjssNPaLFEb+GE65IA8xwL8T6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFlE0iF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E05F606A329
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 20:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICFlE0iF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7971F00936
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 20:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935862;
	bh=z8y40MwRr2dTNFBDcUcwrkGfjrnz0TmbEcxUGlW3AY8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ICFlE0iFsJJM+ZjCdDFv4CRc69kK8ww/cZr/VznBEMwGdCLqM+5hy/1gS38UYnlwc
	 HTWN5Su7fqueqdUuHQXZNG0ME/aoaZwNGoisop019HvbISvWtZvX74/8H7uI4PlLwu
	 g616Yx8TTlFVtEide+lS3SELVK2Dd5E5TYPJnmuvbE/DDlbWTqpTFNrx5aqpko1OTB
	 bl7FI/LNwzg2t9ySE4lFKDYEMgqHYf9o9Wn7Q3JQvh8ZBjZ84ONqaSnPaK3lNT/4ko
	 gQE6X4b49/bRA/3nyLwH2gMe1RWGmDJf1RIdeE84PxnfrDKw+clJ9soHMm3fQ6bBRH
	 WYpX3WT+QKzYw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso2433081fa.2
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 12:51:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKTnQqUFlNkNZa6M2Kou9FKWFbricbRfbfx8gv9/ltxjeZUW9UL4FGJMRLs0GQ41ANOhOHCPlvCpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ9RCiHtAvYe3V11p13k9QT9uTuFdAx+jUo47iwcMkFATT3wYv
	OZ5536VVNo2Ju3SycTk+ZQunNuArMECXzSMXuIWe3ZIkfDguPakzQJGsEK5R61xf2k9GsDTQlKl
	BW1njrFxT+5Kw6cbMmBB72pplBzq0pVs=
X-Received: by 2002:a05:6512:a87:b0:5c3:239d:57aa with SMTP id
 2adb3069b0e04-5c50552ad44mr98800e87.37.1796935860785; Thu, 10 Dec 2026
 12:51:00 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-5-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:50:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLmjhoDcADPMU=PtHxo-UMYAVJa79ZJfEtUdHfWCw3sAvg@mail.gmail.com>
X-Gm-Features: Aa3M54r1t9myrqfymdeaOCyxUXHNeHlOqRU69w_uPHBKAg3hCp2ASfnl8qiZMvU
Message-ID: <CAD++jLmjhoDcADPMU=PtHxo-UMYAVJa79ZJfEtUdHfWCw3sAvg@mail.gmail.com>
Subject: Re: [PATCH v3 5/7] mmc: mmci: allow variant init to return an error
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

On Thu, Dec 10, 2026 at 5:44=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The variant init callback can't report any error, so a variant has no way
> to abort the probe when a resource it can't work without is missing.
>
> Make it return an error code, and abort the probe when it fails. All the
> variant init functions return 0 for now, so no functional change.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
