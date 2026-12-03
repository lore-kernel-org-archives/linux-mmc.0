Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316130;
	b=aHFT3YlkCi4mVqDWH2l2IdJM06R41V11nsDf+evkc0qMYWsHw7V+AJjF8+jfsE1eD1oM
	 ni09OGTIsVtwbg3Mqb5miQPqpqhmzTT5HzDUxfwnKNSaDvYVwhV7Pd4nheb4vVGsstErf
	 Igl4sqFLGoj1STttWMzCkSq4WmiHkhQ3rYQ/J/aMXfwEhLSTor5c56OjWodMOLulQK+7w
	 P3fXxanjRjz3nI+f8K2PpPTNMpsJMCebn4AVlYkQyevzy3kI5JSOKY9k1+6k4upBSKSwS
	 MQSVxvm4YBCfPOtzYQzYpDQQMz5xYFC2zyxUVvtj2g+zDYGLnTDBRQGz9xBodR7PXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316130;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=YO3PVnQtmjLYsjMM486mkNASTofeO3jQxtsyeyA42UQ=;
	b=uFCdGVj4367OLiTepkTMTlGODmUdc+2n1dYNHvxJWJMenEH01z+og0X7LJWknUYOL6qB
	 jh0o2TWraon0vK09RwED9Hh8PYdOTr83mpkH0v3RXdq1hy6R7DGj5d7nUHI7hYK22BJ36
	 GqB8NwljePDXPd8f+gDisVuzlOrj0Gx3cnuvZzeaYlWSteyvN847SH9KSE5T+60lkXgi7
	 gZ409KXO97heftoaRf13wninwXhZbQ9XfjUfW1CgTM/bIB+QnlogoMRFT3UfBj10qA9MN
	 6JRqM9lyTwgajrdu5XEzhqYJ2/jbaMmFVqY/5MqZPPC7awli4Hy5SOevyaSa5UOqWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="clsUPEa/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2C5606A32C
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clsUPEa/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5451F00893;
	Thu,  3 Dec 2026 16:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316129;
	bh=YO3PVnQtmjLYsjMM486mkNASTofeO3jQxtsyeyA42UQ=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=clsUPEa/RuppIlO4eu+BDEMpjSEL0x+lZoTGIhQXfKQ86ELNqloKRXQJFpNvoUIVs
	 XjzvEkcxBT3Zb8/FkcR2ksjRwIEeGjHxnh8/AdQ8Dma2T/xcMsS+grc3jypakPjcV4
	 ysH8ea62bLjoiniDrMdudXlvqzHebaqu/f5m4u6qmh8LRTXR1WoDNG9fmyDEzrb5nl
	 5F+Pa5oQhvK9dodJRSSNHj3GvJTdhcVPtW90f+3hypDfXFxXP4yGf7UDl5iUwASa/M
	 InmmAgu16mV1l9qMktM3bd8XmHq9CMddTq3xW2M146vuzALIeChxQyKI0McPEKwQ2k
	 dE9CbW5vr4Upg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C6F3805D97;
	Thu,  3 Dec 2026 16:42:09 +0000 (UTC)
From: Sergey Yanovich via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:59 +0000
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
Message-ID: <20261203-b204161c6-e8986e5da01b@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Sergey Yanovich writes via Kernel.org Bugzilla:

Old slow cards work normally. New fast cards don't. Something is wrong with timers.

===8<===
$ uname -a
Linux host2 5.3.0-24-generic #26-Ubuntu SMP Thu Nov 14 01:33:18 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux
===8<===

===8<===
[ 4730.780238] mmc0: new high speed SDHC card at address 59b4
[ 4730.781256] mmcblk0: mmc0:59b4 USD   3.75 GiB 
[ 4730.795216]  mmcblk0: p1 p2
[ 4840.804268] mmc0: card 59b4 removed
===8<===

===8<===
[    4.423644] mmc0: new ultra high speed SDR104 SDXC card at address 0007
[    4.428823] mmcblk0: mmc0:0007 SD128 117 GiB 
[    4.878286] mmc0: 1.8V regulator output did not became stable
[    5.073727] mmc0: tried to HW reset card, got error -2
[    5.099167] mmcblk0: error -110 requesting status
[    5.099169] mmcblk0: recovery failed!
[    5.099177] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.099179] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.130379] mmcblk0: error -110 requesting status
[    5.130382] mmcblk0: recovery failed!
[    5.130388] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.130390] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.159459] mmcblk0: error -110 requesting status
[    5.159462] mmcblk0: recovery failed!
[    5.159468] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.159471] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.159478] ldm_validate_partition_table(): Disk read failed.
[    5.190298] mmcblk0: error -110 requesting status
[    5.190301] mmcblk0: recovery failed!
[    5.190309] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.190312] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.223563] mmcblk0: error -110 requesting status
[    5.223566] mmcblk0: recovery failed!
[    5.223575] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.223577] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.261177] mmcblk0: error -110 requesting status
[    5.261180] mmcblk0: recovery failed!
[    5.261188] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.261191] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.296713] mmcblk0: error -110 requesting status
[    5.296715] mmcblk0: recovery failed!
[    5.296722] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.296723] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.296777] Dev mmcblk0: unable to read RDB block 0
[    5.326798] mmcblk0: error -110 requesting status
[    5.326801] mmcblk0: recovery failed!
[    5.326807] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.326809] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.358035] mmcblk0: error -110 requesting status
[    5.358037] mmcblk0: recovery failed!
[    5.358044] blk_update_request: I/O error, dev mmcblk0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.358046] Buffer I/O error on dev mmcblk0, logical block 0, async page read
[    5.395859] mmcblk0: error -110 requesting status
[    5.395862] mmcblk0: recovery failed!
[    5.395871] blk_update_request: I/O error, dev mmcblk0, sector 24 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 0
[    5.395873] Buffer I/O error on dev mmcblk0, logical block 3, async page read
[    5.430621] mmcblk0: error -110 requesting status
[    5.430625] mmcblk0: recovery failed!
[    5.466291] mmcblk0: error -110 requesting status
[    5.466294] mmcblk0: recovery failed!
[    5.466342]  mmcblk0: unable to read partition table
[    5.500077] mmcblk0: error -110 requesting status
[    5.500080] mmcblk0: recovery failed!
[    5.533872] mmcblk0: error -110 requesting status
[    5.533875] mmcblk0: recovery failed!
===8<===

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c6
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

