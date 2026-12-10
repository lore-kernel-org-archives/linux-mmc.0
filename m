Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943650;
	b=S22e5H/GEs9iqvI/eHYJyeA2RERFvwKABTMbzfLt1i7H9bPZHEH2Gakb8plNovwW71ki
	 z+6UUI9ODoTa8qYocJNTVRsZYSJGdV6ueo+N+PnM7T1zXNKhbyny733KljqNT4XYndI7N
	 SRXISCqqJCK41kTXa3QGWUucVu6JFluK+0hCFcpG10B3wpNLfcUpLIH8VeE7MmXhZid4c
	 CnrRTJ/MSdJBjL1XcXDoHah6xECSYqZa+sRWdb4LcehZvBXGKH4LvJEOnFafyJg8ZFwTx
	 eD1rG+XewTdBbA9gU3L/KDFi+8RHFjkqJlc78OD/+SipNszWroKGvICkbEInk+81d6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943650;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=esKJDKFXnb9aM1qcITHRV7qrENCHYQh/f4Il7/mnjsY=;
	b=z6Vab6bk08j6n0hjf75YZaXoLSfkN4eM+OWVH3TyzyS0ug8gEcjzdtjH8URw2StzqtIT
	 nF9X6w0r+xzysCuOFj8uWaFPWoyxXL29N6ZH8kIR53by1+qsS0alkVTWgSraB+PeIOH7a
	 pDxdatd+64DhA4yEDksM5ez0F/Z+TKVI1BW8nspKHwVxhPh1wXy2+T6zJWpf8qCazet1D
	 fjmO3pcEyEDLZFnFAyfjIItrHgCwkw3hW0wsRqsBbzoLUznvbvFLMYyPwGiPGQpjoLG+2
	 IS5DR8pl8emlJU1+8Vj7EsHRYlCAwIoHlm8J+f0DFrJDKUWqO16Y/2gfTyVGzcAk8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6nypmdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA6D606A31A
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 23:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6nypmdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB41D1F00A11
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 23:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943650;
	bh=esKJDKFXnb9aM1qcITHRV7qrENCHYQh/f4Il7/mnjsY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W6nypmdhy9rPSeTf+v7fVW2Sh5iFHYq/spQoiByfduVgWtZ4ySOyEM8liDRNAeBL0
	 05mOLgdXyTcvm4ekhp8k8kEZnWxc4SR7b6XVEAaVFwHj1rxHX3HJHJYf7xy/CiiDgz
	 H5l//nfU59W/qg5p2aEFGLQCvMSORliL7hUDrQ0fRWL/8njnqWmHdmAR3mlPdIhFF8
	 DFLPfkggUuj6XKG4RWCGFXrEREaWYscZyEQ3aayCr9jE7iOAwhDq908G+zrPqQ91Fz
	 Hdszk2gAg/O8C730rqOsaCDAAgGbHH8g03cRBFAaU6eQp/XbKAF9VziqNWO1N6AO4T
	 I/73O/Eg4F01A==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be4fea434bso5503e87.1
        for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 15:00:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjF8DkfF6OJb8kI4BiolOun+jPfSdPRhtjnODZpoS6rInbQ0PgZX6DnW0GQPCMxpP4Hlg1BHyaAEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoIhCErZckOv91b5jYKqf+vUZ89N/9Y4uDxzaWM/NJTsjyvNee
	j+Rox+jKcj6k/eQpfyUZTxpfkBP5qjT1uHp9/XWKTcpuiD5m2Hu6zNuH36GEUJEQbgrjTGybm+P
	N1Pnk5nbM7MzXt3PMNfO0sFnVtdmR0iY=
X-Received: by 2002:a05:6512:3f1f:b0:5c3:2502:b504 with SMTP id
 2adb3069b0e04-5c506d15ca2mr27187e87.9.1796943649565; Thu, 10 Dec 2026
 15:00:49 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com> <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:00:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLk7LFEqnoUaYwv26kq8MhjUt=zzwvcL8tdSbzU9KZsOhQ@mail.gmail.com>
X-Gm-Features: Aa3M54op5NCizewZsruI7ZBT3r1tFMNfgNOos3i4eUkcPHxpfhZGSr0O04c25sc
Message-ID: <CAD++jLk7LFEqnoUaYwv26kq8MhjUt=zzwvcL8tdSbzU9KZsOhQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/6] mmc: mmci: allow variant init to return an error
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

On Wed, Dec 9, 2026 at 5:42=E2=80=AFPM Christophe Kerello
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
