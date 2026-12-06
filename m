Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559909;
	b=tuyCb1esSkFPGMwf3EBhOU87lIH1i/dgmcZdvxR6+V93r5xWG4GaZ6Ua25y98iBSQxHI
	 +/jIGP4ls3/D7h7J3KgyKev+/mlgPfooibmYjKLafbXdLZ+hpe4QNoqoDno9085etqYFu
	 ve34svOkgPpQJ21/+RcOebXaVQLpF/RiAbn51byU8LsOXRA32FXBWcCZmUK92QLWOWcmI
	 fwcFEWbAPpdoP3yeTXGmEoYICY/oBMw3JdVu7DIgin6n3gqGEMUeX54/GK+/65HAtejA+
	 XZw/1dFUlGTw4BlHndBZQqTkospxsTMINf7y8Z+WqEjgTMfAUs+gsRcKj7eMpwIiGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559909;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=sBwgLpv6w0MEoNS1or3Lg+nFAywf/HSYKY8KHoAcGlY=;
	b=STnmp+KWQpw42sCrr+Ywpxt453Ks5s7e+s8oorQxTuvFftPdQzxk6ROdLPQL9cY4bN3O
	 dneYd2dAopYKcbR07J6J8Pegv+UqvLIkfvNFy96lA55NtwOErLt2Nsr+iyewN1urJha/q
	 mKSZfSYl6nR/yVD1vf3q/zeRJjKKwoQovnI/0Z08WW/449ngxtQS6kMexT9rFP8ExXsA1
	 a5x9PTmjNoRICJZlLdd0wKboniqt3uQ+ztFIQbG373kyX7idRruOcOZ4YYb1wzukJxB2p
	 dRXkQtcCvPoz2MiVE8CzUis+6uVYEdJS6bXf7PfMTZUHum5s1ODHzbyVawNRsOsyVrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1WRlkpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D27606A31F
	for <linux-mmc@vger.kernel.org>; Sun,  6 Dec 2026 12:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1WRlkpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5721F0092B;
	Sun,  6 Dec 2026 12:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559908;
	bh=sBwgLpv6w0MEoNS1or3Lg+nFAywf/HSYKY8KHoAcGlY=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=O1WRlkpea2srVrI88nilidw0h51/xgw2h/vZgZpORouVaaZUjykxt7ZVZ4tuEKudJ
	 JDxm5OQIYB0J2rMkRrnpaiahE2s5o2uBX7VSU5NravksecwUW45K9CvLhUgafQFXEi
	 VtG3a7Ez7YZ5fJP7AFTyrl57sNxGlz1wi7RBzyfLHytLAPTVMcJy1fYfdDB0hfdCs+
	 rBEAOh1gZ1swzn65dSnkV1KkJVuxPEoYNFWjlf9hcpuzuKE6VeyCTMmBvEqQgEd/bw
	 pCs6vDNxSzoj2rCmoWGOUmmfBIoqO9SXTV/gD0k8Q5Sy1iEJrX70mezzlE7c7l9oTI
	 vRSfby8TE1iDg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5C6133808236;
	Sun,  6 Dec 2026 12:25:08 +0000 (UTC)
From: m via Bugspray Bot <bugbot@kernel.org>
Date: Sun, 06 Dec 2026 12:25:15 +0000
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
Message-ID: <20261206-b204161c11-2f87cf67e5a0@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

m writes via Kernel.org Bugzilla:

I have found several references mentioning a driver fix for GL9750 (not specifically 9755):

https://lkml.iu.edu/2602.3/08464.html
https://lore.kernel.org/linux-mmc/33d12807-5c72-41ce-8679-57aa11831fad@linux.dev/

Now using Ubuntu 26.10 with 7.3.0-11, I do not seem to be able to reproduce this issue the same way I could with 26.04 and 7.0.0-29.

However what I can reproduce seems related to the SD card being used. This is SanDisk 256 GB UHS-1 SDR104.

The card is practically unusable, does not respond. The only thing I could not see is data corruption anymore, 

[So,  6. Dez 2026, 13:17:10] mmc0: tried to HW reset card, got error -110
[So,  6. Dez 2026, 13:17:10] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:10] blk_print_req_error: 10 callbacks suppressed
[So,  6. Dez 2026, 13:17:10] I/O error, dev mmcblk0, sector 31916 op 0x1:(WRITE) flags 0x104000 phys_seg 2 prio class 2
[So,  6. Dez 2026, 13:17:10] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:10] I/O error, dev mmcblk0, sector 29721 op 0x1:(WRITE) flags 0x104000 phys_seg 9 prio class 2
[So,  6. Dez 2026, 13:17:10] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:10] I/O error, dev mmcblk0, sector 27729 op 0x1:(WRITE) flags 0x100000 phys_seg 7 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 28736 op 0x1:(WRITE) flags 0x104000 phys_seg 9 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 4263936, sector 27784
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 26710 op 0x1:(WRITE) flags 0x104000 phys_seg 7 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 3215360, sector 25736
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 20416 op 0x1:(WRITE) flags 0x104000 phys_seg 8 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 22585 op 0x1:(WRITE) flags 0x104000 phys_seg 7 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 23127 op 0x1:(WRITE) flags 0x104000 phys_seg 68 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 1105920, sector 21616
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 42145 op 0x1:(WRITE) flags 0x104000 phys_seg 2 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] I/O error, dev mmcblk0, sector 24593 op 0x1:(WRITE) flags 0x104000 phys_seg 13 prio class 2
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 2158592, sector 23672
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 0, sector 19456
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] Buffer I/O error on dev mmcblk0p1, logical block 19200, lost async page write
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 5361664, sector 29928
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0p1: writeback error on inode 4, offset 16871424, sector 52408
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:11] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0p1: writeback error on inode 4, offset 33648640, sector 85176
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmcblk0p1: writeback error on inode 4, offset 50425856, sector 117944
[So,  6. Dez 2026, 13:17:12] mmc0: tried to HW reset card, got error -123
[So,  6. Dez 2026, 13:17:12] mmcblk0: recovery failed!
[So,  6. Dez 2026, 13:17:12] mmc0: card aaaa removed
[So,  6. Dez 2026, 13:17:12] Buffer I/O error on dev mmcblk0p1, logical block 0, lost sync page write
[So,  6. Dez 2026, 13:17:14] mmc0: Card is consuming too much power!
[So,  6. Dez 2026, 13:17:14] mmc0: new UHS-I speed SDR104 SDXC card at address aaaa
[So,  6. Dez 2026, 13:17:14] mmcblk0: mmc0:aaaa SC256 238 GiB
[So,  6. Dez 2026, 13:17:14]  mmcblk0: p1

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c11
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

