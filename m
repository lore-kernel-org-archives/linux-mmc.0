Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316134;
	b=NnL4uALx6p3qXwjQYvbiwgd36PL0K7KXdYJLP+X5LRmJNAzGjofBknyDanuV6cxQKgGw
	 V5KV5F6iOSpIjgeUV0OlsO08T3EQMSLYZpX4zN3Jxq/yb3UThq/8QvsUy/0ZtEn0oiqAL
	 6lBM160YQ4phwoEZunZm5gur92pPbA8Dba3VmMgmUPadDWnnUVUaT5KYhaMuJDwPg6J/s
	 k0Tz/LqpDDiDHxaHxgZhNs7ao4k9cuBQk8a2cjQ6Y8vCjOSIC5/X7ynxrAtjiXzJICTod
	 S8oP+voXirrl+diTV/mCWDHaYrR0NGpSeawxDtzCYObluR3o+daS2OnWnxX66UO85Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316134;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=UI9/SWFtybuXoe0ngNvsz9oR+nbu1hMCvxMpQFm9M4U=;
	b=nUVQAtYr8grV6LW4yWx8qXdNS7lPwK2drOAfm+jy9fEBAwzQ4JC8FA5k1dt0BPncLXgc
	 0UwJvP7EyLgi6oomrw8kfl5bL6gDv+QEJBjqNMbftVxCaIqCsU2Hu+p+JVagE39/NzAoE
	 i37USjoSeQdYnhIAHrgRS2K9IunGslsK0ssTZBs++nOi802xKb6HU+OUc9Q8CmWrmW/CN
	 i/HC25NogJMO07T1BG+BiKyG0Ep/r7XMlMEquB2BjjCNf71umJjipdB6t7jaI4voy4rGt
	 0GYsYQZKr6pwA+Lc5WRghpmV2FyunS3OzZQVjP2rgauLqwg1kfAUImmMw9nXG1nmJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdGoA875;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9055B606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XdGoA875
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64FF51F00893;
	Thu,  3 Dec 2026 16:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316134;
	bh=UI9/SWFtybuXoe0ngNvsz9oR+nbu1hMCvxMpQFm9M4U=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=XdGoA875ig+Hp7SggHUp3fVOg50MwjFT6iAtdKFiU367Kb2GqdJqOm0aaCd1Us7eg
	 MGt2wvT8rMimO3tBrFgvaisdoDoz+hmaMh/KsebwteHMbBciod2jhOnNe7MQb3hiXS
	 DBwar5QXf/ctJ+7PMF/rstaYsumRHsD8mcEaWhL3unnNLMWMYFxAforVfC6JoFCQS+
	 cPJx9EzTRuVd31agWo9zn5SCHu9Gu+mdwTcSefFWhsrGnYtKB2Q5ROSug/esURrO9r
	 auYdfzHIeMmpqQ9+xxG2KGgYdnh91KFQ1SR8C5nrE4QUHil7aXa4EZO/pwvwDt8nwj
	 MpLMkEp5x99UQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AA63805D97;
	Thu,  3 Dec 2026 16:42:14 +0000 (UTC)
From: Alexander Ewering via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:01 +0000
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
Message-ID: <20261203-b204161c8-1a490a15e562@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Alexander Ewering writes via Kernel.org Bugzilla:

I have a slightly different problem here with the same reader in a Lenovo Yoga 6. There is random data corruption, but no errors at all in dmesg! Same card (Samsumg Evo Plus 512 GB Blue) works fine in external USB reader.

root@yoga:/media/intrr/db# f3read /media/intrr/db/
F3 read 8.0
Copyright (C) 2010 Digirati Internet LTDA.
This is free software; see the source for copying conditions.

                  SECTORS      ok/corrupted/changed/overwritten
Validating file 1.h2w ... 2097148/        4/      0/      0
Validating file 2.h2w ... 2097142/       10/      0/      0
Validating file 3.h2w ... 2097144/        8/      0/      0
Validating file 4.h2w ... 2097148/        4/      0/      0

02:00.0 SD Host controller: Genesys Logic, Inc GL9750 SD Host Controller (rev 01)

Linux yoga 6.1.0-18-amd64 #1 SMP PREEMPT_DYNAMIC Debian 6.1.76-1 (2024-02-01) x86_64 GNU/Linux

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c8
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

