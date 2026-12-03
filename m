Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316116;
	b=O1qioERKAoUFViJWkZY0kbv6Sq1EbLLXkbuRF8sNEQ9K90zN28sGHlC0fzWV8OeuzBqJ
	 bDFuu5bbxjc4IMCKSSshzsRlGf7au9OTqQJyK+dW8bjUVMSoPcNiNjRjMwkfqf2ttoVfU
	 3FNJ0tEQ0th5wkCWlhGMY6s5rSuaqFDVzwsQmtmXt6VYwrgw5buMgJ/rKJOEYFc/BgRV/
	 Zc0on+H7sVo+6DX0IaqZQBY6gQbZ2afZXlQqaXYR5OXrzPPM0ij44UdbrIV1TNIT7mjey
	 vpeKP+QoSwQ3ZptRYwCbQKYcujwwav9fNXab04r3A8EykRP1Mf+7IQbhHn9jQGv7ttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316116;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:Subject:X-Bugzilla-Product:
	 X-Bugzilla-Component:X-Mailer;
	bh=hEk4h8tsrwlNkadS9emuUTJXmoSCmFtaf0pvLhwFFZY=;
	b=yYfbpwY/j4/iTwDqh2Z8Y0+otQqMCE4URnTOe4/Rp82SPMivWMU6dtPbiXSqRFXbavsx
	 3Ug6RXS5TwgdW6d/yva8wBSV9cYmwQI6ycBfHISb6r5tc12G+EJX68DTVifEHui75YhBQ
	 OD8mpWbKX0xmnYFoqhzAaNpMBHJjsk2MTf7SbMD2Irugt+aH2+jVHWBvDn2dSF9phlhJe
	 cgRYImcGClo7orlQ+r6wKKZ5KcKJGOZ11BfIb/78VTEoTaHOHl1Glm67xS433Qm+4WFCN
	 EdGy+8Qg2C/BrqE4yJwoLeb6NA75/j9XebyQ8/ufUVCLEPMy1ZQodlPcnDtYY0mKNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKQbR2Zj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0A2606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKQbR2Zj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44331F000C1;
	Thu,  3 Dec 2026 16:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316116;
	bh=hEk4h8tsrwlNkadS9emuUTJXmoSCmFtaf0pvLhwFFZY=;
	h=From:Date:To:Subject;
	b=RKQbR2ZjcHUDLG8IFbzJTkpT189CDT1Qr0UaLDdHIpR2YWfIlo3Ykbuoi4qONnfmd
	 jmTyLh0SHw+DLXoNX+gNfhJyUgGEAqBWRZVJrb4H/8rOnGegnTXNxFG+n2fFW1JbvB
	 6LoR3YQiwGXt/+j3tFvBCpTdZ6IFCrAhXXAlbt1NZGCVnDku6rWosfSXEWu8aNIuwz
	 /ey6PYU+ZzZ1tTrMDOEEF2xDGRqYXw87yFP9vCWCRbTUGIcYfifqqaRjiwuVyLbE2L
	 eXShaG8KYPmNVn/koDWVEFykXE79ctdsuBaHJQXidX9zy1KaGunt9zzuKDl56uDPq1
	 uj5+cBxrWDEbA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96DD43805D97;
	Thu,  3 Dec 2026 16:41:56 +0000 (UTC)
From: Oleksii Shevchuk via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:53 +0000
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: linux-mmc@vger.kernel.org, ulfh@kernel.org
Message-ID: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Oleksii Shevchuk writes via Kernel.org Bugzilla:

# hdparm -t /dev/mmcblk0

/dev/mmcblk0:
 HDIO_DRIVE_CMD(identify) failed: Invalid argument
 Timing buffered disk reads:  24 MB in  3.14 seconds =   7.65 MB/sec


Jul 12 22:10:54 tachi kernel: sdhci: Secure Digital Host Controller Interface driver
Jul 12 22:10:54 tachi kernel: sdhci: Copyright(c) Pierre Ossman
Jul 12 22:10:54 tachi kernel: sdhci-pci 0000:01:00.0: SDHCI controller found [17a0:9750] (rev 1)
Jul 12 22:10:54 tachi kernel: sdhci-pci 0000:01:00.0: DMAR: 32bit DMA uses non-identity mapping
Jul 12 22:10:54 tachi kernel: mmc0: SDHCI controller on PCI [0000:01:00.0] using ADMA
Jul 13 14:27:20 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:20 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:20 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:21 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:21 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:21 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:21 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:22 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:22 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:22 tachi kernel: mmc0: 1.8V regulator output did not became stable
Jul 13 14:27:22 tachi kernel: mmc0: Skipping voltage switch
Jul 13 14:27:23 tachi kernel: mmc0: new high speed SDHC card at address aaaa
Jul 13 14:27:23 tachi kernel: mmcblk0: mmc0:aaaa SP32G 29.7 GiB 
Jul 13 14:27:23 tachi kernel: mmc0: Got data interrupt 0x00600000 even though no data operation was in progress.
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: ============ SDHCI REGISTER DUMP ===========
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Sys addr:  0x00000008 | Version:  0x00000005
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Blk size:  0x00007200 | Blk cnt:  0x00000000
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Argument:  0x00002080 | Trn mode: 0x0000003f
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Present:   0x010f0000 | Host ctl: 0x00000017
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Power:     0x0000000f | Blk gap:  0x00000000
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Wake-up:   0x00000000 | Clock:    0x00000327
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Timeout:   0x00000004 | Int stat: 0x00000000
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Int enab:  0x03ff008b | Sig enab: 0x03ff008b
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: ACmd stat: 0x00000000 | Slot int: 0x00000000
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Caps:      0x25693281 | Caps_1:   0x000305f7
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Cmd:       0x0000123a | Max curr: 0x00000000
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Resp[0]:   0x00000900 | Resp[1]:  0x00edc87f
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Resp[2]:   0x325b5900 | Resp[3]:  0x00400e00
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: Host ctl2: 0x00000800
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: ADMA Err:  0x00000000 | ADMA Ptr: 0xfffff208
Jul 13 14:27:23 tachi kernel: mmc0: sdhci: ============================================
Jul 13 14:28:07 tachi kernel: mmc0: Got data interrupt 0x00600000 even though no data operation was in progress.
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: ============ SDHCI REGISTER DUMP ===========
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Sys addr:  0x00000208 | Version:  0x00000005
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Blk size:  0x00007200 | Blk cnt:  0x00000000
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Argument:  0x00750cb0 | Trn mode: 0x0000003f
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Present:   0x01ff0000 | Host ctl: 0x00000017
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Power:     0x0000000f | Blk gap:  0x00000000
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Wake-up:   0x00000000 | Clock:    0x00000327
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Timeout:   0x00000004 | Int stat: 0x00000000
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Int enab:  0x03ff008b | Sig enab: 0x03ff008b
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: ACmd stat: 0x00000000 | Slot int: 0x00000000
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Caps:      0x25693281 | Caps_1:   0x000305f7
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Cmd:       0x0000123a | Max curr: 0x00000000
Jul 13 14:28:07 tachi kernel: mmc0: sdhci: Resp[0]:   0x00000900 | Resp[1]:  0x00edc87f


01:00.0 SD Host controller: Genesys Logic, Inc GL9750 SD Host Controller (rev 01) (prog-if 01)
	Subsystem: Lenovo GL9750 SD Host Controller
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-
	Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
	Latency: 0
	Interrupt: pin A routed to IRQ 16
	Region 0: Memory at bd600000 (32-bit, non-prefetchable) [size=4K]
	Capabilities: [80] Express (v2) Endpoint, MSI 00
		DevCap:	MaxPayload 128 bytes, PhantFunc 0, Latency L0s <4us, L1 <64us
			ExtTag+ AttnBtn- AttnInd- PwrInd- RBE+ FLReset- SlotPowerLimit 10.000W
		DevCtl:	CorrErr- NonFatalErr- FatalErr- UnsupReq-
			RlxdOrd+ ExtTag+ PhantFunc- AuxPwr- NoSnoop+
			MaxPayload 128 bytes, MaxReadReq 512 bytes
		DevSta:	CorrErr+ NonFatalErr- FatalErr- UnsupReq- AuxPwr+ TransPend-
		LnkCap:	Port #80, Speed 2.5GT/s, Width x1, ASPM L0s L1, Exit Latency L0s unlimited, L1 <64us
			ClockPM+ Surprise- LLActRep- BwNot- ASPMOptComp+
		LnkCtl:	ASPM L1 Enabled; RCB 64 bytes Disabled- CommClk+
			ExtSynch- ClockPM+ AutWidDis- BWInt- AutBWInt-
		LnkSta:	Speed 2.5GT/s (ok), Width x1 (ok)
			TrErr- Train- SlotClk+ DLActive- BWMgmt- ABWMgmt-
		DevCap2: Completion Timeout: Range ABCD, TimeoutDis+, LTR+, OBFF Via message/WAKE#
			 AtomicOpsCap: 32bit- 64bit- 128bitCAS-
		DevCtl2: Completion Timeout: 50us to 50ms, TimeoutDis-, LTR+, OBFF Disabled
			 AtomicOpsCtl: ReqEn-
		LnkCtl2: Target Link Speed: 2.5GT/s, EnterCompliance- SpeedDis-
			 Transmit Margin: Normal Operating Range, EnterModifiedCompliance- ComplianceSOS-
			 Compliance De-emphasis: -6dB
		LnkSta2: Current De-emphasis Level: -6dB, EqualizationComplete-, EqualizationPhase1-
			 EqualizationPhase2-, EqualizationPhase3-, LinkEqualizationRequest-
	Capabilities: [e0] MSI: Enable- Count=1/1 Maskable- 64bit+
		Address: 0000000000000000  Data: 0000
	Capabilities: [f8] Power Management version 3
		Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=375mA PME(D0-,D1+,D2+,D3hot+,D3cold+)
		Status: D0 NoSoftRst+ PME-Enable- DSel=0 DScale=0 PME+
	Kernel driver in use: sdhci-pci
	Kernel modules: sdhci_pci

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c0
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

