Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600842;
	b=1KrrgwIF5bMEVH/CccvFa3VOkPWp23o9108edZbn8p7h0mAeF/oEavXSrkbf2cXlexMd
	 8c617BJz0H9oiG3MpXnsNPWiLopoFFMvd7jb+xX+nwYzEf3Z4/2QI7Y23kGjD5KcRTN90
	 i5kS1ElPkDRf/c55xZS/TAy7/1mtvu2VlWjXOviPfGby1QBh8HVsBdBIaF3ut7M7FwagQ
	 5C/XHy62OE3FvcNVnmQD85VczQgPBVAOGt+tFkBdONqUNPi9uhqMP5MIXg2osTxEPUowl
	 C78a8l3xpW5xFTaOdH6gqxrcIBm+9fLQjpHNCPVWa5oolhM8QrqhclAIC2Yp2hagUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600842;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mY8hUKdj/nYnMkWsTu0JVPgSLWog2c4brz8Wqg3OlnI=;
	b=SJrksEerqQqdvT/uJmGWtDR+4d7311hFOvHXNNZZTe6vv7vEg0wgDudo0nagmcNMDo24
	 wU4s+h/UinwN0LYfW2R40bpnDK5dK9X8kEQc/dhAXoUTlpWPGi61q9TicDJHi32im1OAi
	 7onlLz0xxOXIH/54ZkOfUUVgN5eeaC8U4KMSa/P2l+R9O2y3tgP8o5XiXOdXARmTJY/Rp
	 4HrsPfvjaV75NtiHDdprCzq9Ug1a1rS2+RwQGzkROTR3frwWMe2jZuDuHanB0kPnzwHhI
	 vgLHy9o6asweNg+tNscQzLQs9skrPMPJeHWEVOXBu6igYW3JluSFxtTEXEEO8mgpacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyVwCiqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4193606A31F;
	Sun,  6 Dec 2026 23:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NyVwCiqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A041F0092B;
	Sun,  6 Dec 2026 23:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796600841;
	bh=mY8hUKdj/nYnMkWsTu0JVPgSLWog2c4brz8Wqg3OlnI=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=NyVwCiqEKLAcQ1Q/4Xc7pkRx2em+oNf60GwLfY8BdqwVCw2XiuQ3DkOJJgobc5cnS
	 guT+yVYmBvHEG21xXUj7AmfCYRwILPfO6YRPwFehPXaLpULgMIN9JR79TzkZt1lNpQ
	 vR4PfIJ1ouXXX41U9+50TCW5wB65vd/X2ZohiJQ0rwfCkJF+x8g5kl6h+Ap0GEKyaI
	 OGyko5Gbh5edO5LzVDJcMr7BYrYdWgyRhD6G0dYfmyznPQGLXFa8xXGpMuBfF2Ig3X
	 320NH4Vpn0Pfgj1O7HdnWKP1qKiRFD3bxaYT0b9FCsscsFpP9juSvMHQuATCUhDRxy
	 cjTVT/LzTOmMw==
Date: Sun, 6 Dec 2026 17:47:20 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Seth Coulter <seth.coulter5@gmail.com>
Cc: =?utf-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>
Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13
 laptop/tablet
Message-ID: <20261206234720.GA1295860@bhelgaas>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+4QHAwQMesW7cseYkESyOZB=EQWS99DX2eNq4xa-VrUkwtXYw@mail.gmail.com>

[+cc Maciej because I see "retraining failed" below]

On Fri, Dec 04, 2026 at 01:20:37AM -0500, Seth Coulter wrote:
> Hi Ben,
> 
> Thanks for looking at this. Everything you asked for is attached to:
> 
>   https://bugzilla.kernel.org/show_bug.cgi?id=222380
> 
> It was collected from a fresh boot with BIOS defaults, except Intel VMD,
> which must be disabled for Linux to see the NVMe drive. My D3cold
> workaround (udev rule setting d3cold_allowed=0 on 31:00.0) was disabled.
> BDFs matched (GL9755: 31:00.0, Root Port: 00:1c.0). The acpidump has the
> MSDM table removed. Kernel 7.3.4-arch1-2, BIOS GZ301ZE.321.
> 
> I also reproduced the failure in that same boot with an SD card
> inserted (s2idle) and captured the before/after state. On resume:
> 
>   pcieport 0000:00:1c.0: broken device, retraining non-functional
> downstream link at 2.5GT/s
>   pcieport 0000:00:1c.0: retraining failed
>   pcieport 0000:00:1c.0: Data Link Layer Link Active not set in 100 msec
>   mmc0: enable PCI MSI failed, error=-22
>   sdhci-pci 0000:31:00.0: PM: dpm_run_callback(): pci_pm_resume returns -22
> 
> After that every SDHCI register reads 0xffffffff, and the GL9755 config
> space also reads all 0xff. Root port LnkSta goes from 5GT/s DLActive+
> before suspend to 2.5GT/s DLActive- after resume. With D3cold blocked
> the reader survives resume normally.
> 
> Two other notes, possibly unrelated:
> - "mmc0: Card is consuming too much power!" appears when the card is
>   inserted, but the card still works.
> - The kernel is tainted (OE) by the NVIDIA proprietary driver, which
>   logs a flip-timeout warning during suspend. I can retest without it
>   if that would help.
> 
> Files in the tarball:
>   Fresh boot:   gl9755_nnvvv.txt, gl9755_cfg_space.txt (after setpci
>                 800.l=1), rootport_nnvvv.txt, rootport_cfg_space.txt,
>                 pcie_topology.txt, acpidump.out, kernel_bios_version.txt
>   After resume: after_resume_journal_kernel.txt, after_resume_dmesg.txt,
>                 gl9755_after_resume_nnvvv.txt,
>                 gl9755_after_resume_cfg_space.txt,
>                 rootport_after_resume_nnvvv.txt,
>                 before_suspend_lsblk.txt, after_resume_lsblk.txt
> 
> Happy to collect anything else or test patches.
> 
> Thanks,
> Seth Coulter
> 
> On Thu, Dec 3, 2026 at 8:20 PM BenChuang[莊智量]
> <Ben.Chuang@genesyslogic.com.tw> wrote:
> >
> >
> > Hi Seth,
> >
> > > -----Original Message-----
> > > From: Adrian Hunter <adrian.hunter@intel.com>
> > > Sent: Monday, November 30, 2026 12:30 AM
> > > To: Seth Coulter <seth.coulter5@gmail.com>; Bjorn Helgaas <bhelgaas@google.com>; Ilpo Järvinen
> > > <ilpo.jarvinen@linux.intel.com>; BenChuang[莊智量] <Ben.Chuang@genesyslogic.com.tw>
> > > Cc: Ulf Hansson <ulf.hansson@linaro.org>; linux-pci@vger.kernel.org; linux-mmc@vger.kernel.org
> > > Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13 laptop/tablet
> > >
> > > + Ben
> > >
> > > On 16/11/2026 23:10, Seth Coulter wrote:
> > > > SUMMARY
> > > > sd card reader fail to function after wake,fix blocking D3cold
> > > >
> > > > Possibly same as (2024, unresolved)
> > > >
> > > https://lore.kernel.org/r/CAKfmkPK+T0887-uQORxOzb
> > > cz-ZxBY%2BwKLYPRoiQiUfNhffQBEg%40mail.gmail.com&data=05%7C02%7Cben.chuang%40genesyslogic.com.tw%7C3ae3656
> > > e1e584b97737808df4e36027c%7C4e753840bf6b40a19645185818deeb52%7C0%7C0%7C639315666036079550%7CUnknown
> > > %7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3
> > > D%7C0%7C%7C%7C&sdata=XnK%2BZxQAPnKupmj72J0K%2FfhyxHM2vBO2K81K%2FOiwGbA%3D&reserved=0
> > > >
> > > > HARDWARE
> > > > Laptop=ROG Flow Z13 GZ301ZE_GZ301ZE
> > > > BIOS=GZ301ZE.321-04/17/2025
> > > > Chip=GL9755. ID 17a0:9755.
> > > >
> > > > DISTRO
> > > > Arch Linux
> > > >
> > > > KERNEL
> > > > Versions used=7.2.14-arch1-1, 7.3.4-arch1-1, 7.3.4-arch1-2
> > > >
> > > >
> > > > PROBLEM
> > > > When= waking from sleep.
> > > > Sleep mode=s2idle
> > > > Reader after fix=No errors after d3cold rule change + card read after
> > > > wake 42MB/s
> > > > Log=link retraining fails, registers read 0xffffffff
> > > > Frequency=3/3 in controlled test 4/5 earlier
> > > >
> > > > REPRODUCE
> > > > Default settings.
> > > > 1.Boot
> > > > 2.systemctl suspend
> > > > 3.Wake(enter or spacebar)
> > > > 4."sudo journalctl -b -k -g 'retraining failed|regulator output did
> > > > not become stable'"
> > > > Expected=no errors. Reader still works
> > > > Actual=link retraining fails registers read 0xffffffff. ~30 seconds of retries.
> > > >
> > > > TESTS
> > > > L1.2 off? Fixed? No. 3/3 failed.
> > > > D3cold off? Fixed? Yes. 6/6 clean.
> > > > Long sleep tested? Yes. 16 minutes.
> > > >
> > > > WORKAROUND
> > > > udev rule=ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x17a0",
> > > > ATTR{device}=="0x9755", ATTR{d3cold_allowed}="0"
> > > >
> > > > ALSO SEEN
> > > > Fails at boot=sometimes
> > > > Every boot:
> > > >         pci 0000:31:00.0: calc_l12_pwron: Invalid T_PwrOn scale: 3
> > > >         pci 0000:00:1c.0: mask Replay Timer Timeout Correctable Errors due to
> > > >                         0000:31:00.0 hardware defect
> > > >
> > > > ATTACHED
> > > > gl9755-lspci.txt
> > > > rootport-lspci.txt
> > > > resume-fail.txt
> > > >
> >
> > This looks similar to the previously reported GL9750 issue.
> >
> > Could you collect the following information from a fresh boot with the
> > default ASUS ROG BIOS settings?
> >
> > The BDFs below are based on your logs (GL9755: 31:00.0, Root Port:
> > 00:1c.0). If they are different on your system, please use the correct
> > values.
> >
> > GL9755
> >
> >     sudo lspci -s 31:00.0 -nnvvv > gl9755_nnvvv.txt
> >     sudo setpci -s 31:00.0 800.l=1
> >     sudo lspci -s 31:00.0 -xxxx > gl9755_cfg_space.txt
> >
> > Root Port
> >
> >     sudo lspci -s 00:1c.0 -nnvvv > rootport_nnvvv.txt
> >     sudo lspci -s 00:1c.0 -xxxx > rootport_cfg_space.txt
> >
> > PCIe topology
> >
> >     sudo lspci -tv > pcie_topology.txt
> >
> > ACPI tables
> >
> >     sudo acpidump -o acpidump.out
> >
> > Best Regards,
> > Ben Chuang
> >
> > > >
> > > > AI used to help verify problem and find repair.
> > > >
> > > > Happy to test patches
> > > >
> > > > Seth Coulter
> >
> > ________________________________
> >
> > Genesys Logic Email Confidentiality Notice:
> > This mail and any attachments may contain information that is confidential, proprietary, privileged or otherwise protected by law. The mail is intended solely for the named addressee (or a person responsible for delivering it to the addressee). If you are not the intended recipient of this mail, you are not authorized to read, print, copy or disseminate this mail.
> >
> > If you have received this email in error, please notify us immediately by reply email and immediately delete this message and any attachments from your system. Please be noted that any unauthorized use, dissemination, distribution or copying of this email is strictly prohibited.
> > ________________________________
> >
> > Genesys Logic will participate in CES 2027 (January 6-9, 2027). Visit our booth at 36123 in the South Hall 2, Las Vegas.
> > ________________________________
