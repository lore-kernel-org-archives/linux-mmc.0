Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720411;
	b=1fXPvTpIkP0Oti+cqkL7cVup7wszqHHE6OEZ0IELytahSZboiTpnDJUsZq5I5Ed+RiVS
	 Giie6IG1kHuU8WCN5PFHzrWqWimF/cLXrxZOlwXAhHhGTD3+trkilG5Yyw9khoesbDpBa
	 2FGW72Zim2t5Y7G0zl/0bzpi45t59tOQtVxYsMeQg929V6DvNO+04EJcypygtj3iE76ja
	 GxU1qbAbkHARtx8K1CThemu4fZFNmEA+DrcovppQyEzhidZ2+iJ5Sc0tuQYGMsmEeT9ba
	 UGlbyHZ+iVA4fgIF4KClSsccmBA6GiHNdm8hEO8vA/+Qi8evZRiAJPZm4bF8JSJN5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720411;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=hsl6Ad1BrtuUYAUYlhE3IJRJZoHloU40sk1kNXPd4aA=;
	b=fFpk4xp6XSo+npZsS8PjtxpRoSaVF97Jt+m7ZpZTY48igqi0fDMUzoyfn4FjNVhC214T
	 exZN8i79glv/EXKBnbeLhLdnekMuW8+n9XbXMRjLSPpmYlr8e+MrgapQtPPJqGr36YVS7
	 roB/KiJWvjCLmPKikFd+iKovEz//AsdrZ5uJ/ei7D5CB2RroH3Vrn3zxFnfmzutRRNrWU
	 v2Km3LSkXCQ1HIcfoz9Nn9f6D0Nxjqo5ymcLw+Q+rcSGNLIEi6VYRDRcXol5+0bPmsCOA
	 LKwxnIBSoIbf2jzN5j8/l5j+zblDG1Wqcs+7RhtBNULnQoS2fOJyhS1/QFuNyxp5VXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvjeE6v6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B78606A31D
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 09:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvjeE6v6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F071F00936;
	Tue,  8 Dec 2026 09:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720410;
	bh=hsl6Ad1BrtuUYAUYlhE3IJRJZoHloU40sk1kNXPd4aA=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=mvjeE6v6WSec4iPY7Z/vBBBvwi1ScbWc1PsRTJNs0DYqXe4uNzaOwFYsctRLkWgcg
	 2n4Z4uNF71ubSP6D7gkQLzAERcCS2imCbl9rNYKZoikYFgC27sG+t1p7Al/Ta1+dpl
	 9rqthvbHnS7m+PdJr4W2+gfgLrVNv1Zfw9Djr9UU8K4hvRXlemALzykZGZV/WhEHJN
	 w+JVHc7h/+31ZM92Mlw52iWuwppKUBPrQdsmw2M+YyFrV6fCWe6D6j1whZA83TKb2O
	 3KFJEDwR0gEGDdAfV/0sxtrDg78sxn3dmucUQOQ6RR/JwkA25gwi0OdvQZ9btQ/0lD
	 Ho+SidzpUeZww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 971343924A7D;
	Tue,  8 Dec 2026 09:00:10 +0000 (UTC)
From: m via Bugspray Bot <bugbot@kernel.org>
Date: Tue, 08 Dec 2026 09:00:20 +0000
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
Message-ID: <20261208-b204161c15-1faf9c00ccc1@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

m added an attachment on Kernel.org Bugzilla:

Created attachment 311701
Patch from my comment below

File: sdhci-pci-gli-gl9755.patch (text/plain)
Size: 1.72 KiB
Link: https://bugzilla.kernel.org/attachment.cgi?id=311701
---
Patch from my comment below

You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

