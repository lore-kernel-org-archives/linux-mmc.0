Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234739;
	b=1lQPsVP98s0Bsc3y5SLaK+QxqkZNvUq0wJh/gUXZlK6jUXyLVvj34Rc/M/lsV7epdqq/
	 M9x+cJD4+TqKr6ENA9f1/0fYnERI8RCc9qissyQ+qWWkTxiZTRjbEL8AJhLRIqNiyoUAc
	 O+OaLnNfeeeu/FyJSQ2PuELTNp5Sfsfk8O+gOEbdyuEBUp/P9Gm0iX5AiaHIvvx++gt4R
	 lWlrQKfaMuc2fK6sBZcCERcc5CfvJptVqwrY0YwfT4Tcpw6g/skdb8biWx3uqBi0oI6y2
	 yP/Po1TfYhcop6wNpsllyoqTcq8+Y3DDWKPNn1WHDKmrjhPim9OHZVwI6hKwhC8E69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234739;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hQIzNTKRUQ2wdBB0qoNCZlnPm9lxWGhEDsRDQ90jkuk=;
	b=39I2EHCupA9HxI/a74DCxvqjhciZTyab27XMU05eCWFAIxjQaWeDNuegQI8jYnX+zWbo
	 THEJ9axCkAdb5pcTm+LWcCmuVBErCRczLShJmYtvSknQspx4NcS0NH5KVeS0wpeScJ8Kt
	 CZXhjouBwTUZ+cE7X6ymY/oGw1mEK104erA+Urpf8/tF4AYZP4Rl4sctLzBNLdF79YZSM
	 LoIJEkujLBiQCXagYxOtoNz3w14rrTeQgiZqa0lL9dOlcDJxBEjM17MuzDq11COPsx3B7
	 g427JM3/IKT91cJnXyG335FZl7Nug4gJBY+LlA2Q4AIbPUnAlUdJXUZsG/uMpt8baXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1pv5zSb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE017606A6A5;
	Wed,  2 Dec 2026 18:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1pv5zSb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005441F00896;
	Wed,  2 Dec 2026 18:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234739;
	bh=hQIzNTKRUQ2wdBB0qoNCZlnPm9lxWGhEDsRDQ90jkuk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=h1pv5zSbR8XiXxRUZkWJrnQBGOxGH+EDLEg0cdI2uX/yiNFiXl9WXZJDdKdWzRqUs
	 DYndXssYGPRuP0S299Zd6ROvCkjk1bxKh0wUmAayh3z63J/ogZXp/Db3viewUXJHda
	 e0R3lhEtEQor4IH58eiSmWVMnscWTxIoDNfIV5rZG1OKjY5gi9TTRY/NFTnr0vMGJe
	 4tBwZXfYQU9GQFy8cT5Mvb23E21rGlFBnSor6ioqrbmPUiBqA+3/nnx4lm2VNjotMq
	 p0K2EOu1rTZPfCH+la5jEH5aViRjOrEVaG9NatZmxfWhCBB8dJaa+kUVNa20GoXWHe
	 FioXlbG7wqc6Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9A93808236;
	Wed,  2 Dec 2026 18:05:38 +0000 (UTC)
Subject: Re: [GIT PULL] MMC/MEMSTICK fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202133332.143246-1-ulf.hansson@oss.qualcomm.com>
References: <20261202133332.143246-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-mmc.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261202133332.143246-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git tags/mmc-v7.4-rc1-2
X-PR-Tracked-Commit-Id: 428260df6b8740cfbcbd83c6279109c996366d08
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0df89587a56e0f0392a9d5380334fb87ec4f2690
Message-Id: <179623473755.2105562.3059292441221564658.pr-tracker-bot@kernel.org>
Date: Wed, 02 Dec 2026 18:05:37 +0000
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

The pull request you sent on Wed,  2 Dec 2026 14:33:31 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git tags/mmc-v7.4-rc1-2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0df89587a56e0f0392a9d5380334fb87ec4f2690

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
