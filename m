Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316013;
	b=m3Xe24FkXm8FzLOcqSTvPiMpWRyELApjdUMY65BaYMETGmRx+bJU7H4TUJNI52t4PVNh
	 +oEdGT80f73bzg7UGwq+uJskmjVrFhMsnngwTbwoJJDJQeYxaYrlr9PVkdh28sXgDJy9Z
	 rFk6qIAL15/fAXXPXR5ghXlwT6V0yoCPLmzqbdW+CAEGx1S/0al9Xyn+ZQPFnTsUsWrzl
	 JE20fPdRx0ia2bmppJncvHu+H5fIVucqIEBOy0C/S6ZX8CowY8aRST6l9DrpYRWuOEEME
	 CvRy8Zq4mMRwuYw19/UtRxTTcrgSVT/alzAzA8iu1Xx3jjpKC72F5QLsYNv8DqjKOPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316013;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=l/TQNY9SfpC4jujOMpkgctq3WDH0JtS/v22/cO5+np4=;
	b=mrB97NnJ8DUipMWm1ajm12lwmBYVOP4hQFRvvfosjiU8HXv43knAegRkU2hSwOZP4sAA
	 +3grloLVI/hkEARoOsFfqHP4IFumQBDDJyf11xLAHFDK/5Woxh82Mp49c1INBNlLI7vRv
	 z7VTBBTKu9lo+M557n/ZZEBFlXs/HawiyOA9QY+0R9nDDl5PWfsp0wfTrEhCUqDEs730m
	 r4UEp/+8tHd2LfZz57UCbCe8B/qDp4jTqMLtEzZkXqG5jPZ2FySE/38AGiYYgOVWkvDfW
	 L5PsLh4UeboV6tBGBIhJitzf+5U9+OHh/KUsp+Poa/U23ky0YAozTDAXXtESC+hzZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3ST8jey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86638606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3ST8jey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634E71F000C1;
	Thu,  3 Dec 2026 16:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316013;
	bh=l/TQNY9SfpC4jujOMpkgctq3WDH0JtS/v22/cO5+np4=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=D3ST8jeyBE0y/fSKqVPSdc+Zlpd4e0qVXpomPixpQB4vrynR8ZAOpbyLYAdEPIebA
	 bCAiwXOSBQf50RcOsY/Aotk7VlgTPFtMq4j0RcScH+2LI15c/smDCyz8cFeIy6wI33
	 5yff/jUNL7zpTdkraO0NtY5y+vwSGjpZS1REJKRrL2imk7ZEwbHxVbpcn/HMR8LQYq
	 4wmV+QDkhp2D+c0bRYF5/f58bhLGd9a00ExlXTwOCaEwiUBgcNACjlqtpK98JoOHBq
	 J6U8M4fqrxCxHVhqGoW8rxrYPzcSzv12+lm9IoHWvUTqgKcWyzxOcaAA4x+b0u1b1A
	 gMyj1FRXQn6iQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A9E3805D97;
	Thu,  3 Dec 2026 16:40:13 +0000 (UTC)
From: Georg Gottleuber via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:14 +0000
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
Message-ID: <20261203-b219284c9-22dc3704a3d6@bugzilla.kernel.org>
In-Reply-To: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
References: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
Subject: Re: sdhci_pci module is blocking low power s0ix sleep with GL9767
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Georg Gottleuber writes via Kernel.org Bugzilla:

One more thing: Please use 

./s0ix-selftest-tool.sh -s

from https://github.com/intel/S0ixSelftestTool to verify that the problem is only with the card reader. Output of this tool would be helpful. (It is clean on my device.)

View: https://bugzilla.kernel.org/show_bug.cgi?id=219284#c9
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

