Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316015;
	b=L+d/ANZNQmDgE3nvMABcP2bnk64mOomHnR96G0rNeMntdQYzW7DRaqYWu5jJumhD5FLe
	 rGQ7tJaaZkLnrDPkhi84nv74CtAjpYTKHP3se3yxEW9ewA5ICzvG+hxltKgEBCFT9teai
	 u4z3ihJvhN5enAw9jjwXDl8u/pdrlxhRktLwMy7GzaQnr5J3n0WykrPokFszhs+70LlB4
	 4O+9sGt+6YAaJvGxEM4aayTgSH2eqQ/d2jzthimdRj/Jb+ajDwHEdgXSS00I18+A7oqa5
	 sfGJFF+6XcPNHy1PTt3w1SRZ7cO/Yzdvcm6oq9rKCScsz0eLyTnMcGuLUL70hZhK1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316015;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=x3O5I1ul8fMtx3N3RrdKu6XVUU7ZUchtujXvf/w9twM=;
	b=XSFuBN3pFV7TtQgPIs8G3yTFvnof4Q/PE9rVGXKVCdSez8uKsDfcCsaBxH9v35K1Xh96
	 vDlHIUimeytgRwTFJeGs4Z+1+CoQxSMkn4h0XHkw4ZPO2hqBtF5Lxl8nc8/0vfMoCIvQL
	 opsQvw25jzR7WyCtH+sKyDcC8XwUIje+dyta96/YAT1+EY7R2HLTgrpjl8ajTjt61dh7g
	 b0h+TJaeJO/ulmMqZc2w/4nyM7KRjAobRSClckrvcORoB5tBTMuZgWz4N3TbV7OKEOdLU
	 EYzCY3bLrevAkHUstw7J4QzGm+vO/A3vGueuSMyjVgxZDGjl8GmusT1cU3fKN5YeOmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otUSJjBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDA0606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otUSJjBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5181F000C1;
	Thu,  3 Dec 2026 16:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316014;
	bh=x3O5I1ul8fMtx3N3RrdKu6XVUU7ZUchtujXvf/w9twM=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=otUSJjBZnLsLc3Cd4L7fmOd+T5pM/D1fTOI0JtdCFkl+hS94QK7p5PbWmePpjNoqa
	 IDCkb6uIAvvsVf3InCJOOFyMrKcaPbLC49gginuGwCG9ofSxmLdvWrIQPMPF2pe0ni
	 klVh0CSRHh1fFUbgMv0yRfSvALRYErH+qBjIZVsKP4AQR5zaKtENa10AtqK6ixPZms
	 8b7Y2zxlJcdBGJHjhR/nsbio6Gu/XZkezzVt5/2L9KPPcIyWk5PPFlZNZyi2MJ/pja
	 OZDvA9Qh0hL+QAsqJX2aCeV1h7OFrj2ORig/nof7UrOOWXANZkd0xFb8EI+ACFqsr4
	 Ktm/xCyNfU3iQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3D033805D97;
	Thu,  3 Dec 2026 16:40:14 +0000 (UTC)
From: GRbit via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:15 +0000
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
Message-ID: <20261203-b219284c10-9fa98d78cd00@bugzilla.kernel.org>
In-Reply-To: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
References: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
Subject: Re: sdhci_pci module is blocking low power s0ix sleep with GL9767
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

GRbit writes via Kernel.org Bugzilla:

Hi Georg,

Thanks for your reply. I think I mixed up two absolutely different  topics. My problem is that I can't put my laptop to sleep and back, not the power consumption (for me after going to sleep battery lasts ~3 days). I tried all the available kernels from tuxedo, I tried all debian kernels that could boot the laptop. I also tried to build kernel from source using the latest available version enabling all the drivers for the currently available devices. I also, tried Tuxedo OS itself in case it's not kernel related problem.
Nothing of these helped. The only thing that helped is disabling card reader completely in BIOS. After that suspend works correctly.

I would think that just card reader is faulty, but the problem was too complicated to solve quickly, so I'm out of warranty know, it's more than a year since I ordered a laptop, unfortunately.

If you think it makes sense to create a separate bug report, I can make one. I just was looking for solution on the internet and found this thread which doesn't specify how exactly to solve the problem, so I thought it worth replying here to share the solution

View: https://bugzilla.kernel.org/show_bug.cgi?id=219284#c10
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

