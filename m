Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316138;
	b=Tzzdp+mxnY02wD/o49p2BDZC8HFyzMGryRMQrZ31gFAfNF9ZaZ4mQwEK2Fz7PZ5Mdfx8
	 9ceIJzFdyzXXWOQ8fFAgPm9MJMNkdE5/FPd1lJNsu4QZFiXezd7Da9ZY+cvvdoYeCwqw5
	 zQzkXyfxxaSMtzceqFzGaJxJ1iu6UE8XNsWWbVufUE6xhzNnFjm1rBbKweib/vTd+Kw47
	 HkAFVr9peNtGWZRKO4xJDM21Y0CtaOnY31pfu6YUocY/C1dluncgnOOXV6XibYTX0l+XY
	 ad3j1xq2VRWfai6PKOiXmai3GvahFAnmLU+Pkhfti96GxQNWhGFMy91uXQAd0FpFhmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316138;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=M1ksjIDOZ8hwrkHjK3hglqTvvnq5caIP10gf+yGhn3M=;
	b=gZGk+Iqmgno/OOl8xCPor/l1h8Z3EV5+47vr9AkD7yOqaTbHOgHdEBO06SAX2jDmBs/g
	 Y2FhdxudKPlWrtSKEl2ygl/1X7TlGcmhYYrO3KYm/t2rF6mfvdaSw+vVDo+AYA2F0zo9y
	 Ij1E6/bZABwfTSv7GPf8sIioiGQPbEkcUl2HNfMS5+Hc5R9ya190dDfa3A7RC1yCzlX0y
	 YiQNY5E2jVWS5C9+ItOlxpLocbWyOduDkTDMeArCFzsdCNQJHo4UJL3LNEybx7ppwvUHH
	 tZjOd/SW0KRNv74jgbWQx0XOqWLAksnBG10xSjfJs/Nuqfonr9EXLi8TfsXZb0kdGIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEUdIYZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2C5606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEUdIYZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 286E51F000C1;
	Thu,  3 Dec 2026 16:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316138;
	bh=M1ksjIDOZ8hwrkHjK3hglqTvvnq5caIP10gf+yGhn3M=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=OEUdIYZ4m+mKGiwBjnUMkurtwUrNkdlcKaoLSWNleVnC6CgB2v5DEvSYlX/SnxyLb
	 /miN1NuO3y16EBCiPwDbadiZLSuhQsp8KoWMtLtPReghscF5KW0CBICi0uMUEHYufB
	 irDFHbkfqiuw43DXZljzTyop2aXtNeaEiPd3epSPWr95LbFhzl+DJnq4DBez5H32N+
	 J8Ng0wFvix90qRDxUFxajB9qBc7LrM3BtUkAg1yIvlR2rIeVIpHk1kF2Wc5asNydLf
	 OH+RZGxzDKiV6A8hIbuT4Q8Mz0YAPMzyoxs+wmNdusMHwGVm72zcqMe1VZ3QcST0QR
	 I9vd+kaW82vNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9B93805D97;
	Thu,  3 Dec 2026 16:42:18 +0000 (UTC)
From: m via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:03 +0000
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
Message-ID: <20261203-b204161c10-abade5259c81@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

m writes via Kernel.org Bugzilla:

Crazy, I just tried to flash Raspbian to a perfectly fine SD card and two times the imager was unable to verify the data, so I plugged in a SD card USB adapter and flashed with that - no problems. Then I went and googled the issue for the Genesys Logic GL9755 that is used in several Dell Latitude's.

Thats on Ubuntu 26.04 with 7.0.0-29.

If anyone is up to it, I would like to help debug.

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c10
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

