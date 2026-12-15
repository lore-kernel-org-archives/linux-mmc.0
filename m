Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358853;
	b=bXwQvTJ+eLNoknitVsJsY1ttpZkqRdsN2FzV4iEbwJbvZtWgzVyveYxmxjFoN/w1r6qJ
	 DZ9f+3731T8FhhvjCujYSlXDfJ1d/kAOS41pH5PZ3DTGG9Sjr7KjdkR377NGKua+gb6Eh
	 sHAjpqdGj0mCUdOq7RGSx80qxPnAXxCUVEkPMMeivEdYGADJvh2DQ10WOMOCVypdAc37X
	 jEhBd2sIURuHN9ei29r2QgexUIjzzSV+q5JYYxxjhhlbZ2NOOa9LkcaPyTOEXfNq04Eai
	 nsxNRbxfdDgf7Qmlnk/+CChpA0PR/9tEOKqx/iKl5v67bp3eAMo1Vn8W8elvpiVYuVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cr2HLOFZd0gZZwAw90wy9Dsr/wtLPOFLwaZ1bQ54GZs=;
	b=HGR5OUllZWHlgTWHQo1URv/24vc+mRy8LFidbRC6MgBQOVFWq/FP82a0uB3kz0A4IPUq
	 xx/xjKAksu28epOnmLZJVAznwdBiGjUgiN/2h/TRbYewUQ8ny63di516fw46wHouny0yD
	 3X5nU0F0evRvmFEAkMT2Aif7FQCUi6sAhd44csFg1vNQhVB39XV4B0XhG/qJDyaCJPKYC
	 BTcRICmOdl+XqwHNEO7szJ7+J9A/Xg8RFbP3LDQqN++i+y7d8/Rtz4vbbUtJi8l3ubgYx
	 lb9bmxv04jnDB7wYHeAr8qGfNfL+nQh4LCI5XV8aeHy9vfv7TCO6wEuioQdXxspraxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J3aMw+hq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8846D606A326
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 18:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8846D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J3aMw+hq
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50aaad19fbso136728466b.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 10:20:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358852; cv=none;
        d=google.com; s=arc-20260327;
        b=EPbb1NmpPfAsr5fFoOEAsoY3iQPZVraBKAyAlxY23WlfMRA9cQIQsLFTtO5LzV8eRo
         vQWGCtuI2dNHNYyFzfc846vegw9MpzJrKtSLffaPGNmg9LfaIaj5Fg/qP2JnVQuefZFb
         QLzlEOKd7CRw5bj5o25il/C+0ph60brkD96AX7R2lQoG2hcYMCPTNLIuP6amQ0TYlp/n
         9bFTeianGDC9bYq6uKrOtxrguhv/NT46SU5By61GE/Stlg7Xj/QI5OXr8h7NyQijVcIK
         bnBs8eA/Cohv6XYnheF0TKuGPhLfPi9opQ4Puz6teHmg0aeBaFrltb4Z4vsY6zAP/rny
         tmdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cr2HLOFZd0gZZwAw90wy9Dsr/wtLPOFLwaZ1bQ54GZs=;
        fh=9lOJqZj9Ry2oTpOAn4KQNMJJQ1nL36SMBddsC8kjiUk=;
        b=nwXPtnXyk6ZU5QALNxXlLIGxcygkajdmTM55raoclh31Wjswyn5KX7cUFHV/Kob8K8
         N2rjPJlqPg7GZoOwRkdk0LGZBspQXua318GWA9ZsCb6QeyEVMdjaQPmm08ClJDLKHD/W
         KDy2pAhekyIcrYKo93SLOt/jxO3nfF6YS0UCkTvC2d4MuTcVnlWMnki2QXuYDuzR1Ghi
         EsBzJTgMT9jwEpIptNw0n+zDBccBJF0+Q85gj7qVCKN2HLlZeSaOViGFWhxTqMtxuYSo
         tcggFy5b5KstEEChRk/+HRJGblJQuzhWgKAwZpS3/r3G+fM2gS6tbJzs3kLx8J3B6IXg
         8hQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797358852; x=1797963652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cr2HLOFZd0gZZwAw90wy9Dsr/wtLPOFLwaZ1bQ54GZs=;
        b=J3aMw+hqTaywgXU1Gqlh9j9//z1p/lDALWOObxSpXglLLaudXPW5ETDLtgk4mScZb6
         qqCeSHg5wB2mj8NBOZ1+PHYNaRMSlYBXLOp4DlktnahEuofZg14U9cOMG8alb2ebvlQr
         +kM6uGZ6bDHKId/Q2ngvj2dino1qGFgD7ptapLZF9cIf19xkuMFLvcNuTEDIBanRWbos
         9j+WuNGQMvXkph95RP89mQ5qStjGpZUML8OTOlYEcWfdx89l6NiwVhBKFOOz8HMuU9s9
         MdTvtDqdFQJG3UoYYZdwKF9vvTSn5LkznZHY0iTJa9iZeeCuKDNxHlZ07+XHiOQnvNS7
         FQiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358852; x=1797963652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cr2HLOFZd0gZZwAw90wy9Dsr/wtLPOFLwaZ1bQ54GZs=;
        b=TtQQtYjDAzrG+b9T16n8pcyjIolibJpEtxqop46UR6JSPqN/HRWxwqCogkhezgBaie
         yZt9qR+US8xnIPPdoF4juKaenX36pz6wFkNIsz+YrUsWW9QVY6cXz1mQ1GG40O3Al/Of
         UkEdlSvCg0N75nbw9+lR3YHB3TGwCm0UId9yO6WojwksMh3ot1+kACLwbrabzi9oiNAc
         UdNx7E2eiMFPsc+YqdStU1pg7zpsVXXn7q/iiMsGcuwKsbSI8Cu5cymFyIsI6TTFFwpf
         tOQw4sa82ZnQSz4NlObnQB68q4vTcKtNPS8OFXA99krC9r/dapwArjZ3TR5t12e+yWso
         WYGg==
X-Forwarded-Encrypted: i=1; AL+hErGtLgSjfxQir2VLbrgKnBWtJ7oD05DmkDsz1IIWdgfYgRSw6jiz1lHZTkuAJDE64ozzqK3WX3YhCfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH3b05AYUf+hRtyhOXD72MT6cN3NVbZFauFbFXvrhCTsBssc8W
	e+rRgI2G8MOOjFOI63i9yYTnjCEpisTDG9D/9DIE6gMzp3+sMDqZW7AVfTA2Kj/08SX24X5Qg98
	CwAHV6MLV5BNiwsi0chZY/TuanhYw9xTKnJ8kLj6U
X-Gm-Gg: AZFdTZe4YC4wxJWQ0IvRw/WwbuJqg4frF2W8frUn6S3N+s482NIoyMn6/SLJu0UkeN+
	aoaRG2Dw/ztKC+qfi/ymJx/AHdzK1AdEK9IfsFrg6yMGXqAZ5d6etcz6XplG0GvEmfE0KhKqjtG
	koKen9Lau46gNu5mwaWT3yP2Yys7ET3eVZQuipZobGeExw/EazlQeDtUff36OAlYDGK+URgQ2Pc
	A9x/vf6afQztf1DDtmi+9mqpPL1Qp0hDnduqHXhqiVTA6GWn1TCd6mMDx+l9OltEcSOvr0LXfW3
	9vtPfIppbN3wtHSvAM2Y7/ABFiX752/BYNX3BZHbFNL1ZBHHMryRznUWZ7rQiSTFDfLqU0fWgDo
	/NFtTn1nvtbanw3O62mqDHLZJ5yQKQzdFXe24P0kZg+jKQkWPC5EMd6kMf33L0AVPO6HH3sGRUK
	5f4Bzxa4A0hoqP
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c566e63267amr38157966b.29.1797358851475; Tue, 15 Dec 2026
 10:20:51 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124182911.3886897-5-wusamuel@google.com> <20261124182911.3886897-7-wusamuel@google.com>
 <c0b9fcc4-7cd1-4c09-a0bc-226805b891aa@rock-chips.com> <CAPx+jO-YeMt0DAUM0Pn9Wk-fmVy5RG927ioZpHt7nOELDNx3=A@mail.gmail.com>
In-Reply-To: <CAPx+jO-YeMt0DAUM0Pn9Wk-fmVy5RG927ioZpHt7nOELDNx3=A@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Tue, 15 Dec 2026 10:20:39 -0800
X-Gm-Features: Aa3M54rTj7bIL0pga8TvQxg7UoxpfMN5kCrDdw2vs6l858R3-6zc9E76lN7CAMg
Message-ID: <CAG2KctrM6zA8x__7u9TOovfYJOfE112naKipHK4YzYV9Kfeupw@mail.gmail.com>
Subject: Re: [PATCH 2/3] mmc: dw_mmc: restore IOS on runtime resume whenever
 card power is on
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Ben Dooks <ben-linux@fluff.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, kernel-team@android.com, 
	linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:14=E2=80=AFAM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Tue, Dec 15, 2026 at 4:30=E2=80=AFAM Shawn Lin <shawn.lin@rock-chips.c=
om> wrote:
> >
> > Hi
> >
> > =E5=9C=A8 2026/11/25 =E6=98=9F=E6=9C=9F=E4=B8=89 2:29, Samuel Wu =E5=86=
=99=E9=81=93:
> > > dw_mci_runtime_resume() resets the controller, so the I/O settings mu=
st
> >
> > Yes, it resets the controller but dw_mci_ctrl_reset() doesn't clear
> > the io settings, instead, it only resets FIFO, DMA and controller statu=
s
> > machine. But if runtime suspend works together with genpd off, so all
> > the registers are cleared. This's a problem for !MMC_CAP_AGGRESSIVE_PM.
> >
> > So, the change itself looks correct to me.
>
> Thanks, I consider that as an ack.
>
> Though, I am still puzzled about whether this should get a fixes tag
> or not. Either we haven't hit this problem mostly because of luck, or
> because the corresponding platform specific PM domain drivers don't
> support full power off.

Shawn, please correct me if I'm wrong, but from code inspection it
looks like a narrow case that only occurs if dw_mmc host uses runtime
PM, has switchable power domain, and runs in DDR mode.

dw_mci_set_ios() gets skipped in runtime resume, but with hardware
reset UHS_REG reg is 0, and that is already the proper setting for
non-DDR cards. For DDR cards, bit 16 needs to be set.

So adding the fixes tag seems appropriate:
Fixes: e9ed8835e990 ("mmc: dw_mmc: add runtime PM callback")

Ulf, I can send a v2 of patch 2 now with Shawn's Acked-by and the
Fixes tag, or wait and send it with patch 3 after 7.5-rc1, whichever
you prefer.

Thanks!
-- Sam
