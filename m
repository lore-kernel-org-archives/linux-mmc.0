Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898209;
	b=r71HdHT3uBkoje5ZSElGFdXQgT1c1ptPYvM0gF4Pttu2zel6DKQiVYPZ5YX1J/V793zV
	 Bc1uLI8wsApTfFyjD2zqxeC0bwhI0+FnkEprpfQxyWCbOwQuJ1u/U3amhlFEh2/P5hJEn
	 M4i/8qNL9ETNIr7PqsDq1Xxk7TenB+lIpjt4W/ufwNYnGy7lxx/5F1t0PV5Q/GlOtdgH3
	 JhNA0qF4MMXUS1gkwrq26uuSkUvh58LYKOvFQGMc4K2pr5O2Fj1TJmvzsrVaSKFGlVmeY
	 6dWVG0jdZpcPDNGiF2A5SO5/BIrLOxoSEW1qHWaEnwBN/z5c2DxPGhnyKIWEgxfnDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898209;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=znsb+IYTd84Q1ngpV8WmYvNs2/i+b1oeqpH4znrWnI4=;
	b=yWIy5RRGrPDI9DJDq+0O7bVAwXmcs2rwb0rN3O3z1YwwZYXiN3dQVvzxDAUstqiL7/RQ
	 ad1Are8W32PwV0JpvCep0TGSxf3n1ptR5zGuPZIwe1q6uFrXOazBQJdUV019cDJd54aNC
	 IzCwW0/ifYb9tioh0VnhNYL7d2XyJDm9zh3GHq0aL4L/6uOZMDw+DIu5JGpBjdQBQ9MS/
	 DQVe4gwNk/MvvtKvZcEblSQfSGkrD/Ov3lIJDES/IEiUnv24pjzQMgY41ShcPPNKgehMx
	 fV6JC4jbz4FzlJPxdy3Ppkph/uaHSDw8JT6gcBL1XGVlkh/DsFzu36DSTXIaJg6/LDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgiWlYQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D868B606A333;
	Tue, 22 Dec 2026 00:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgiWlYQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58E71F000D9;
	Tue, 22 Dec 2026 00:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898209;
	bh=znsb+IYTd84Q1ngpV8WmYvNs2/i+b1oeqpH4znrWnI4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=EgiWlYQPkToMuVNLISJlODYgtB/h86FKd588rlBAi5jChMS2U3Ndz2ah6ASGjYNBD
	 +IHWf9VWbMj4hp3WDaieUwZnCTejtk5ElbXivIrhlahD9evRzjadgnP2zKcXfnufMc
	 6dyKhFMlj0vZf2nXGJPejvq8aHRIcrGvtK55Ji080OSVCEElrH5Sch9NFq4G/8vPia
	 41W2KgCJVNXNRNGml1r0GvWAm+PczIEhL0h2VHcFlrBgYvN+2VNaCd5/U1k8TSrCP7
	 +kixKx0JagoS1a4YhayqPZU1/G591r2ay9WVX/es1bnjHhbDussVs+IH8ra6TBy1Z1
	 9mKcvESkgy6+Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACE643808236;
	Tue, 22 Dec 2026 00:10:09 +0000 (UTC)
Subject: Re: [GIT PULL] MMC/MEMSTICK updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221181253.361602-1-ulf.hansson@oss.qualcomm.com>
References: <20261221181253.361602-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-mmc.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221181253.361602-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git tags/mmc-v7.5
X-PR-Tracked-Commit-Id: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: cd6307f7930ab8bea8ea88c9a9acb68705fba778
Message-Id: <179789820859.487355.17717999219123663533.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 00:10:08 +0000
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus <torvalds@linux-foundation.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulf.hansson@oss.qualcomm.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 19:12:49 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git tags/mmc-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/cd6307f7930ab8bea8ea88c9a9acb68705fba778

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
