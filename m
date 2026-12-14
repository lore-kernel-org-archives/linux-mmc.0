Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262939;
	b=2U4736XyJrf7WXcNIa9ZvtLEIp9ykpFk1mI6dGNjhvDU4mJfcN/YP9YAK5aSsgjULW55
	 Em16QgeVDwv3kXfI6VhEIXaJKESumjR3hGhe4DS7XxUXo1OTnmqq31ST3G/LkU23lou0u
	 dxLPAzMeWbwoAo1atKej107W+b1Mfn9ql4AJAPCC6POwC3Bk7FPbcBclL3uj86tJswgCL
	 j62wMT8RzrClLcxak8x+aVH5T1dPa+KFz4Zj6in8CNgyRSCFkTh61uLxSNtJ/lokHqNZL
	 LBuhiXyij3eKN9MFdH+zlEGsIfXF8yw0Fhw7G65YEWhBgyWaRve92OPS9lSnUHY17UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
	b=R3lMpX1XTx5i425cATBUBE1zPfbwT+GhxebJl/bstd8NXOt5veeZ0oxyXX3+kD4XLpbY
	 wmuXoquud6RCWGjwYyCApLFl+HT2KnPf0TQTQ2I92WjbRkRu9+I/jxVw2/Jn2ryd9hzPJ
	 lPg95P9pEmiGXPIP9LJIIfhAeU8Ta+SuHs1fQuRiEyrMhpI2kd0hKQjNm7Mz1ws6AxdBE
	 G+H8ITcIOV529s1P9SYRZ3CtSxGi4wYqmc/UQpEx+MfqzyGDlviZCyM6iGXmAZ4pNGR4K
	 OGxUqewU4sZ94lxOmXNOSyQ77sXFuo6feXOpQ9kIPuz4GDkCE/pJh6jQaJFDxj9taZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X+1T/Ayo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A56606A327
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A56606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+1T/Ayo
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so2187389f8f.3
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 07:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262937; cv=none;
        d=google.com; s=arc-20260327;
        b=JryhNQ+Jqwzo06UDI4IxBMnyM/TiW3WRIfluG7da5iu4FvdnE276NeKb1gAb/yHmch
         D/zdz3La+jH/DKdux1RS8sFEwgwOrki1MtiyyJGVzz+s/dljEQBNHgYJd2RdbgS/k49Q
         3Tmat/OhQwpGgvSprWHT9f8gGj+QQZQlZG88ZNzkRiDBAI32A+CQHtg113WBySDgaFkc
         aL0ktoDxkarh57vdAjUsZfppr8KPeLH5KfnEfZo2b9p8dXoJit/8bnSbi/fQ0kuoepaX
         hKJqu21Fq40qFpydnrte3cL6lcAhDuqX1lZZxRRqQjyd+g1R6pqiw2cfPR4tZ4X4V84z
         dWrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        fh=pW1WIWmje3ELAU61I27xf91FjoTLzoHI01pGE06b/Ss=;
        b=fbKKuiC9kL9l3iNs0wajY0nLx3jwNu1Bc41ycUuC0pSb+fismfaMT5gXrRZSy81PxG
         jZh8J0iA4yJkoGmoaMbXzc759Md+McYT2KSiIJN6iTB3EHSNm9/NKMzBxQ1cE+7AfWlP
         sYJkrIh9TzTd/7gxPtSjOzo5Zo2smNFwE6CPtk+331r7cgxdmKxJWqtPuG7QEmkGE1dQ
         456am3tgEffF1HYwGXUdU7SLksGjjDLRgrU83dVidt3o0vqMvIy7WIP7rLcaj22KBfeM
         zeQZtENuAfoWo013vSLFa0cHNTi069uFXqxgL3cqvoOIVU+QtlVQeJQ4jdokzKsUmpVw
         iorw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262937; x=1797867737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        b=X+1T/AyopLBGK8X5UY6n4Hm40RvFbKvKDrfhTZrQWsTlssJJn1DPZUcd966NsAAn2M
         i6lJrT5DP1zt2WJUp8jXyx247ipPzq8ysovDc2FMKv8A2pqHV3Hguoe7I5CSdyEUo2ta
         A5QPrxaDu+xIeaEkuxaQXlt/B8Z6kAZLfaPracJX+uL6RDJhn/PpDMlDeV5csto+eC6C
         Mj0mjYstiXZKwud/GPoU/XAk9Tg7MtnRD9aanFZSEL+/y/8SLQnxM+dqmY4f2F+EwSMw
         /cUl4gYKkfrYDDTkQ79hnJtrrrnmSpgyATxL6qeO8Z2NgB45cEFPmqF7wr9HIqKuAxXb
         CKyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262937; x=1797867737;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        b=P/qRimkjzrawFFUgHPvwLX781ECQtKkC+ds8VNUTwiNyg0Ypudte+aqP8kqy9Zj8Nr
         1Eoc2WRKFLlQ4g79yyFX7XQro+cyH8JAFmsYyj6sWK55+noTLW5kBwx+DFMbHtolnrdf
         Bbm+wuJsokqsGDVJOnBi56pyZ9cQ17WsepmCB8BSpM5c1o9K/Za4Ay2mqgl3iVlm+8jU
         Jx9IAa85IBiJ3WXIpefZUBhrDoGLZftJxSbAI+1XbY5bAxe4uLZpFJdCJPOKjc/+6VSu
         4KW8mueRYOXVr1pjMoNw0zsiOfRva6yPbQA8UevEtRD98/vsyVwhqhyYD5Q168EXXDd+
         LjHw==
X-Forwarded-Encrypted: i=1; AL+hErHeX4cH4IqK37X1GgEyoJ1nlIMCahIUY4L+ZV25O4akNAIixv61Yo39fQDaT20i+M7gYY3826Ka1U0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUGo+xpbXorONAC9z0BBzu5RG5aIYzyO5591BchSV0MCNc9joG
	19FbfWAO0Qp3iqmVpnta4BEv9l19R8fOyOhZydi+QbuWw/gv1xi3F9FfV0C9nFRmmJxeTQQvXo0
	UQRBNxxGsJZpxW6JUjO3bpJRuh2f7xL+Q/xCM
X-Gm-Gg: AZFdTZcCQm8vJ7IpiQaSpbjG9kdX/7/KLuwDa7xr2rTNMlmTLmJhBnVYWg13CyIL6f9
	Y5U6lWE9OWF2X35AVzjWWn11yeQ94smJ+ruXB5zxQTrohU5sSx7QKChAaOq4OjPdzyo+NZu7bKn
	NOeTZov05t0tRIrevz47ZZLk9U1zUsh7qaVEfOvlrROCvxyQtlsApLvNrMGAMukpEruU7fOIP4f
	fgufFVMnyfw660YCeyMdVBlR1g98tjrg/jxnzpDoYKdKFVVMpk5/X7Soe6lpdx13zpvQdo6uKo7
	baGxMS7Atrbd94m027LpIQTEtl5zMzDydjIX4Jfr63lN8PR4R4JKgdNT0dDdKoGmcoPt1pLPde4
	rqxz3AyV4CWtCCmLeEQRviRFIJaKrB51f9ks1SQIKTeCOPj3FbXoFnn2wPlgE1e92kslFgcO2MN
	i0KD5NQ0KkLeLJLQM=
X-Received: by 2002:a05:6000:1868:b0:4e4:b28e:f15d with SMTP id
 ffacd0b85a97d-4e55bcf1d25mr11179014f8f.48.1797262937216; Mon, 14 Dec 2026
 07:42:17 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com> <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
In-Reply-To: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
From: Wong Steve <shyckless@gmail.com>
Date: Mon, 14 Dec 2026 23:42:05 +0800
X-Gm-Features: Aa3M54qTCJBFDMefZp5DV0_490gKnBtpGHypOmcOFYWBY3lscacW0QKN6MHxdEo
Message-ID: <CA+X8SdjtUTcPzGEWCttro2Hgf_de5w4sOJ3YkYsVs5-rMbqZSw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, konrad.dybcio@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Konrad, Ulf,

  On 12/14/26, Konrad Dybcio wrote:
  > Sashiko has a number of concerns

  I looked at the Sashiko page for v2, but it only shows "No regressions":
  https://sashiko.dev/#/patchset/20261127163447.238-1-shyckless@gmail.com

  Could you tell me which concerns you mean, or point me to them?

  While checking v2 again I found one problem myself. If the resume in
  sdhci_msm_remove() fails, the clocks are already off, and remove()
  disables them a second time. I will fix that in v3.

  Ulf, I will also use dev_pm_opp_set_rate(dev, 0) in v3. With a rate of
  0 it does the same as dev_pm_opp_set_opp(dev, NULL), and I will keep
  the order Konrad asked for: clocks off first, then drop the vote.

  Best regards,
  Suyuan

Ulf Hansson <ulf.hansson@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8814=E6=97=A5=E5=91=A8=E4=B8=80 23:16=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.com>=
 wrote:
> >
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> > the SDR DLL config or resuming the ICE fails after the clocks have been
> > enabled, the callback returns the error without undoing the clock
> > enable. On the ICE error path the OPP performance vote also stays in
> > place.
> >
> > The PM core then keeps the device in the suspended state, so
> > sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> > disables the clocks.
> >
> > On both error paths, disable the clocks first and only then drop the
> > performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> > never left running after the vote is gone. On the DLL error path the
> > vote has not been taken again yet; the OPP core returns early in that
> > case, so dropping it there is harmless.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gate=
d dynamically")
> > Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support"=
)
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested on arm64 (W=3D1, sparse). I don't have the hardware.
> >
> > sdhci_msm_runtime_suspend() also drops the vote before disabling the
> > clocks. I left it alone to keep this fix small, and can send a separate
> > patch for it if you want.
> >
> > Changes in v2:
> > - Disable the clocks before dropping the OPP vote, and drop it with
> >   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
> >   touch the clock, and calling it first left the clock running without
> >   the vote (Konrad)
> > - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed=
6569f@gmail.com
> > ---
> >  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.=
c
> > index 32b1bcba4..967843a30 100644
> > --- a/drivers/mmc/host/sdhci-msm.c
> > +++ b/drivers/mmc/host/sdhci-msm.c
> > @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct devi=
ce *dev)
> >         if (msm_host->restore_dll_config && msm_host->clk_rate) {
> >                 ret =3D sdhci_msm_restore_sdr_dll_config(host);
> >                 if (ret)
> > -                       return ret;
> > +                       goto err_disable_clks;
> >         }
> >
> >         dev_pm_opp_set_rate(dev, msm_host->clk_rate);
> >
> >         ret =3D sdhci_msm_ice_resume(msm_host);
> >         if (ret)
> > -               return ret;
> > +               goto err_disable_clks;
> >
> >         spin_lock_irqsave(&host->lock, flags);
> >         host->runtime_suspended =3D false;
> >         spin_unlock_irqrestore(&host->lock, flags);
> >
> >         return ret;
> > +
> > +err_disable_clks:
> > +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> > +                                  msm_host->bulk_clks);
> > +       /* Only drop the performance vote once the clocks are off. */
> > +       dev_pm_opp_set_opp(dev, NULL);
>
> Please use dev_pm_opp_set_rate() to be consistent with
> sdhci_msm_runtime_suspend().
>
> > +       return ret;
> >  }
> >
> >  static int sdhci_msm_restore(struct device *dev)
> > --
> > 2.43.0
> >
>
> Kind regards
> Uffe
