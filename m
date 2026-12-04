Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796365249;
	b=F3yenEfNikOrACBr4r7KN7XN3IUGijKu9GAwBeSSJW4XFDSzw6RNQ5n5VyI6uM946Fpn
	 gzlHzGGwLChac10OaBsKnS2T1VvyshhrfXN1yZyXtFHXB/BNSpuHDTdK16XZC/wz/Z5kU
	 Ypa3SKB8ot8QmBVfKikk6C9FT1IyS7yTG0gukPJ0lS4WLp/+yg6pf4MZRRoIMBS7+1AtQ
	 xx0INHn4eDlwXW41S+ubKG7TvvUjsFl0MzPLbJ3JmU9rwpE65DvtgjbDRbG853zBgBETR
	 119nLqig0J/PJOBXAiHyM+X/+QLHeEJ+0xNjDqEuccDyoStrK0kmawLi9gTdZoUyz1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nq5dMdjey2qZPgWNj33CS3Pxb2s11PA98//LTDhRAgI=;
	b=yf/BbnFgnbX+Hm7EK/kKOMhz0265UEVW7dlqF2b7W9qEWsxTXMphLr59PDjGlL4th86U
	 w13eUpy3N/pXeqoUCEDdLo16JPmJUYyTAakDyR/AxWPt6m9uwPDLI/aXKT2Vmwh/j3AAr
	 2ZNxvKplvvi3qfantcbjDtcJdduhHxJPMWcQd3/SKJwFFz7741t5JznptraYzRgxuEdBD
	 9hsuz/NkU20z2OW5W3MvZaY7sR907A6twffYrPmImTSvHTtxJATc9/S/gXlBpBGTUL2hp
	 eU3pAfaSIvBorjTjRndfkSK5hToMvD2EYmEoBp+Tg8rcq5J9Mxjc9kWrg7Iq8q/hTJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da8Ssb96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6883F606A322
	for <linux-mmc@vger.kernel.org>; Fri,  4 Dec 2026 06:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6883F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da8Ssb96
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67be9601f31so514568d50.3
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 22:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796365248; cv=none;
        d=google.com; s=arc-20260327;
        b=VLs+iFrAJkjCwHAaixQhWfv43tzZqTVau5B7kGjBeK3SMOxHJB4pgz/5Zr0BkSh9NP
         MjlsLKJg5NPKTGjOkRAunLNFer/3t63HXSE/i96kAM9FdTZWFFtWu4zDVcbuubyaQzRX
         47cQ35L0m2zKc8X1hPemWlclK7Pzpq78xlf8YcfyPgvsOEHYHh8NsKBDrPzy+/zXAZcA
         HHQ5Gn3FwRBjGL51Jk6NqK6l40DrpCmc7ehmOGzIhWOiKUKhlqGn9ofRf5Gi2bU0FKvg
         hoKPyQdJ22gJP/KjnCN/iZpW3ZhUksWF22Weq4LZT6h1bFB6Sb6fLQQVwxXWrr1OP6IP
         J3mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nq5dMdjey2qZPgWNj33CS3Pxb2s11PA98//LTDhRAgI=;
        fh=A8rFE9zrZfuROht2Wcbgtkj780dklO/C5GITSk5neqo=;
        b=Ex7tOi7/wdDAc12cfvJpS4cghyxfMWmrHi8DyqjE4Htx9TfKN7moGrHVMJDI4nDk+h
         diX9tUNWbrED/3nSySg9otufQz3/0Z6AiQ++PzCNnp88nhMnGZ7FIdho7zMmOzt49zcm
         dLCSlz7Vs5c0nF9CGnRDUZ7erv2roSF5aCATNKl7ETIzMKU4pdLgYrwt54WOadAmfXL2
         pHsmdyiBdEv7d/RQP31SR9VuSVQhrjO5fVb6AbvrIhkhCc9j6FlHooaJabG+bPiLUdad
         /c1hCGdqPAagVnuQVAkI8xcfXe//jhXqG8WYpXqE93jVgUSKMHNlcRpYU5+ot4NmINWu
         JQkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365248; x=1796970048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nq5dMdjey2qZPgWNj33CS3Pxb2s11PA98//LTDhRAgI=;
        b=Da8Ssb963nKvpn/0bMsGig1y5c5gA9ZhPFoXdHl4QgvTpbZHFKkjRAcBQuV8/Gm83L
         NwAQv8JgNSC5jhCHRtHPOeHbBcpq9bBMrlA9zbUSkyxVzoh/hWhACJQBlIOspaTs7EiN
         US8nnj/o4oIbGRTtx4rcE/ZfD9zZf7pcvAJg6TSUpStaiqMDBtPTOrYZKnStyTfrXAdb
         1sfAlklSjzq1wHJZ6rwYDs2ebhzzQy8sD4Z9/Dq+CMlLgyG98NS+qjoHuWVe65CnG1nj
         GodPmZxTM65aQl6peLN9nleN5JWdUL7dIA0neK4+f8D1+ilTGa+dtHN6vzUcAWeedJ6M
         Hawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365248; x=1796970048;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nq5dMdjey2qZPgWNj33CS3Pxb2s11PA98//LTDhRAgI=;
        b=I/XQL6msHqbYVERepkmyqkVnFACLHA5O2URahFP8Lp1szURz9JV4b3Iom/OoY0GkCZ
         0nIk1xxUJqncSs3qZK28nGiRHw82CYOpmk1nznblVUHypWNXYd9EBYT6+FBUK0nfJ959
         f42mdRGR3dmY6qu51aHYovrRJjOizdbOCc7e2Q6iJ0SK96/XbQNjxlRpSo4YvbDVMht8
         ge3yfjJB6jZiF+3Jh1blvNbNkJRLg6rIlEmFfAXal6Nu1q5qpsa19DZ9g4gi/SJJdk9+
         sMzOBl+/SqZosf6ciS3Xp9f3BxBMlyf/I6R52y/pbb6KgAWayUnwUEu4NCzlgnOcjHT4
         FIwg==
X-Forwarded-Encrypted: i=1; AL+hErHiq/hkyKRoSBh2WC9pptJxXdn+PIAAR1Zg5k+YgS13aKTD82XH4aALs/Vt1jUQM50tBK52eB/cC9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb8zTUwPcG+lNs1kjc5EVqH7ATA61F1geVLh9CV3YmHOSR6OpQ
	AmfeIZtznW4w2/JE4cp9Gw3s5CXxOp9xYCEmWuIZiElVz0ySalFj8oziKKi1yGPkzALnV/AP2Px
	wOBOs7JlvBtFT2CkoqQU3fYkYgVq+xM8=
X-Gm-Gg: AZFdTZdP+cZaX/iPj19TKy0Lt3DaXW2WtBTSmU/rSrf6MFb1aG+zCX6iJHaht9wYdAN
	K1PYOr3yDTpDSf7RtJpeefAq8k4aH4RBuxhVzT9FXnFcK3eQv5g6F4TaUtfU+s2UBk5enN0oKpe
	+JWJG8aHyk56JyYVLFWHI5NwVbkSDtr1BX+HRP0ThOu+qeY4NXuWZKj/FpBLebCsiI1Ybsi2EXN
	1dZMiHKYflnIDOfM/zgP/0rcZehslGJ8ayS+dExnbkt5UfEHpvtbnEVq1hRXNiy8hLgcKP1ypkm
	oGZjq3Nf7CXKTAooGI9cIFRBao0TiNOA0CSpZQHczw/OSKPFzzuFF8PPSfn6ZdIY/l4eltTV8p/
	RHYMGY68/OMlY0qAfYtMGRqqMglp8PPjfwId69C7yTZOCgG8TWo+4xC7YRy1c125eA4jl9N+h8I
	8XGLUpV1DbZIBiC9M=
X-Received: by 2002:a05:690e:16a0:b0:67d:e499:b288 with SMTP id
 956f58d0204a3-67f6f1743dcmr568487d50.53.1796365248358; Thu, 03 Dec 2026
 22:20:48 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+4QHAyUNUiye3G1AZgCjM31_uiXKFQYCOXTKwwY=FH=+MW_xA@mail.gmail.com>
 <21079bde-2195-4762-8b30-f2fcfd4e1f6d@intel.com> <TYZPR01MB426023F7DB8EE0A212DF891CD74A2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB426023F7DB8EE0A212DF891CD74A2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Seth Coulter <seth.coulter5@gmail.com>
Date: Fri, 4 Dec 2026 01:20:37 -0500
X-Gm-Features: Aa3M54rAZp1gL7MrxxJryJm5_PaDtDzYt9PMO9BP8L3y8nt3TnPfxPdq3-UUUis
Message-ID: <CA+4QHAwQMesW7cseYkESyOZB=EQWS99DX2eNq4xa-VrUkwtXYw@mail.gmail.com>
Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13 laptop/tablet
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Bjorn Helgaas <bhelgaas@google.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Ulf Hansson <ulf.hansson@linaro.org>, 
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks for looking at this. Everything you asked for is attached to:

  https://bugzilla.kernel.org/show_bug.cgi?id=3D222380

It was collected from a fresh boot with BIOS defaults, except Intel VMD,
which must be disabled for Linux to see the NVMe drive. My D3cold
workaround (udev rule setting d3cold_allowed=3D0 on 31:00.0) was disabled.
BDFs matched (GL9755: 31:00.0, Root Port: 00:1c.0). The acpidump has the
MSDM table removed. Kernel 7.3.4-arch1-2, BIOS GZ301ZE.321.

I also reproduced the failure in that same boot with an SD card
inserted (s2idle) and captured the before/after state. On resume:

  pcieport 0000:00:1c.0: broken device, retraining non-functional
downstream link at 2.5GT/s
  pcieport 0000:00:1c.0: retraining failed
  pcieport 0000:00:1c.0: Data Link Layer Link Active not set in 100 msec
  mmc0: enable PCI MSI failed, error=3D-22
  sdhci-pci 0000:31:00.0: PM: dpm_run_callback(): pci_pm_resume returns -22

After that every SDHCI register reads 0xffffffff, and the GL9755 config
space also reads all 0xff. Root port LnkSta goes from 5GT/s DLActive+
before suspend to 2.5GT/s DLActive- after resume. With D3cold blocked
the reader survives resume normally.

Two other notes, possibly unrelated:
- "mmc0: Card is consuming too much power!" appears when the card is
  inserted, but the card still works.
- The kernel is tainted (OE) by the NVIDIA proprietary driver, which
  logs a flip-timeout warning during suspend. I can retest without it
  if that would help.

Files in the tarball:
  Fresh boot:   gl9755_nnvvv.txt, gl9755_cfg_space.txt (after setpci
                800.l=3D1), rootport_nnvvv.txt, rootport_cfg_space.txt,
                pcie_topology.txt, acpidump.out, kernel_bios_version.txt
  After resume: after_resume_journal_kernel.txt, after_resume_dmesg.txt,
                gl9755_after_resume_nnvvv.txt,
                gl9755_after_resume_cfg_space.txt,
                rootport_after_resume_nnvvv.txt,
                before_suspend_lsblk.txt, after_resume_lsblk.txt

Happy to collect anything else or test patches.

Thanks,
Seth Coulter

On Thu, Dec 3, 2026 at 8:20=E2=80=AFPM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=
=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
>
>
> Hi Seth,
>
> > -----Original Message-----
> > From: Adrian Hunter <adrian.hunter@intel.com>
> > Sent: Monday, November 30, 2026 12:30 AM
> > To: Seth Coulter <seth.coulter5@gmail.com>; Bjorn Helgaas <bhelgaas@goo=
gle.com>; Ilpo J=C3=A4rvinen
> > <ilpo.jarvinen@linux.intel.com>; BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]=
 <Ben.Chuang@genesyslogic.com.tw>
> > Cc: Ulf Hansson <ulf.hansson@linaro.org>; linux-pci@vger.kernel.org; li=
nux-mmc@vger.kernel.org
> > Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow =
Z13 laptop/tablet
> >
> > + Ben
> >
> > On 16/11/2026 23:10, Seth Coulter wrote:
> > > SUMMARY
> > > sd card reader fail to function after wake,fix blocking D3cold
> > >
> > > Possibly same as (2024, unresolved)
> > >
> > https://lore.kernel.org/r/CAKfmkPK+T0887-uQORxOzb
> > cz-ZxBY%2BwKLYPRoiQiUfNhffQBEg%40mail.gmail.com&data=3D05%7C02%7Cben.ch=
uang%40genesyslogic.com.tw%7C3ae3656
> > e1e584b97737808df4e36027c%7C4e753840bf6b40a19645185818deeb52%7C0%7C0%7C=
639315666036079550%7CUnknown
> > %7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4z=
MiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3
> > D%7C0%7C%7C%7C&sdata=3DXnK%2BZxQAPnKupmj72J0K%2FfhyxHM2vBO2K81K%2FOiwGb=
A%3D&reserved=3D0
> > >
> > > HARDWARE
> > > Laptop=3DROG Flow Z13 GZ301ZE_GZ301ZE
> > > BIOS=3DGZ301ZE.321-04/17/2025
> > > Chip=3DGL9755. ID 17a0:9755.
> > >
> > > DISTRO
> > > Arch Linux
> > >
> > > KERNEL
> > > Versions used=3D7.2.14-arch1-1, 7.3.4-arch1-1, 7.3.4-arch1-2
> > >
> > >
> > > PROBLEM
> > > When=3D waking from sleep.
> > > Sleep mode=3Ds2idle
> > > Reader after fix=3DNo errors after d3cold rule change + card read aft=
er
> > > wake 42MB/s
> > > Log=3Dlink retraining fails, registers read 0xffffffff
> > > Frequency=3D3/3 in controlled test 4/5 earlier
> > >
> > > REPRODUCE
> > > Default settings.
> > > 1.Boot
> > > 2.systemctl suspend
> > > 3.Wake(enter or spacebar)
> > > 4."sudo journalctl -b -k -g 'retraining failed|regulator output did
> > > not become stable'"
> > > Expected=3Dno errors. Reader still works
> > > Actual=3Dlink retraining fails registers read 0xffffffff. ~30 seconds=
 of retries.
> > >
> > > TESTS
> > > L1.2 off? Fixed? No. 3/3 failed.
> > > D3cold off? Fixed? Yes. 6/6 clean.
> > > Long sleep tested? Yes. 16 minutes.
> > >
> > > WORKAROUND
> > > udev rule=3DACTION=3D=3D"add", SUBSYSTEM=3D=3D"pci", ATTR{vendor}=3D=
=3D"0x17a0",
> > > ATTR{device}=3D=3D"0x9755", ATTR{d3cold_allowed}=3D"0"
> > >
> > > ALSO SEEN
> > > Fails at boot=3Dsometimes
> > > Every boot:
> > >         pci 0000:31:00.0: calc_l12_pwron: Invalid T_PwrOn scale: 3
> > >         pci 0000:00:1c.0: mask Replay Timer Timeout Correctable Error=
s due to
> > >                         0000:31:00.0 hardware defect
> > >
> > > ATTACHED
> > > gl9755-lspci.txt
> > > rootport-lspci.txt
> > > resume-fail.txt
> > >
>
> This looks similar to the previously reported GL9750 issue.
>
> Could you collect the following information from a fresh boot with the
> default ASUS ROG BIOS settings?
>
> The BDFs below are based on your logs (GL9755: 31:00.0, Root Port:
> 00:1c.0). If they are different on your system, please use the correct
> values.
>
> GL9755
>
>     sudo lspci -s 31:00.0 -nnvvv > gl9755_nnvvv.txt
>     sudo setpci -s 31:00.0 800.l=3D1
>     sudo lspci -s 31:00.0 -xxxx > gl9755_cfg_space.txt
>
> Root Port
>
>     sudo lspci -s 00:1c.0 -nnvvv > rootport_nnvvv.txt
>     sudo lspci -s 00:1c.0 -xxxx > rootport_cfg_space.txt
>
> PCIe topology
>
>     sudo lspci -tv > pcie_topology.txt
>
> ACPI tables
>
>     sudo acpidump -o acpidump.out
>
> Best Regards,
> Ben Chuang
>
> > >
> > > AI used to help verify problem and find repair.
> > >
> > > Happy to test patches
> > >
> > > Seth Coulter
>
> ________________________________
>
> Genesys Logic Email Confidentiality Notice:
> This mail and any attachments may contain information that is confidentia=
l, proprietary, privileged or otherwise protected by law. The mail is inten=
ded solely for the named addressee (or a person responsible for delivering =
it to the addressee). If you are not the intended recipient of this mail, y=
ou are not authorized to read, print, copy or disseminate this mail.
>
> If you have received this email in error, please notify us immediately by=
 reply email and immediately delete this message and any attachments from y=
our system. Please be noted that any unauthorized use, dissemination, distr=
ibution or copying of this email is strictly prohibited.
> ________________________________
>
> Genesys Logic will participate in CES 2027 (January 6-9, 2027). Visit our=
 booth at 36123 in the South Hall 2, Las Vegas.
> ________________________________
