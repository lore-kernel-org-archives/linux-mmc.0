Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316126;
	b=n2184x4gW3YRgO2fTwTcr4YSeDN6T+pVDvW0oBGWLfWB3o4jVQRgNcS3FcuX51Bzo+Lr
	 2FEeo5aFZhPIDOinSD/3rY1FuEFJ3wm2OweYjd7dGwn/XTt+zxMS1g2uBT97SA71kjBxa
	 krPWCNSGoxRoPnDzSxfFv4hrdj7jsypcNQeo9oFKYxgwgAOnCL5oQ0uKVrNAVDmGHzfX/
	 Yfpg/X3AwbXfBZG/topEsybBwDS2OyZbUX23BOfLnUd6CfpWjxY+P7bQ7pU9WAg4kuBeL
	 UL5RVcaD5/l64W6XbEz+OnxNb/r3mXODeCgob7IJTxL87VFwIoxxcK3dlnEydV54z9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316126;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=O3x+Xbd5zcwMtM3EQPGX2SacQQ7XYiwuOIcZoeL1i9w=;
	b=33JdUA2vmlAldp7LY1VDvXavX2xOVfHBIrfjfdnNwTUGvhHlPyDBTLEna3qcrobVqb+/
	 sIJYa/Ch02f02857hLyvPW58lB45zJVFA1GybvSCIvt+GcGpzH9oRctxHrmJlAVLcCl4+
	 nxzjaCilmmvfnxsa523vBiYdwzti7nsRXKqaXALYfFHWFXZ6JR5S9qvJhY6FR6RzDhOTp
	 s6UodzpdL/3hmtDDuit3iBHJ9Zq7dh1Jx+EaTucg/4K+NnzyS0ddpSmPzWFs++7yaEMiP
	 UCcrSWf1x4opa8mxEvcGcKPABpVMYugPnm4vdw9njFMXf8cyMm+R/fCa7AA2Huxoh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYfS2LhC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B72B606A32F
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYfS2LhC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27DF71F00893;
	Thu,  3 Dec 2026 16:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316126;
	bh=O3x+Xbd5zcwMtM3EQPGX2SacQQ7XYiwuOIcZoeL1i9w=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=SYfS2LhCHqlniuWGm8kmWO7opz0U64HelYoGaKNt1s3mGJCOSlkY+AQYkwZHIq7c7
	 VR8ANZiuHJwKmH92LMbIp49/xLkZ2j4W1LAb9nE6SUe9ASoKu3tsn5mCR97BBCpZbm
	 vhHNTp31tJq7yLs6esHbN5dtgWvNZRJnpMASYD6x5ve3LkWP3Yjdyt6dfrW6NcuXel
	 5TLIXD8WnEN6N6QXNG94Z2v7k+Gp6xHsp9diGu6dws6CnJiOHkf1d5tjqOrSLgEe6+
	 ioVbvGZ3YN6dDPaziBRHTPq1PENYrQuBWSbuoXC6mYqhrMfflSuA24iklRtEjJWzIu
	 wVNg/5g1OAB1Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC6A3805D97;
	Thu,  3 Dec 2026 16:42:06 +0000 (UTC)
From: siphr via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:57 +0000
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
Message-ID: <20261203-b204161c4-aac4ad10389e@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

siphr writes via Kernel.org Bugzilla:

DMESG OUTPUT FOR KERNEL 5.3.6 / ARCH
------------------------------------

[   42.128749] mmc0: Tuning failed, falling back to fixed sampling clock
[   42.580471] mmc0: 1.8V regulator output did not became stable
[   42.796533] mmc0: 1.8V regulator output did not became stable
[   43.013212] mmc0: 1.8V regulator output did not became stable
[   43.231854] mmc0: 1.8V regulator output did not became stable
[   43.453921] mmc0: 1.8V regulator output did not became stable
[   43.672812] mmc0: 1.8V regulator output did not became stable
[   43.892453] mmc0: 1.8V regulator output did not became stable
[   44.102860] mmc0: 1.8V regulator output did not became stable
[   44.337086] mmc0: 1.8V regulator output did not became stable
[   44.554600] mmc0: 1.8V regulator output did not became stable
[   44.603683] mmc0: Skipping voltage switch
[   44.789418] blk_update_request: I/O error, dev mmcblk0, sector 32800 op 0x0:(READ) flags 0x80700 phys_seg 7 prio class 0
[   55.042431] mmc0: Card stuck in wrong state! mmcblk0 card_busy_detect status: 0xd00
[   55.070231] fuse: init (API version 7.31)

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c4
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

