Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297332;
	b=X0O2eAK1eX2wt9hKWZ8jZYYhz4VfMwMQNxb9f9xJuFrbsz60pzBZt+4UB9WoEourcLDD
	 rw3RwlP6tSxEfBqZL/77cnpkkRBxgC959H1qxp3c1NhQBOflkrcnLuMf9GITKPi/s0DfX
	 Eg3iajgu9tD6NeE0qErXuIH31/zGFUjbeqzEbmrjaqyrZpsS7hyU4PihbgsD9r0nAj6JE
	 xAFuAjmDnASXioZwAJIGXRvyDMvaAneNFUPiWmzKew0BOF8p2Cduj79Jh+f0Sr1LPQtiA
	 LuZOyYXz2IQeHtZAU4F7WzENxKsTsfRkV2H8tNOEz/LNHuSc/49D5LXoFmtpHnYPvPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0D8YFNI68JXo+s66j5Z2NPPBq3ktcnkiF9WM4dt7vEo=;
	b=JfCPZKxcl0/iTMnlGL6d+x3DR/M8oVfIlAUpMUstHXyO5ja8HSuuma0Xkgz0Nifl1L8W
	 Tn2eegmtnlpoPRRjJNNoO/DINRgos9dFM4L3hnAalFPDhywigVkm826Dn4EArxftDMs9y
	 lRD/BdTcJAvhaJ7dglWWCUxJQ4rBVqoPoLUVZGs/ZMikjEWoN6R7psJzEG0cSKZyjFPaN
	 f4JcZj1w9vRzGr/WmPwZmqfx/wYrab+NWUpTQfyqjklL0yRaqrSvdZuCnBEGor1Ui1RQy
	 6ACBGavz/Z5DCWdSjT1EJ/J5Zme/WfdjbXii7FN493xC6HrEwhHKlcU86m2hz9SECZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PbUBqMKp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7B2606A322
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 01:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7B2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PbUBqMKp
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559930c761so33982366b.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 17:15:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297330; cv=none;
        d=google.com; s=arc-20260327;
        b=mHYG6xxYmq9gdK9HiegVPXylsigvQPXm4q275ZQAMY7DMJ+uj4BGKJoyQuioiOUP47
         jqCKDPcZVFmtijyBqNP+8Cy7H+tX8tyeybMJJxHTsA6VCxssmFdanEoi6zN6l39bBe/b
         nqTu2NeRpR3TdmEdbvJmlt5TVI1rRQOUDEgEY96biQox0Fa/dskzzXWDX2P5LaOjzMhf
         JE5DPOYr9vw2YGPHOoZR2Yrm6EoBV21Ke7aeblbPAsxoh5vGmi9p8e0o6DEhVfYxuy7r
         quUMgZ+MUEmvR1ilGIFuyFf5egJ9Hj3m0p/CAx+tAq8u+dygF3b1sQoGqcvAZ5ncj3qD
         Ncnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0D8YFNI68JXo+s66j5Z2NPPBq3ktcnkiF9WM4dt7vEo=;
        fh=oGD8bCQMYAW2bsCfffbixPguEb9GrOiXgm1gtxjUxv0=;
        b=r5iGD7/hqYRL9BplZGgb+lu3KH9n4jRAddD65yEwcF77z68RPz5KBJQGjNfyKzgIbx
         97sPeT72C4bToBJDIFuDf+c4mmuTlVBy66s8heV8L0NQga3r40buMrTQrtAnYktmBwsK
         Ha9BzXRWp1oCvCk63//Myy2xEDec02cs59IrLWOdnwjVmP4d0isOPBsXnnhoyeoWm42g
         3dy+6up941R3eNnEjOkeqnzgTI82xnOOu2uiUzciQIgX9SGVJ2dSlQNR4vZgG8wbm2xP
         Q62mSWqcMK7acAHrASQO4X0uENc1OKgtUHS58aQps264ulzq59Jha649JYrWI0XZW2PB
         d7zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797297330; x=1797902130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0D8YFNI68JXo+s66j5Z2NPPBq3ktcnkiF9WM4dt7vEo=;
        b=PbUBqMKprydP6QzU6Z5YnQNiIseCHGj/V7LfsV3vdFGrkkUz5zvtWr6iUn0CUFF8gW
         HYF9vTGxHerkymtOvqe/GEtszra45+gIyFK3+q5cuqiNL03rv2clNvtZFN6wag1hVHd4
         VQqZZEINFNi3Qm4BGjH9wNLvt762SXG0k45ggeZrCY6BywJO7tki9cTnV3K4od//pdea
         EJtO+h6jVYELTtTc/zJWe4KzcyBeG05Cp25cQOAuwWB6OUZrrBnmcyKNXPUrHFK4Kxj4
         uHRX2AMwAG832Fe+0mBUtaZNiFzhwgrOfTdR6Ea9H+Vy7W8t2g8F2nO1VIu0l805dA/5
         SPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297330; x=1797902130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0D8YFNI68JXo+s66j5Z2NPPBq3ktcnkiF9WM4dt7vEo=;
        b=hS77o/5P1jzcmPnaFykWmm1gRXW1seEmP5q3oIwsP48b0ScwEAmSj3fjWdPRbBFD8l
         OdvXWNRQr+CP+xobxNJrfqIZo6p0nGfv5lXavCAGPwpBMrDkdDusaPUNJXXAuZngLAdy
         ztpLUdzVyukhzA7VN9Ip09EHJnI288tIcs0mwEVx+72tfvYnltZo9UCNgnLfSOmwi778
         jI6JmOa3kvOsDgL+Oafi7EcUiRJeoNXdPC8+fAvxAw5YkYHGA7tWiQ4NOOnV/84x2IjG
         0ZekO+mGYzuOncOR7WAW4FJ1q8G00jgZ2XgEu7nDyp4Y8O9m8QIBs85exFOxc58pnjWw
         XXEQ==
X-Forwarded-Encrypted: i=1; AL+hErFZPRNErDq+B7LXbLKsqtVfAwEphVKRLT2T2jNSX0PDZEpRch7GAL6VcnqNubP/XmYdCeXiMpcXHdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTvxI4yK62f2EFTeW2P+Jfr9A4zWhE3QyeeO9Z93BZg5puJRHz
	M8Ivy6SfnIZ6lTtMQspVW1fEAln2YYNWqEjcTvkat9BCvG9QonBk5ahOiA/NSh+g/7H1/a8YMyz
	We/bATe3IhmREfJMnS8qhnr1LHjNb/tBzh2uOtUUz
X-Gm-Gg: AZFdTZdMqAKa4jnuVudxSgbWiqRFvmKJYRy4T/UakrjLyvC7q7pndbSyd4EIO7VM8nV
	mgFwsHWACGmWaHfIx8q/5dCJtpoYcd4mn2o6qVTXDieDdFqEaYOI3QGrSE2zoBjCXW+oEumqWqx
	Y5tHL3hqQBr9TAQa7yc/2UMqoKULnhJaPDHF2PMM2pTV+ET2LKhzVmXr1aau0DvCYGgPs0puhDO
	DtpGmGId0TfzpEMlqmoSLyA8mFqllNCLKiDCVaxIFJXN6u5QOvWa0gE0VgH4h2ve60iGANN7LMY
	jnEfUVBbavGR6snqEA0bRg9m1AsppO1fkyocntF1cIaADQEC6HhqepCvlolxnbOi0/yN3VbY2Ug
	HcWkczlKXCOvRGaGD7Dp2v9GsEDRc60t2g5+kBhiw9ov2OquM/10CpeJYlpm6rrLXJ0lR4Ni0cu
	m1Mma8cIyaKcfQdhsM
X-Received: by 2002:a17:907:d8f:b0:c55:8609:1d33 with SMTP id
 a640c23a62f3a-c55f384f828mr575780466b.24.1797297329895; Mon, 14 Dec 2026
 17:15:29 -0800 (PST)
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
 <CAPx+jO_49seu36MmHVa6FV2adCLB7AB1C0HPK6wovq0VTVKX0Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_49seu36MmHVa6FV2adCLB7AB1C0HPK6wovq0VTVKX0Q@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Mon, 14 Dec 2026 17:15:16 -0800
X-Gm-Features: Aa3M54rtWbM16-KAf9wbQ1twVPn_tdq58E85A5AJffBDjSwWBGXV3jCwpwld3pw
Message-ID: <CAG2KctqH=qbwu-CXpP+GrWRMEzcsg-q9Qn5bQAU0RMdcgGR06w@mail.gmail.com>
Subject: Re: [PATCH 2/3] mmc: dw_mmc: restore IOS on runtime resume whenever
 card power is on
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Ben Dooks <ben-linux@fluff.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, kernel-team@android.com, 
	linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:29=E2=80=AFAM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Tue, Nov 24, 2026 at 7:30=E2=80=AFPM Samuel Wu <wusamuel@google.com> w=
rote:
> >
> > dw_mci_runtime_resume() resets the controller, so the I/O settings must
> > be restored. It does this only when MMC_PM_KEEP_POWER is set. That flag
> > is set for a system suspend and is cleared at the end of resume, so a
> > runtime resume at any other time does not restore the I/O settings.
> >
> > Restore the I/O settings whenever the card is powered, similar to
> > sdhci_runtime_resume_host().
> >
> > Signed-off-by: Samuel Wu <wusamuel@google.com>
>
> Does this deserve a fixes tag too?

I am not 100% sure, but I'm leaning towards no. I found this via
inspection and have neither a failure report nor the hardware to test
it. This should only be an issue on builds with patch 3, since without
patch 3, the host will resume during system resume when
MMC_PM_KEEP_POWER is still set.

> > ---
> >  drivers/mmc/host/dw_mmc.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> > index 2f60bf8adeb5..9e920275868b 100644
> > --- a/drivers/mmc/host/dw_mmc.c
> > +++ b/drivers/mmc/host/dw_mmc.c
> > @@ -3487,7 +3487,7 @@ int dw_mci_runtime_resume(struct device *dev)
> >         mci_writel(host, CTRL, SDMMC_CTRL_INT_ENABLE);
> >
> >
> > -       if (host->mmc->pm_flags & MMC_PM_KEEP_POWER)
> > +       if (host->mmc->ios.power_mode =3D=3D MMC_POWER_ON)
> >                 dw_mci_set_ios(host->mmc, &host->mmc->ios);
>
> In principle this means calling dw_mci_setup_bus(host, false), but a
> few lines below we call dw_mci_setup_bus(host, true);
>
> Are both these calls needed now?

Yes, I understand it that we need both calls. dw_mci_set_ios()
restores other settings, and its dw_mci_setup_bus(host, false) skips
clock setup. The dw_mci_setup_bus(host, true) call reprograms the
clock after the controller reset as noted in commit e9748e0364fe
("mmc: dw_mmc: force setup bus if active slots exist").

Thanks for the reviews Ulf!

--Sam
