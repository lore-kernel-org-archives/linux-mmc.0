Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598879;
	b=tiC0BwI/B0HBrJ7gmSGbVz84bQEVWkJYbWidxnRxInBgs3Pwk8CqW2xddouCv8pr+kmQ
	 pQQRkP9F4xjkPSjjREPt6PV/AmyQ0dzs6CjMjFf4neOL/G46BKEnMSeTAz8JiGalhBC5G
	 7Bt3bS9x0Vq+wRPmBOsHQ/RrL5C7MeuhVZqATj+zfaf5BV2UFFgJKImC953CxrnIZO0Fk
	 pdQk3pjOWrFIu0B8VwppNlZOFUdo8fmRopV/MAg/Cj8YGEUJL1J2nMORydFGs3aef4P1V
	 DUiINK53PLjjMDZPUm3JAUk2hivQP2d1tyh7vtl3FgSo+2Hs6PjEXPP1KmWJwmi/M8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598879;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=2BnMSiFhc4C+CLFN8kgXuWceVYILTnqrXDLk2glaUSc=;
	b=1DQbI+f978ar92ZsG3u1tJtObwiE0U/O5zYkq1xJ6FWPDdZGJ8tJaKo9JEHi2nZoEmXO
	 lCtxsQrc51mKA4GTQtK1ayESvYvb6pELp3N2lpc7J7y7yaPkx6x11uWN81P3EvmHgjF5m
	 dY1xV6gFbAM5CvWGOnMmnoD5Fm0AJcIrVNMGSV6MPtvPM9C9eb9UwuDGSXZeqSSQ+70sp
	 JlF62PhbXrHcAFqSib32JRvKIMdtEX2Kn6t5VRfF+q7ssLYW0L/yJmsn+ZLofM0teY1e/
	 q5Sflyo5vUy2gL8vAmovJGB08ITK9RF5J/I/R+YD1kq3yNb5w3tTN1lwoWKYnTy1xoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IjcKpd7N;
	arc=none smtp.remote-ip=160.236.53.147
Received: from mail-m16023653147.xmail.ntesmail.com (mail-m16023653147.xmail.ntesmail.com [160.236.53.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622F960A2635
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 13:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622F960A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=IjcKpd7N
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 717473465;
	Fri, 18 Dec 2026 21:01:04 +0800 (GMT+08:00)
Message-ID: <fb3cf1bb-5417-4bfd-a177-6a83afb2e583@rock-chips.com>
Date: Fri, 18 Dec 2026 21:01:02 +0800
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: shawn.lin@rock-chips.com, linux-mmc@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>, Avri Altman <avri.altman@sandisk.com>
Subject: Re: mmc: sd: ADATA High Endurance microSD (manfid 0x1d, 12/2025)
 times out on SD cache flush
To: Lukas Belak <lukas.belak1@gmail.com>
References: <d5d963c8-6137-4ec4-8acb-58fc0b809c78@gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <d5d963c8-6137-4ec4-8acb-58fc0b809c78@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2893de48b03a4kunmb592b5b1b6956
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQ09JS1ZKSx4YQ0hKTk
	geQh9WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=IjcKpd7NthhQFeApJk2E0V0RxZQF0waKIZ6cgp4J49+N34ojcIXoLK+3Jn3Gn2JX4K/DzQOuEVAQEkF9IGZIZckFC5nIFg7M7P34EfIzi98xhtqYrpu85l0b+ajtsBWeofsQiMBCFVwnzsjbU+GF7ohqWmnolEOwn7kuA7eDKGU=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=2BnMSiFhc4C+CLFN8kgXuWceVYILTnqrXDLk2glaUSc=;
	h=date:mime-version:subject:message-id:from;

Cc: Avri

在 2026/12/18 星期五 20:22, Lukas Belak 写道:
> Hi Ulf, all,
> 
> ADATA High Endurance 64GB microSDXC cards (A2) manufactured 12/2025
> intermittently fail the first SD cache flush after boot. I reported it
> to Raspberry Pi first and was asked to bring it here:
> https://github.com/raspberrypi/linux/issues/7865
> 
> Kernel log:
> 
>    mmc0: new UHS-I speed SDR104 SDXC card at address 0001
>    mmcblk0: mmc0:0001 00000 58.0 GiB
>    mmc0: error -110 writing Cache Flush bit
>    I/O error, dev mmcblk0, sector 0 op 0x1:(WRITE) flags 0x800 phys_seg 
> 0 prio class 2
> 
> So it is the CMD49 write of the Flush Cache bit in sd_flush_cache()
> that returns -ETIMEDOUT, not the later check that the bit was cleared.
> The card keeps working afterwards. When the failed flush belongs to an
> ext4 journal commit, the journal aborts and the root filesystem goes
> read-only; otherwise the boot just continues.
> 
> Card (4 cards, identical apart from the serial):
> 
>    manfid 0x00001d  oemid 0x4144  name 00000  date 12/2025
>    fwrev 0x0  hwrev 0x0  121737216 sectors
>    ext_perf: 18 (cache and command queue advertised)
>    ext_power: 01
>    queue/write_cache: write back
> 
> The full CID, CSD, SCR and SSR of one card are in the issue linked
> above.
> 
> Cards of the same model and the same CID name from 11/2025 (121802752
> sectors) show queue/write_cache = "write through" and have never shown
> the error (47 boots in the journal of one, 15 cold power cycles in a
> row on it). I have not captured ext_perf of an 11/2025 card yet and
> can do so.
> 
> Frequency: 3 of the 4 cards from 12/2025 have shown it. On one card,
> 2 failures in 13 cold power-ons and 2 more on warm reboots. It is
> always the first flush in early boot (issued by systemd-growfs-root),
> which then takes 8-19 s instead of under 1 s. Not power related:
> reproduced with the official 27 W supply and no undervoltage flag.
> 
> System: Raspberry Pi 5, SD host sdhci-brcmstb (brcm,bcm2712-sdhci),
> kernel 6.18.60 from Raspberry Pi (6.18.60+rpt-rpi-2712), also seen on
> their 6.18.34. Root is ext4 on dm-crypt on the card. This is a vendor
> kernel; I have not reproduced it on mainline. Command queueing is not
> in use on these cards.
> 
> The SD Physical Layer spec (4.17) gives the card 1 second to complete
> a cache flush. quirks.h has no entry for manfid 0x1d. Would an entry
> like the following be acceptable, or do you prefer another way to
> handle it? Untested sketch:
> 
>      /*
>       * ADATA High Endurance microSD cards manufactured on 12/2025 time
>       * out on the SD cache flush. Cards from 11/2025 do not advertise
>       * the cache.
>       */
>      _FIXUP_EXT("00000", 0x1d, 0x4144, 2025, 12,
>             0, -1ull, SDIO_ANY_ID, SDIO_ANY_ID, add_quirk_sd,
>             MMC_QUIRK_BROKEN_SD_CACHE, EXT_CSD_REV_ANY),
> 
> I have an affected card on a board I can power-cycle and am happy to
> test a patch or collect more data.
> 
> Thanks,
> Lukas
> 
> 

