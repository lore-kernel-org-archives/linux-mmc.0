Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617144;
	b=fFiMGUZ+L2FWv+d/MTmxagn+kYT/Q5MuXGZ2VZ3jJi6/vshNIEJXR0Dh2MHCBXIrLY8T
	 3+/aSRyajYojHU/PvCg2nqkZvWUq6TXL0ay4OtxpDSUKRPXUkCuE0oPsTdlN8A2KaGpm0
	 LDYr+IeWK1pbUTmPlvcCY3D73OPDuxRMUiypfepzhHpBNBBOMx9hd6Ji8Hts/YaAARbBz
	 MAMYs6zOw5PzL8CAJDkJXOFmMX2R6rhfQbQTwFwfDv0+XC/PhP9RmF/Wk+k2lx5Ud6eEd
	 oS+tOUOluWSDXpjuDSfeKEPjlgGbOhV9NOLAiv2/H+1JKi464aFHN9YEgB94VzbANbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
	b=PPxsfB9snUOBWgfe+seg6zDIwSpJzuKjU319fj/0QHxpNH1+4mJygwEkZkrCFtP4ZkIi
	 xEtaqVxWLbv1ZISz3VjMU2eM4K7LBojM8L7OU62iDVJ/c4LLHFWnI4if5+JzKYuq0iuir
	 pfideXUTbb3DS8zEvXjqOXg3MGd2SpWHcATLD/Z9ee6ij/2rvmevSqZVC7Pb7FVOrr76t
	 lPlXolIuy6jyUQOSOCliSjk+yp7hnvyvgmuBBL1GSSZax7SmIEud4bvaOMfEGAjx4pnRH
	 ThRDWmePKttbYOHKYh4S8ng7+bv/8SbO6X1DEQKuajsmt2DbKYe23G9dADt7da+VpSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Etw5dkI5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC43F606A31F
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 04:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC43F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Etw5dkI5
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67ede48c826so1818592d50.2
        for <linux-mmc@vger.kernel.org>; Sun, 06 Dec 2026 20:19:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617143; cv=none;
        d=google.com; s=arc-20260327;
        b=bV3PS/qgDpLFWgZiNIP+NdQixQTcr0Z8GxpmGqHNci6zd4emeIuFMxUawGJpTGNok0
         /IRmww/sGvyNJjM7XtV41qOps9+TJy8pIO8vGb1sT0UEgaEBMZ+LRwcB0OrCR86xHNvG
         sjrweHAp/8mY3EAkWi722Qo3O1YBF/Y9gBccjYkNgfAAxtelGsUFSo68l7LW+pYRQ5Ej
         tWu4W0Ymv53qhtorsNbbbinhY4xf9SciwAyAICOzSqSqq3QQsdmbrYB2vTHxT8wpZSKo
         oAZ9E+Tn9fMZs4tKYetx9gI8/FU9gDDt0V2AEjZxdpFtjXNoZOxF/KfPJndx4yy5tD8u
         X+Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
        fh=V/JMDiFo8oBaCXjSyos8l9zJENFlo36DVNrpTLOg0+8=;
        b=VN0pAAGSjVgPTFb+hA8qyRfHX+J32wiwkREYwl6r2veCQNF3Xs4ZVdZJMo58mxl63y
         qjqXnqJBMAYZXZsNKGUUNdZ+Medueb6uGzTswm7lno7iGUaZOtYMfvfXSaK6iEMAAMW3
         KJjC+8hQ5bo/rmPx24uDQyxq+hUl48Qyb18pqNLDeyprtCIW944wdWRovWBcGyNjVtk8
         P5V0RL/GuvE3DyzbBD0IlYi8ly+LxVnniPcgKHEQTAPRH0p4kiAQb3EeX8KpPsaJfdw3
         7TLIf2ToXDJkj/yqIOofF2zPS/7GmIrk+qB/0qxxAEUlWwPC408ccaNp2hk5lbNmB2ra
         BrRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796617143; x=1797221943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
        b=Etw5dkI576ctfDTn+C/9erTjxXmf5QXffmp2kKHlgRAewVCpm30bpZVrLXCzwQKIiI
         IUNw0ZyQek78ZQ7s87QXY7imnbXHvwbOhELjEj4m/CTQsYN9BzAFShax19320w7hYyxP
         QVEVnW65hqAJj+22ZvqeUV0Y04dR7gyKZWPr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617143; x=1797221943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQinUglldhFWQ814MEO1Zt+oWtwonaznS3BW+q+BWS0=;
        b=KCjZoTEIrT43VaUK2qK2szr1XjIsywB+/OnXigT1VS4mo7pNjDVw+yfs2hDX0VcMbx
         1S66mWkiHD+NlPf5Yyi0ErdKBvtz1hcZNZaDWgwuwn+7hG4NAIKd0dqLbpQB6yOdH3CI
         eNnTDaRDL0mA1CpwDET7pWpoabMsd012yX9rvpwGVyZUea5yJN0OO/hqnzLGxaS1Gl7E
         PZNoxEbgjSHM+mErktRf4vrzm8hRg7SnV4w6DY+/tcUp7VkRBwGHsyjjryMsLKFYt9Qu
         QV/wQAwoDvFJehjOG3p1urs1QjD8atsVmanEfd7Q3qRXnnP1NVrzyRZEHuDrbRM05u4y
         Gbaw==
X-Forwarded-Encrypted: i=1; AL+hErG6fINDBuWEq2ukwyTEduu2gCLCKxg6RoI8ihRFXbqRRA9kFBewBy9G73VIJBziyHMZlDaEl2l8+Ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV/B2vBTmGEQIN4CdZo4IcpqfVaF21c0WfCF4bDz2QX9a/WhF7
	FptfJITWc9HH4SvX2a6EGfOt2fG2lc5grGMKVsDgVSxSEiCMJ8eQioxDVIi+DQOYyV+3fNgCxNc
	e8JFAqzB25ohBdlQDZohCoYLWaregPGGtjMmPZjaR
X-Gm-Gg: AZFdTZdqDaQFjSLzE5c1SyqfGFIzJ1j3ah2U5MISO2mrLAcWdqTkv85gv3In8HqTUjV
	O7QbdXK+blqYJZsJUYdEdAx9GtiTbmaBpVN6S+KxIXY8+L1MV3fZU+kHj5AKGQRurp9KWoInwSO
	ocp4dSYHmSsTVXHvx8QfgjL38vOdRmDtVDizodZ4FFzcQDqBHlLB8ccfgH3D/pbmp/uUF2iG4Uj
	yaOqP8ivlmnE55H75FMutDaPiHCRBpWFl/2jqRN1DD1BkupyZ8w62WhwDcNfggwj/GAeegq/6Hv
	dydDc6KByArtR1B05FAFmry/P+bP44Dp2pfeQIsm0Lw+GVeO4oA6sh2FbzdlS0Tz3KYsqAJQObB
	olZYqvAqd1QYz4aZHRK497VuT5tT7SPDK8gGJbg==
X-Received: by 2002:a05:690e:807:20b0:67d:afae:b056 with SMTP id
 956f58d0204a3-67f72479943mr1895385d50.72.1796617142794; Sun, 06 Dec 2026
 20:19:02 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cqe-recovery-fix-v1-0-404b8d26fdcc@chromium.org>
 <20261201-cqe-recovery-fix-v1-1-404b8d26fdcc@chromium.org> <2627cb5a-a67f-4d85-8c7b-d8f8382ebda1@intel.com>
In-Reply-To: <2627cb5a-a67f-4d85-8c7b-d8f8382ebda1@intel.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Mon, 7 Dec 2026 09:48:50 +0530
X-Gm-Features: Aa3M54p_k1RXfoV2BrhhSXpMWgcvKrtymFl6b23W2JNGUZMC3jzMBSQJMfEDL8w
Message-ID: <CAMdUbCOQvaVYSAGHgn6yraL-bWx-kPHxt8vjp5wzK_cYxjDt4Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] mmc: cqhci: Log error IRQ details and card R1 status
 on recovery
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Asutosh Das <quic_asutoshd@quicinc.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending in plain text for the mailing lists.)

Hi Adrian,

Thanks for the review!

On Fri, Dec 4, 2026 at 4:23 PM Adrian Hunter <adrian.hunter@intel.com> wrot=
e:
> On 01/12/2026 19:20, Athira Palliprath via B4 Relay wrote:
> > Currently cqhci_error_irq() only logs the error IRQ status, cmd_error,
> > data_error, and TERRI at pr_debug() level and never reads CQHCI_CRI or
> > CQHCI_CRA (the eMMC R1 card response status on Response Error Detected)=
.
> > As a result, production kernel logs on CQE-enabled devices only record
> > "running CQE recovery" without indicating whether recovery was triggere=
d
> > by an uncorrectable NAND ECC error (R1_CARD_ECC_FAILED), a bus CRC erro=
r
> > (-EILSEQ), or a host timeout (-ETIMEDOUT).
>
> What about making more use of mmc_debugfs_err_stats_inc() instead?

Two reasons debugfs err_stats isn't sufficient for our crash diagnostics:
1. When a rootfs eMMC error exhausts retries and triggers a panic (e.g.,
   dm-verity panic), only the kernel log (pstore/console-ramoops) survives;
   in-memory debugfs counters are lost across the reboot and debugfs is
   not collected or enabled on production builds.
2. cqhci_irq() already increments MMC_ERR_CMDQ_RED/GCE/ICCE, but aggregate
   counters don't capture the actual R1 status bits in CQHCI_CRA (e.g.,
   distinguishing R1_CARD_ECC_FAILED NAND wear from other RED causes) or
   the CRI/TERRI context correlated with the recovery event.

> > +     if (status & CQHCI_IS_RED) {
> > +             u32 cri =3D cqhci_readl(cq_host, CQHCI_CRI);
> > +             u32 cra =3D cqhci_readl(cq_host, CQHCI_CRA);
> > +
> > +             pr_err_ratelimited("%s: cqhci: error IRQ status: 0x%08x c=
md error %d data error %d TERRI: 0x%08x CRI: 0x%08x CRA: 0x%08x\n",
> > +                                mmc_hostname(mmc), status, cmd_error,
> > +                                data_error, terri, cri, cra);
>
> Might just as well put cqhci_readl(cq_host, CQHCI_CRI) and
> cqhci_readl(cq_host, CQHCI_CRA) into the arguments list.
>
> Also, we probably don't need to optimize the error path,
> so could have only this version of the print, and drop
> the 'if'
>
> And it feels a bit redundant to keep the pr_debug() as well.

Makes sense =E2=80=94 I will drop the redundant pr_debug() and the `if` bra=
nch,
and emit a single pr_err_ratelimited() with cqhci_readl(cq_host, CQHCI_CRI)
and cqhci_readl(cq_host, CQHCI_CRA) inline in the arguments list in v2.

Best regards,
Athira
