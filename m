Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316124;
	b=q3sdEiRGtcj3zJB3yhG/La7OQCPZhBwzdei+WtMY9MnVJXGT8TlbBFg+2DaWApniOn3D
	 iR9htnhZjcwc/nVzc1+3xL7/oeYZ0OFmcw3ArO/5WEMs544GAVYHU453cEqkzvlRSmDZy
	 B4lbizk3wMDEEpXgXdmCYPYRQiL+Xf7O1xXVfZ/nR0ZlKmSGBgvCzy1d1eIoMT5xo1l4E
	 V0KuKdlKrvP9GXKTBBRHAINlu0B+OhvI7f7z41l4XH0RQfchBGP+7pTuTDIC52SY/fX/h
	 W90JtXvToyM4uaJTYFrsqPISZDjiMZilz8AbtRCNB21b2uOMKRBxz5jdkBVkaueb8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316124;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=ezb3mdXHQ57juqnBbIIOdozHnioR7PDhlAOw+8EhF0Y=;
	b=UycijwUXhxrw41J3pCZfMb8Onw4niPW7Al3xTSqaDs4bkdWZZ5CvIwojBrP3pqMefBiZ
	 QskNay2qMA98SDe3Vi8MO+UzB+o5knOKKSOqsLajY43LF7oBh8M8+TvNNuJtuMFAWAgdM
	 ID0Ba12xCuOkXuzjajm52waJpEx1Kw2qSeauKivo73mNFpFRHZoNxxnnU+CPGgRqyU2PJ
	 A7aZg9j27+Ix3/5qfHIUBswjmYNSN45jThOazHyG1zvrP+jabRtP9GwvTgG5oR/Y8+oMM
	 gUeL87ScF79C+2HEF7b1LbrihDhtpZW6iKXL5M0VErzGycmHBcL7TBG7M6HFIAPkjvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GB6mtvui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51DE606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GB6mtvui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFD31F00893;
	Thu,  3 Dec 2026 16:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316124;
	bh=ezb3mdXHQ57juqnBbIIOdozHnioR7PDhlAOw+8EhF0Y=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=GB6mtvuijJ0sIRd6zf1FpI4hSC7vKWulnMDLxef5m8KBRc/Xhl40ZhNM2zorYwLH3
	 vAtRjyw6M6jJ+HCxqsr9rGHTB1RRfWOsMr9OrCISjeCU3rtOTsRBch0pf6vPJz3JRg
	 Vcg2R/orhkcXIItKFR3Xy6cD2sm4b2zgmwTYR7Rowm1eopKLcY6EUo5f+B0aK9kZcI
	 xB4pfz8ScoAJwgKFb7kUVSJQtbpf3GRVURDfF8JokZdWU20dQxfszOapd5+czrzCAD
	 o6vKNRqeh5IeBIPKQG2BRhdibq3I9Z7AkmgtXyklEd/+rxr7hYrK+afp3pXEBQ29Bc
	 dsiPGYHYtaSog==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B453805D97;
	Thu,  3 Dec 2026 16:42:04 +0000 (UTC)
From: siphr via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:56 +0000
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
Message-ID: <20261203-b204161c3-2ca239b75d72@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

siphr added an attachment on Kernel.org Bugzilla:

Created attachment 285533
dmesg output for kernel Linux noop 5.3.6

File: file_204161.txt (text/plain)
Size: 1.01 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=285533
---
dmesg output for kernel Linux noop 5.3.6

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

