Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316121;
	b=EnyxsQueppWIDoKhrULSjIIQ8aiAAIc7RsuzG41Z0fOLMcFEYd+qZtJWpb/m/A34iuqs
	 5RJxm4Y+hjysbKuEyKPdm88kShSpXLWIdXeSTT6yLSkBV0xkDQLdub6dtyls32ZyN7ky6
	 ru8FXe1cxOTXcLMRgnMbjOJdFHR8kgf92+fXm66ZetSJKZChLKGKfRO5N7TLCOlUKL64F
	 QZmx0VuJCVUrni9FfHYlCiqGx/nWFgG2vznPUY2EilG57BTZSLHaQkLOeIhlVcmA0nkh6
	 FUKgBMY2u3r0b69tYGSt5zOGY5dfd1yqL8JB6L5PWErR5cYFhctLXV94qVnm1167eqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316121;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=F3e3urLywwKSMm2R93ELVFIGk6utuX9g7WGAK2eu7pU=;
	b=eTheRG1FZzHxYVraSE7yu0Nm+aL/wwIPbmzXktU9ugiSyo0o8j8ItAuM7hpxSRuNiuwf
	 qmJBqbB1fFklz1Xs8q85MWTZMoGzHh3UHLTKC/sAEBMsS0CKZ3Zt5pHswbOIltZWFWchQ
	 nXgydoqnRROz94vQ6sk59prmi/uQhQ5xsa2YPgZzyi5lhj6Rfgasd9BMKrnANKRKDrHxR
	 wnc+/FvRVk0mJ4zlprw7cGbtVSSxw2tyD8nyn+AUSPg+NdUIiNVJ5FUDs1Xu1MrbQrzKd
	 rxq///tTVfgz4TcOLH+Q9DNQM25oe9Z7WqqRXx0PEEXud4w+uAQsdYkscSbn0hAb5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcPom4bM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56877606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcPom4bM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D771F000C1;
	Thu,  3 Dec 2026 16:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316121;
	bh=F3e3urLywwKSMm2R93ELVFIGk6utuX9g7WGAK2eu7pU=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=mcPom4bMD8K60ktw1DlLP8W/hnO0CjCOOvpOBK7RhYFf/pHmK1R/Fs0+KkoyKh/Yv
	 UqnUtBN3dWDZwFhiGt9WXmPMdomY4zHaXxPn94Hf+2ElP9ZYsCEDLk/NpUX4Kp0SyY
	 FXnRZPFt3FiSmLm1JC58bV7rwtj+kAWGLrebdBNZjXjo8V/rXGREIQFC5ggaw18L9h
	 8p5u/WOc/iPfMwQs0fJwn5Z76ZCJTth3/t41eXwDwi1XOdWRIJA8wnnGRMbl6W1N2B
	 G8ZfaSNq02qmmpi/5k2RZrovikxr/nthLB4yXmERmCUEKK7HlpMdAtjxIcR72p8S1m
	 QMDfxHaVrFYsQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CAA73805D97;
	Thu,  3 Dec 2026 16:42:01 +0000 (UTC)
From: Christoph Hoopmann via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:55 +0000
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
Message-ID: <20261203-b204161c2-f5ff1f1015e7@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Christoph Hoopmann writes via Kernel.org Bugzilla:

Experiencing this on a ThinkPad T490, latest BIOS/UEFI firmware as of today.

uname -r:
5.3.5-arch1-1-ARCH

lspci -vvnnk:
01:00.0 SD Host controller [0805]: Genesys Logic, Inc GL9750 SD Host Controller [17a0:9750] (rev 01) (prog-if 01)
	Subsystem: Lenovo GL9750 SD Host Controller [17aa:2279]
	Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B- DisINTx-
	Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=fast >TAbort- <TAbort- <MAbort- >SERR- <PERR- INTx-
	Latency: 0
	Interrupt: pin A routed to IRQ 16
	Region 0: Memory at dd600000 (32-bit, non-prefetchable) [size=4K]
	Capabilities: <access denied>
	Kernel driver in use: sdhci-pci
	Kernel modules: sdhci_pci

dmesg:
[ 7428.145263] mmc0: 1.8V regulator output did not became stable
[ 7428.367871] mmc0: 1.8V regulator output did not became stable
[ 7428.610686] mmc0: 1.8V regulator output did not became stable
[ 7428.842653] mmc0: 1.8V regulator output did not became stable
[ 7429.066749] mmc0: 1.8V regulator output did not became stable
[ 7429.282374] mmc0: 1.8V regulator output did not became stable
[ 7429.524700] mmc0: 1.8V regulator output did not became stable
[ 7429.741971] mmc0: 1.8V regulator output did not became stable
[ 7429.963059] mmc0: 1.8V regulator output did not became stable
[ 7430.177432] mmc0: 1.8V regulator output did not became stable
[ 7430.252845] mmc0: Skipping voltage switch
[ 7430.428569] mmc0: new high speed SDHC card at address aaaa
[ 7430.446664] mmcblk0: mmc0:aaaa SC32G 29.7 GiB 
[ 7430.451540]  mmcblk0: p1
[ 7430.550182] mmc0: Got data interrupt 0x00600000 even though no data operation was in progress.
[ 7430.550188] mmc0: sdhci: ============ SDHCI REGISTER DUMP ===========
[ 7430.550464] mmc0: sdhci: Sys addr:  0x00000008 | Version:  0x00000005
[ 7430.550469] mmc0: sdhci: Blk size:  0x00007200 | Blk cnt:  0x00000000
[ 7430.550474] mmc0: sdhci: Argument:  0x00000800 | Trn mode: 0x0000003f
[ 7430.550480] mmc0: sdhci: Present:   0x010f0000 | Host ctl: 0x00000017
[ 7430.550485] mmc0: sdhci: Power:     0x0000000f | Blk gap:  0x00000000
[ 7430.550490] mmc0: sdhci: Wake-up:   0x00000000 | Clock:    0x00000327
[ 7430.550495] mmc0: sdhci: Timeout:   0x00000004 | Int stat: 0x00000000
[ 7430.550500] mmc0: sdhci: Int enab:  0x03ff008b | Sig enab: 0x03ff008b
[ 7430.550505] mmc0: sdhci: ACmd stat: 0x00000000 | Slot int: 0x00000000
[ 7430.550511] mmc0: sdhci: Caps:      0x25693281 | Caps_1:   0x000305f7
[ 7430.550516] mmc0: sdhci: Cmd:       0x0000123a | Max curr: 0x00000000
[ 7430.550521] mmc0: sdhci: Resp[0]:   0x00000900 | Resp[1]:  0x00edc87f
[ 7430.550526] mmc0: sdhci: Resp[2]:   0x325b5900 | Resp[3]:  0x00400e00
[ 7430.550530] mmc0: sdhci: Host ctl2: 0x00000801
[ 7430.550535] mmc0: sdhci: ADMA Err:  0x00000000 | ADMA Ptr: 0xfffff208
[ 7430.550537] mmc0: sdhci: ============================================
[ 7430.640628] mmc0: Got data interrupt 0x00600000 even though no data operation was in progress.
[ 7431.883368] mmc0: card aaaa remove

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c2
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

