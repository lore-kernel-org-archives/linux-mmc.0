Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798738354;
	b=nwTJV+K6+OH3QTAFYyTQYHk8FvGv72VB28VL7MRPl/jiquHxmoW/42CI5QIndaoeg1y9
	 Qb34ntErXafPIZsS9hlOXlPbR5oulPRulDYKhVUhCWukjMl34MLqvlhgbkFAOOSyz596h
	 d9fBrcB/+jaLPv5jGvITQ+RRW4h/ek9984feRXby997lXcYpH3Pfc6mccLK8ZwafUtbJU
	 w1+T2P+VJzbvDwRTXIRy0sTudXAaw4wR7J5bayx/0/gAmySmB+fqDsNQ8GoDxf4iZF61j
	 WtV0DkJ/1ILb0d7h9nLbI1ulzW8d42fOB6NS6+bqVJvpHvT2+ODXPKfDB+BH2Nts5jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
	b=P5eyCri4Jg9rH9PsxRusrvbXVerkv2hFkfNUk9e3WCDWjlk8rBU9uHDmGnn4w9ydkaF9
	 wWcAjqj80QD0N/daaZozLK4nkyj4s4L7gMm5ateT67K7YoBxoJlSWpdcXOaZKn/imlOCj
	 oYD28KS6nzuLSHQO62oO0dQr6JDSaZ6RaItIaRxFyv1U98uR/FlUVdmn5ZNR5PceP8EOx
	 keRywn0PukCyNbnaSfUrg1YKvi5rMSVT42KzP4X4p1S592GC/JEp/mEq4WFH6ngHiF8Qk
	 Rss4B1onC+i78HXYNlgIHzNdudu3RK/jUBnLFgqfis9oQ0YzHnwgXkEs7m1Iu+Yl+KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGn8tzC8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D911C606A683
	for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 17:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D911C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGn8tzC8
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8e3244f6cso76662307b3.1
        for <linux-mmc@vger.kernel.org>; Thu, 31 Dec 2026 09:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798738353; cv=none;
        d=google.com; s=arc-20260327;
        b=isZFa2Q1c/WLITxNPSWKAPFXEYnFjtmwTpQDmauiKLCmcjfOHukO6UEqsvxJdQTYYR
         J40xUUFXbqm9CKZXv9A+8IP1SlORTN83MCcoX7jMyg/z5yXmpzSMEO/AOE/wT092SCGR
         ifuczjSRc9xYNTYpyCHCDxBEbIO1m0FdWo2olNHzCO2d6GApRDG4MoHHRTldyLk1smDd
         FAXQ3ZVJLHBkcCoN/f8OXAyKkpIQsLGfFT43YfK7vxRuwfjWfjDdLS+KxFguE7Eg7oJ+
         FZZ8JSLXNMbjQFzbtECd/MNrP/XtpyffgO7xcqfbNe0I/Gc62cOhbjB28ZncOH9pu+S+
         tPVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
        fh=ohY166gURui/9q8dQB3FAW172uggrQJzFXB9ABzwEls=;
        b=mNpXAqaTYVbXmkkf0i2Kq0hDtDj36wUrsFamRdCLWlO4IbBLxuGTgoOBRna24ofSED
         z/T+qoDby/wZ4itTGsLmy0eR+sqjQnEUZrXxNRHMtv1e1pzyFnqbU7F/7Cp+xwEIGElm
         /jrRundYXrpPa3gV3ghfGz6PyWluERw/plkJ2raHSDB/gLX3Ot10MA/+gETur/w98gAn
         XcLwMJ9NDwmL4Ob88o9qSiLbOQy+kVNXTeQQPPKaIgh/P7HrQ/VJzgoI/z7/M/MVNKzc
         gzZ7DlxpRCnwvk9jv2kCgesPbAV23pdZ1t0J/m8vgK5FUGTIiYrgCH2H+ZsZa8eGERv9
         t3HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738353; x=1799343153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
        b=GGn8tzC8zhzpovPoIU/HyW44z66NC/IiVs2MFESsi5lag3DKts7V6yX90ch7kYF/cV
         K0VXcy+klIQGtb47m/oeAN0vGF4E15gtZ7a4iz/BjKisgHPTzmjFKTZw9hEywwKPO8yg
         saNBSp8A7vIn1KtKq243yCAX9wyx6aYCoKtNm9cEiIs8jQGvdfb7UVNL2wVXEAbTLzUn
         Y7yYBERHoYdlLTWVyyObjP3GO+lMKgbnK0pN4tHiQdh8ztqKwWFIywaiRN5ptlqCrRP8
         EbGYvRxwLn9vtOwJTdzYpuaNdqG6cDjUkQnZpSGMPcJZ7bo5fmFi1HrS2J/OJfRwDjzZ
         zyGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738353; x=1799343153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
        b=ElBTwX2svkdzJG4PVbPD30sGYehn9KFwo7JrCtDJU7TABn+phsuhbWYH6zs3UvYaEp
         b7/clBQDsWaoeDmbZ8f2Sn3iLlcX0QDbP2qcLqPema9pmtFA8txOLEA0IfybaljRH6vx
         A9I++0xSXMzaVIhIH1U0olvJdDrtAiMKC+YqAa2afxl7Zkbwhlx9vUDGJmiuPl0zKHNM
         uE32WRmCO7few4nOe9aszT64o/0xXe3NAn4u2qG75wE1f3GSPMG9JzNbMb4vGcgL6AyC
         nX311HeLzJ0C4oZCo1SOEx4mQtGp8cnO9nw3ty3GYR+T7OqKdoqA0iS1e7JsihWKViZf
         6S3w==
X-Forwarded-Encrypted: i=1; AL+hErGjDZe5Ke4xvr0uNOY2yAmSfT4uMEymv+gK5yslFbNOBmW3bSYvzTXA2PBfKvKikSoGttsLLpLDkiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmvkOiCey2R76yyj4G376QNWDUFIe6Xnzu9qxfy35ympgeLFEm
	J92SYDVjLwuJrma9v0SACJSOq/RUi5ISg2ohyI6OUynaxUyf4UW3D6KriR0DUBppQaie94JUeiE
	TA7Uz/udxKW8dmr1imrAgkfjcecPJGUk=
X-Gm-Gg: AZFdTZdzf/WDtzdexZ0MiJPpold4ZWteGaAw/aNNVi8SWQBh1StZ9EbKuTG5gNynyAz
	NugFruJzR2eAEwNgYiEKoH+B7csUgUJkfI4WeGeUGmQMf7vzZGwN7hHngvjBaCGUMeQ9VzDX1mF
	O2hJ2/IM/xZSkKhawtFbg66faZWV5ba8REqL0e+yShuiQYRyEeDnT2GFoABFuJeDB4tEnychuV8
	Tyygdc6134XOhD2CWgjkSCFgpHuFdLjuOkacWVCpLTf4n6RQdbb3yi46eJ5uLh1x47DnADQ+bIV
	Kz1rytml17rN2nGw5/pOBOi1YrSVMKZETy6QIugF1jCErVuV3QfGvZJkigrAZwCb4Q8c+DF7oWM
	ihInSrihQ/ziSa/fYKmYjUrUq7wVQKPr6S8+z1fnRAIrkFjr07BVpbCUL3wc=
X-Received: by 2002:a05:690c:ec9:b0:8b4:dca4:56e7 with SMTP id
 00721157ae682-8b91935361bmr100193187b3.45.1798738352694; Thu, 31 Dec 2026
 09:32:32 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+4QHAwQMesW7cseYkESyOZB=EQWS99DX2eNq4xa-VrUkwtXYw@mail.gmail.com>
 <20261206234720.GA1295860@bhelgaas>
In-Reply-To: <20261206234720.GA1295860@bhelgaas>
From: Seth Coulter <seth.coulter5@gmail.com>
Date: Thu, 31 Dec 2026 12:32:21 -0500
X-Gm-Features: Aa3M54ph4ROBxg_ipsRz4hMiYzAfQRWmKQISZLfqN6JILp_hwk4o3hJBINRu0w4
Message-ID: <CA+4QHAzQjF+a921RPL3F3cE2zw=4+BQDCUR-AhERw_YsmvLzvA@mail.gmail.com>
Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13 laptop/tablet
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>, 
	Adrian Hunter <adrian.hunter@intel.com>, Bjorn Helgaas <bhelgaas@google.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, "Maciej W. Rozycki" <macro@orcam.me.uk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian, Ben,

I found a second GL9755 failure on the same machine (ROG Flow Z13
GZ301ZE). This one happens at boot, with no suspend involved.

It is intermittent: 4 of the last 39 boots in my journal.

  2026-12-21  7.3.4-arch1-2   previous session: power off
  2026-12-23  7.3.9-arch1-1   previous session: power off
  2026-12-27  7.3.9-arch1-1   previous session: power off
  2026-12-31  7.3.11-arch1-2  previous session: reboot

The following boot was fine each time.

From the Dec 31 failure:

  0.574  pci 0000:31:00.0: [17a0:9755] type 00 class 0x080501
  1.013  sdhci-pci 0000:31:00.0: SDHCI controller found [17a0:9755] (rev 1)
  1.013  sdhci-pci 0000:31:00.0: enabling device (0000 -> 0002)
  1.169  mmc0: Reset 0x1 never completed.

The SDHCI registers then read as all ones. Unlike the resume failure,
I see no "retraining failed" message from the root port in that boot.
The "enabling device" line appears only in the Dec 31 failure, not in
the other three.

I restored my d3cold_allowed=3D0 udev rule after the Dec 4 test, and it
is active now. BIOS is at defaults, except VMD disabled. The kernel is
tainted by the NVIDIA driver.

I have not captured the lspci config space in this state yet. I will do
that the next time it happens. Is there anything else you would like me
to collect then? I can also send full logs or test patches.

Thanks,
Seth

On Sun, Dec 6, 2026 at 6:47=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> w=
rote:
>
> [+cc Maciej because I see "retraining failed" below]
>
> On Fri, Dec 04, 2026 at 01:20:37AM -0500, Seth Coulter wrote:
> > Hi Ben,
> >
> > Thanks for looking at this. Everything you asked for is attached to:
> >
> >   https://bugzilla.kernel.org/show_bug.cgi?id=3D222380
> >
> > It was collected from a fresh boot with BIOS defaults, except Intel VMD=
,
> > which must be disabled for Linux to see the NVMe drive. My D3cold
> > workaround (udev rule setting d3cold_allowed=3D0 on 31:00.0) was disabl=
ed.
> > BDFs matched (GL9755: 31:00.0, Root Port: 00:1c.0). The acpidump has th=
e
> > MSDM table removed. Kernel 7.3.4-arch1-2, BIOS GZ301ZE.321.
> >
> > I also reproduced the failure in that same boot with an SD card
> > inserted (s2idle) and captured the before/after state. On resume:
> >
> >   pcieport 0000:00:1c.0: broken device, retraining non-functional
> > downstream link at 2.5GT/s
> >   pcieport 0000:00:1c.0: retraining failed
> >   pcieport 0000:00:1c.0: Data Link Layer Link Active not set in 100 mse=
c
> >   mmc0: enable PCI MSI failed, error=3D-22
> >   sdhci-pci 0000:31:00.0: PM: dpm_run_callback(): pci_pm_resume returns=
 -22
> >
> > After that every SDHCI register reads 0xffffffff, and the GL9755 config
> > space also reads all 0xff. Root port LnkSta goes from 5GT/s DLActive+
> > before suspend to 2.5GT/s DLActive- after resume. With D3cold blocked
> > the reader survives resume normally.
> >
> > Two other notes, possibly unrelated:
> > - "mmc0: Card is consuming too much power!" appears when the card is
> >   inserted, but the card still works.
> > - The kernel is tainted (OE) by the NVIDIA proprietary driver, which
> >   logs a flip-timeout warning during suspend. I can retest without it
> >   if that would help.
> >
> > Files in the tarball:
> >   Fresh boot:   gl9755_nnvvv.txt, gl9755_cfg_space.txt (after setpci
> >                 800.l=3D1), rootport_nnvvv.txt, rootport_cfg_space.txt,
> >                 pcie_topology.txt, acpidump.out, kernel_bios_version.tx=
t
> >   After resume: after_resume_journal_kernel.txt, after_resume_dmesg.txt=
,
> >                 gl9755_after_resume_nnvvv.txt,
> >                 gl9755_after_resume_cfg_space.txt,
> >                 rootport_after_resume_nnvvv.txt,
> >                 before_suspend_lsblk.txt, after_resume_lsblk.txt
> >
> > Happy to collect anything else or test patches.
> >
> > Thanks,
> > Seth Coulter
> >
> > On Thu, Dec 3, 2026 at 8:20=E2=80=AFPM BenChuang[=E8=8E=8A=E6=99=BA=E9=
=87=8F]
> > <Ben.Chuang@genesyslogic.com.tw> wrote:
> > >
> > >
> > > Hi Seth,
> > >
> > > > -----Original Message-----
> > > > From: Adrian Hunter <adrian.hunter@intel.com>
> > > > Sent: Monday, November 30, 2026 12:30 AM
> > > > To: Seth Coulter <seth.coulter5@gmail.com>; Bjorn Helgaas <bhelgaas=
@google.com>; Ilpo J=C3=A4rvinen
> > > > <ilpo.jarvinen@linux.intel.com>; BenChuang[=E8=8E=8A=E6=99=BA=E9=87=
=8F] <Ben.Chuang@genesyslogic.com.tw>
> > > > Cc: Ulf Hansson <ulf.hansson@linaro.org>; linux-pci@vger.kernel.org=
; linux-mmc@vger.kernel.org
> > > > Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG F=
low Z13 laptop/tablet
> > > >
> > > > + Ben
> > > >
> > > > On 16/11/2026 23:10, Seth Coulter wrote:
> > > > > SUMMARY
> > > > > sd card reader fail to function after wake,fix blocking D3cold
> > > > >
> > > > > Possibly same as (2024, unresolved)
> > > > >
> > > > https://lore.kernel.org/r/CAKfmkPK+T0887-uQORxOzb
> > > > cz-ZxBY%2BwKLYPRoiQiUfNhffQBEg%40mail.gmail.com&data=3D05%7C02%7Cbe=
n.chuang%40genesyslogic.com.tw%7C3ae3656
> > > > e1e584b97737808df4e36027c%7C4e753840bf6b40a19645185818deeb52%7C0%7C=
0%7C639315666036079550%7CUnknown
> > > > %7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJX=
aW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3
> > > > D%7C0%7C%7C%7C&sdata=3DXnK%2BZxQAPnKupmj72J0K%2FfhyxHM2vBO2K81K%2FO=
iwGbA%3D&reserved=3D0
> > > > >
> > > > > HARDWARE
> > > > > Laptop=3DROG Flow Z13 GZ301ZE_GZ301ZE
> > > > > BIOS=3DGZ301ZE.321-04/17/2025
> > > > > Chip=3DGL9755. ID 17a0:9755.
> > > > >
> > > > > DISTRO
> > > > > Arch Linux
> > > > >
> > > > > KERNEL
> > > > > Versions used=3D7.2.14-arch1-1, 7.3.4-arch1-1, 7.3.4-arch1-2
> > > > >
> > > > >
> > > > > PROBLEM
> > > > > When=3D waking from sleep.
> > > > > Sleep mode=3Ds2idle
> > > > > Reader after fix=3DNo errors after d3cold rule change + card read=
 after
> > > > > wake 42MB/s
> > > > > Log=3Dlink retraining fails, registers read 0xffffffff
> > > > > Frequency=3D3/3 in controlled test 4/5 earlier
> > > > >
> > > > > REPRODUCE
> > > > > Default settings.
> > > > > 1.Boot
> > > > > 2.systemctl suspend
> > > > > 3.Wake(enter or spacebar)
> > > > > 4."sudo journalctl -b -k -g 'retraining failed|regulator output d=
id
> > > > > not become stable'"
> > > > > Expected=3Dno errors. Reader still works
> > > > > Actual=3Dlink retraining fails registers read 0xffffffff. ~30 sec=
onds of retries.
> > > > >
> > > > > TESTS
> > > > > L1.2 off? Fixed? No. 3/3 failed.
> > > > > D3cold off? Fixed? Yes. 6/6 clean.
> > > > > Long sleep tested? Yes. 16 minutes.
> > > > >
> > > > > WORKAROUND
> > > > > udev rule=3DACTION=3D=3D"add", SUBSYSTEM=3D=3D"pci", ATTR{vendor}=
=3D=3D"0x17a0",
> > > > > ATTR{device}=3D=3D"0x9755", ATTR{d3cold_allowed}=3D"0"
> > > > >
> > > > > ALSO SEEN
> > > > > Fails at boot=3Dsometimes
> > > > > Every boot:
> > > > >         pci 0000:31:00.0: calc_l12_pwron: Invalid T_PwrOn scale: =
3
> > > > >         pci 0000:00:1c.0: mask Replay Timer Timeout Correctable E=
rrors due to
> > > > >                         0000:31:00.0 hardware defect
> > > > >
> > > > > ATTACHED
> > > > > gl9755-lspci.txt
> > > > > rootport-lspci.txt
> > > > > resume-fail.txt
> > > > >
> > >
> > > This looks similar to the previously reported GL9750 issue.
> > >
> > > Could you collect the following information from a fresh boot with th=
e
> > > default ASUS ROG BIOS settings?
> > >
> > > The BDFs below are based on your logs (GL9755: 31:00.0, Root Port:
> > > 00:1c.0). If they are different on your system, please use the correc=
t
> > > values.
> > >
> > > GL9755
> > >
> > >     sudo lspci -s 31:00.0 -nnvvv > gl9755_nnvvv.txt
> > >     sudo setpci -s 31:00.0 800.l=3D1
> > >     sudo lspci -s 31:00.0 -xxxx > gl9755_cfg_space.txt
> > >
> > > Root Port
> > >
> > >     sudo lspci -s 00:1c.0 -nnvvv > rootport_nnvvv.txt
> > >     sudo lspci -s 00:1c.0 -xxxx > rootport_cfg_space.txt
> > >
> > > PCIe topology
> > >
> > >     sudo lspci -tv > pcie_topology.txt
> > >
> > > ACPI tables
> > >
> > >     sudo acpidump -o acpidump.out
> > >
> > > Best Regards,
> > > Ben Chuang
> > >
> > > > >
> > > > > AI used to help verify problem and find repair.
> > > > >
> > > > > Happy to test patches
> > > > >
> > > > > Seth Coulter
> > >
> > > ________________________________
> > >
> > > Genesys Logic Email Confidentiality Notice:
> > > This mail and any attachments may contain information that is confide=
ntial, proprietary, privileged or otherwise protected by law. The mail is i=
ntended solely for the named addressee (or a person responsible for deliver=
ing it to the addressee). If you are not the intended recipient of this mai=
l, you are not authorized to read, print, copy or disseminate this mail.
> > >
> > > If you have received this email in error, please notify us immediatel=
y by reply email and immediately delete this message and any attachments fr=
om your system. Please be noted that any unauthorized use, dissemination, d=
istribution or copying of this email is strictly prohibited.
> > > ________________________________
> > >
> > > Genesys Logic will participate in CES 2027 (January 6-9, 2027). Visit=
 our booth at 36123 in the South Hall 2, Las Vegas.
> > > ________________________________
