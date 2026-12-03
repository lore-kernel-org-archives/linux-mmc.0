Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316017;
	b=uqi3+2Yt+E7zlG3BLsM0RTK/eUfT5cb7QXiziJn8rMsJ74t9whxiG5H8MCLhgjIAbmHX
	 LGhklivxLvTSgj24BYkZ9VgczHlNe/vHMkvgTkuZ6E1dsV4bxiS266VuAVc46q+LTjVbq
	 zd40QtkXGoh9y9qnZQjv/a34+mIR65n7uLlDACwl/WNvMotdpZ8sQNKu9t7/rivf/aTxz
	 Op6OyumPX4SQcLZj5dRe6ndW65ZHazakD9nLvWX/2JBzUy2Qhro/849HVV0sXrBYx+Hrr
	 GxyRVuf6/bL0fJldL4TFRSE9QxPnQ3QG76OutBURtLIu01QwvBJxkZcdSrDVCON6ADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316017;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=t2aFbjs5aewgqz6CSOP6dZblme5ORQ5L0QXbN7zgEIc=;
	b=mb/VO4WzgZidaBi0CjdoViunmWi2wWJ2j3QqQUXG7G3ZmQR4h35RjiqICpqPTD2f3gMT
	 UI0CdCaIGhaCBmzN4GZZ95of1C76ajUzMpPwpeIzRZaCEAWZHdVGIK+Ltux3vBTi7Rzqr
	 /9HF4iEOxLWH3iA3hYP4E7lValAuF13BfgPyMF1Y+qdTuDF36DC26DZ10RU780CrMTDxD
	 VFS+0f/PsXmK9AEQRzkDAM1C6rJuovUrcB4Fbc5Yy93WBSzASIn3KxO9fbF9BZzOeZ/0M
	 jv8HWNZcZm/PQ6xG1FTV4YVDRG1nRvAjHe+0SUG8Hpu9XF/Rpu+0v8db9WqHHEOHkcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBqOupfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A963606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBqOupfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266511F000C1;
	Thu,  3 Dec 2026 16:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316017;
	bh=t2aFbjs5aewgqz6CSOP6dZblme5ORQ5L0QXbN7zgEIc=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=VBqOupfhWGiDedQbDf363BDjpYH0u2Mj4w2zd8h08HaQ/VOYLzSUxgzowO35k0dnj
	 LhN4vVYeUBEl0RnJDZvIf76veR7knSIV+czdjiVFZ8EuVnJtXIhJ0CXxqBMS04Uxzo
	 Z6rsnTKkBSHcOSoEb/fXGWIhg2cdeLj5BSHBktfTJUCnuYr1mCIHofrxS92mC8M/gq
	 83u4ZT7SPm/tY4/o9ZVHMdIPznjV000c6RDkkuAnCu0yiR6v62eI7FbohsACtbs2n/
	 9q75xxP4vB4iLZYUXd5KZ+FbwDMYTe0ebym0U1iPREYuOPPMCC3uZia2DGEgIvf4Q9
	 sTQEg9tJv5q5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA9E3805D97;
	Thu,  3 Dec 2026 16:40:17 +0000 (UTC)
From: GRbit via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:16 +0000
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
Message-ID: <20261203-b219284c11-6d1b363bcb03@bugzilla.kernel.org>
In-Reply-To: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
References: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
Subject: Re: sdhci_pci module is blocking low power s0ix sleep with GL9767
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

GRbit added an attachment on Kernel.org Bugzilla:

Created attachment 309859
s0ix-selftest-tool log for TUXEDO InfinityBook Pro 14 Gen9 AMD 8845HS (card reader disabled in BIOS)

File: s0ix-selftest-tool.log (text/plain)
Size: 48.28 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=309859
---
s0ix-selftest-tool log for TUXEDO InfinityBook Pro 14 Gen9 AMD 8845HS (card reader disabled in BIOS)

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

