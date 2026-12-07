Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629808;
	b=Vmh21Be1yvD0nng3WS8kJVGxspOHEVrQNj0DUKupA0ZSQqGCeoKwvjfjByE9US0i8hJR
	 2aXS+nV2y1es5NvSS9uprKlB+uJIU5OTFhKAWWOaYhjJ1T9q56pl/xdX0wNYlwknVw/cA
	 wvH2XVi26iPXVy8tcUiQ+0D0l20ybYifwQvFkEA1HIOTMq/wOHE/v3EPfAL41wDhJdMsu
	 OzmFJ9YTIpqOs5Giwbi8EEOraa/h15CudBrXf+IU4Y4d52J1ivhISsd6C2HFPRdK7d3Nv
	 btOYI7NhhOWgrRSaXE7w4ssfoHu+YyBDN2JTEbNGA6uPxzimVs60jxtht9SBzhdG75g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629808;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=Tf0eSbsFAydWiYd2JeSh8jXEK4DiMezihWEw3ICTvvE=;
	b=f7vAjoRLsLOnf8xvg2zJV7sAhh6AevzX8ZTTfRTTh3G32nTQZTLBZyHfsJ9vvYq9lXjf
	 Kj2FpA948hjDXd3vYWdQi6RokxMGEO84YL8HF0vxm1Z0EO/gYsC+WG1yCpYNNrXCzUiEB
	 urxrfxKd6SjqIDAK8h3xR8hohwx1/sWxMo31d0JWEZQ9zZwNyRpJrtBjGpJ1DCZdqdSEU
	 t6qKBQiD2d5DlonKj9NfSM89aoC4QX2L7PeHax58W+tJV08iDEewwTU35UCI+GgvbOZSH
	 XaxeXg2TPtY0JWLCQYFybGne7jQmcC04FQLPu5/vhxjpWpU0e4yFHnDJaMZZPm7nnvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foKaj3mL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C23606A31D
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 07:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foKaj3mL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA351F0093B;
	Mon,  7 Dec 2026 07:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629808;
	bh=Tf0eSbsFAydWiYd2JeSh8jXEK4DiMezihWEw3ICTvvE=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=foKaj3mLpKTDLRAs+WDuDZVCXYeLwhICvcawnq0vJIRD6yUTg6qs2zJCTi48YGHCp
	 afAH53O8tP0f2ZKZMWxijLIjtbWlple4nvI9Hr2LatvEy50BEzkMjVef0IHWv6CzNN
	 8EZUpldkkMAzSUgr/i3PyVno+3jaBmbw7jt066upIUhPGYm2Qsr/wTf9Np6ukL3j9h
	 ZnSjW1lcR5mKJpySaPnqjkRR1cpY28TqjG2YnlIHP2kChcFMr91uQtVFDNYPKADTa0
	 4Oiw5ZQb4OpeYRCzT9ETV4CwhP2UTG3xRcCinsoyZL7OuHE6I51wZJvhFljG+CLXRm
	 34uw132HP6NWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5A0BB3808236;
	Mon,  7 Dec 2026 07:50:08 +0000 (UTC)
From: m via Bugspray Bot <bugbot@kernel.org>
Date: Mon, 07 Dec 2026 07:50:16 +0000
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
To: ulfh@kernel.org, linux-mmc@vger.kernel.org
Message-ID: <20261207-b204161c13-c563400ba568@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

m writes via Kernel.org Bugzilla:

Manually setting the clock to 100 MHz, yielding ~28 MB/s also did the trick:

# cat /sys/kernel/debug/mmc0/clock
200000000
# echo "100000000" > /sys/kernel/debug/mmc0/clock

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c13
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

