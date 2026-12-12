Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797117871;
	b=pwncyrSiSqQrttiT1GuV53poFiLnIgMlOKu+wIvMQxvAQluFrHGATjIhgBCrMHWSqe0k
	 Hf7aXWUvSAsi2VHs21KAcJkJ5URzYVgA8vGt6IDnOpn8emT83Nmjdi64odmA8SFmN1Ptv
	 QohzHzxFIKGYc7sjPfVEo7w1VuWtMsf6un2SP1Zrt5zdR5ccky2xNPIU3avszXeVNPLtP
	 c8eXI6B/mEJBXIrv0DIDOyDSy2T57fsy4/7TtaNoMNKXu/1Omb/jHZQKdvlf4SiYGNUg/
	 fxo2DBpyQB+5WXrX88ldQScIPY66M0ZN722bIAC2cOMTcG3MFHG18LSbHcuAvTrRUEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
	b=5Hu+1oPmi7Ut5Q2qZD2kQ5v1CBt1RBcrl5/fDRdKxMpUvjYNsqlJJkv0CLdJuB2+rW6F
	 qZnp3OM93Oe7Zean39i48XBKW0oj3vFbcqPsCB5aDZx0PxXJVi4PobCV8xGR6m+0QcHqe
	 v9yNfQ57kNTohCjHwVo/dov32vDzFRO5XrbEuJ8cKMnzKj80AE8HEKpGU7k/z0IrMytnY
	 yYMLkkj9WDj62cd/tSasYnF4DfwUGsqbZnRazFyhM/IZLYmOwh83/+qBOqShbcv2gw7uw
	 Y5gvsyjkJCLQRoA4Bm1PlhhjCeekrRa0TJRSgcGTKNQI2W6vf+7ob2trnopedgma+wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=sKuPqjOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80889606A325
	for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 23:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80889606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=sKuPqjOS
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b595601695so19152167b3.3
        for <linux-mmc@vger.kernel.org>; Sat, 12 Dec 2026 15:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117869; cv=none;
        d=google.com; s=arc-20260327;
        b=UouwyW9dDceD+hOr1ydpMxDntJ+9SgCTCTgDqRzVEhHdWfW9YvDu2KAJrrdcvUSZ8E
         HW9C4Cg7KqyDXQ+FiOnfBA8rTQzNo7lR8byQmdT8GifRTRCUy4edwD74vad4ASRxEgiE
         D9o7YwzBo9pQM9xe50kxMyBCKyw3sHH+jRGLV23/Dnwfz2Q0cQ8qTMKGSNg5NSS0YnHj
         3dKWSRDF9q/WIuJk5gj9PF3Yc/UAbbTf77H4m7WwpH3AXSvC6vg19/KV/+KPFYyyUjLk
         vMKE8+cQNnEkePRQYA+I8yiNU/lmyq3iXLoJsbCtd3ESVmjop1cB9PLIoKhYKIAaijWv
         2ZqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        fh=GGaHi/S+JMNbhHiloJnBTKNbQNc9/OpeFI8gg5zt8BY=;
        b=E9LQey3cPrnfN4PF/tn7CN+ZvRzwuqSy3jHS8GVxp5tEOP/DKwS/jfJ5Uj/uqev19R
         uw6JQI0vgxhGl3Czev7u6CWOnfALAZPct41dhxuaYKlCVUUKPZ481w8U5D3Ws/R87zIA
         EB3ShPejrUdj0H3HN066nMdp5l/hhGRDE2Vk8qkChQX11VVOmJ5Z+S6VHHr+61dMdmug
         mwxv/5Tc7VKbEXrBgDDwIbVxjl7Neywh9lPEmJdieJDpsOYXGKUanpcDK/NvSVdOt9w5
         wkL/xLnvkNoYawzHcC1PMiUpiurgNd397vUY0iCvrWIgDkMiN71yD8vSFkX+f22sKUCV
         PMoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117869; x=1797722669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=sKuPqjOSfP1ofk50HrxZhrJBrmZmsfM70HjPiT6CEH56nvYzPEZ5NbVUfdy2fnF/FG
         Ah6C1xj0cYPCbJxWMbtV0wXu+6MtFipBNFELvByD0YXYBDxkq5/8mg1bpZJjOJm8RJjc
         MpTW3Rpq/UlgHtfGdXoRGs2qT2uTLp5mY+yPo+OSPl2FWf8+BdEQHW6Wfvy/PrAxSrFR
         34UpwZXNzSyheKxAjdsFFxxoG1T42E9r0eNRVZeGa+E4k2Sf+5kAa5OqKIi16KVX+Yzw
         G5ZsSHmGaUGzKnVzvUk4q+B5B7h3A8dtKIlR7KuTZdl9LP+xNxHqTfIDZduk5pXtr/CP
         7jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117869; x=1797722669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=snrSDjQ2D9qrM9HNYVAR9lFffWoUTK0Luejuz7ER/Q9ktMFcIAiEi3jh4Uveb+CdiS
         5ItCX6hv+TiaBcM7VB6mdCHX5sntYJDNzhqPYCEW6xNjuKwFNFGcE07Pq2ytiKSu2TQ5
         3zSAU80l/x1kIldvLc8RuNiSkTj/kJYh+a+G9qp8EMQ+t+pfE6n7sOdtO3pjrsG3cVr4
         9uOauFhwzBG8bwpfz1S0JFUvetxVfFCA1u1+J4rjQzDQmwvOr14Db1bIKg7JuWG0tXzM
         NSGvCoIJbWRx2qFa/mnYab9/zo/pXUhnExigy2EFjqRaaQVFrobwyhWElJrEdMkEIYcu
         IswA==
X-Forwarded-Encrypted: i=1; AL+hErFJpcmVnh31+K6i27VlUyuluAHOhAAFZLPCWGc6yq5g8rrEuYxr4ZcWmBfeYVzpJL58PDx/Agq8hCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmpbL/j0hlfshvBRJiUp8WK0EHwGZ+mAOCOTOWPauDthMLJvtE
	LfJXDC1/VRi/PJcAazp6I/kDy0+5fbKl9CuhvIzgmqEePv87CXcKV8K8BLxnUCY0L85FE6dO00N
	rNXB7D0o/3YhKcUKjQY1QBOBnil2N6U2i7feL
X-Gm-Gg: AZFdTZdB23ygkcBZb3H3alqE/VtXPdn9/4bcVCTSk/u+ebrPUpwmYp5WRhRM7+ROsH8
	LSDB5pH8MNPPCcjm9Tt7YjdyAZi1mbNlSg7x5OWFdyl9MJZfhaO8w8Rd1YXM9xJYtWF9WnSqu2X
	WkWQ+2n4Q1blepFQLeeL3LPfRU6s6E+thX6xns0KIpZwLJpLWy8Ahvbk98i9Ihc1wGw2bOUPd7N
	F+3YBbks/ZOMMMu09oTUn1zMwW2WpRV2wUSQaM9vKmcY/FNmax6l21PBYxF/eq91YRBUuX2u7g5
	6AImq4JUPQRH2hvyrhqNQW7JeJRsAcdO3Y+obEelADj8EPsGha7hlufjTF7zvYZjdjRpQ8R7EiH
	bLxJ26lBPGE6lGT4yBNL3PGWPcuikOeIa4PccLevMFTIt/YV733qL3+ex5pkUBm3cZS35BQ==
X-Received: by 2002:a05:690c:86:b0:8b4:d0ea:ca9d with SMTP id
 00721157ae682-8b77757369emr5032917b3.25.1797117869335; Sat, 12 Dec 2026
 15:24:29 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:24:18 +0100
X-Gm-Features: Aa3M54o4T_nK_XXZVdFKHUPvC7__uEE8sbJOrjs5VoTWCB44qccxH6lRqEEle-s
Message-ID: <CAFBinCDKt5px_Ot+X6VhtcTozmVjQKV4FJhWA7DGPkHmXZxhAQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:08=E2=80=AFPM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> meson-mx-sdhc-mmc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogi=
c Meson SDHC host")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
