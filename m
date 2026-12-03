Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316018;
	b=Io2vTn7D2+I6zl/wCMgK4wMJLrji+rFuawps2IQqzeZbbP7/W3/Mzzyn5MXd18WdPjCY
	 Llu9QjvrM4CvcSWqHKJrfxortQAq9g5VeCnMTSprwcw+7zMLeLLqazXO2tUnbbrbEM9Xe
	 0cvKiilblmMXibNPBKh+QfZnwZgTl1troRKURiJCS7XOs2qxJq+19xwzRdEPfefES5QPK
	 xndMD3oCc4IJXFVa4yl2tAdqhQv6bw5QvqvUzcOA2HUjZisjrVTfg8oyFW0SikG8Pax7s
	 rhLRSYemiSyzo1+uM7ajVCeaq0X/SyMn+qOontuQvUJNa0H+YLoa3VCrs6xaSBmaurQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316018;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=pnLk3S0HHOz1a56mgh7GaulRz20p5RsYqEdW/8PxiUk=;
	b=AIW8nIytjR4XUE72mixDP44NLSiWQFkcOiwKB1XHL00WA7KGTeolLYTz71gXSxB/QtJZ
	 Il5/ajA6/0kQ8+64qbaCC2GLbbnneme0HtL16Izq1ijccIi4x/i1dNhJrrvfzRuwhebTI
	 tOsfvFXK3kOn1c+lO07DIIg6HZhea4bs9g6H3WSAQj24umW5HeEfYEmto+qM8F2G02/1P
	 HzXSq/0BWOHpynlaMx6FUlzujYaaIFRQrQhPbQSF9t0SGPY2kK66LojsYeBX1Pi+slSDm
	 0KeeGELc8q60QpQdQXSZInwmMXPHPhV81HmEIoLa8p86C6aYvkk7/he4MeTAEOwENdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUGQHOE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C401F606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUGQHOE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D511F000C1;
	Thu,  3 Dec 2026 16:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316018;
	bh=pnLk3S0HHOz1a56mgh7GaulRz20p5RsYqEdW/8PxiUk=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=bUGQHOE96OYecSWI3Jy01/lLzhIkBy2l5XkLWD86kYj8UnCffmdc7x7UMAYEjo/Fa
	 d3owsck9hNPClx0c1+/lHrtOz/meKL9w5CSG8KpZr73JnTnWreTD0/PyiqurQnFoDS
	 JaUeR/quSfCIHR7rHcJNx4r866/umrrHT6RkSqmcvYP8Rh0F9MbjTPVAdEAXmQ9DQ5
	 o1YVPcA1gp3tA4g80MAD3JLnv8enGVVKgxVILwutKOeyonCib9H+Km2A7TzatIoh1y
	 WqzxZfx7WGoadQ3IUap7ccmwYOS4QrQy7+rZZq3yvaWbcDEELgsI7L7ttfv51cMkUX
	 mHUIHuYBlvRUQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B0B3805D97;
	Thu,  3 Dec 2026 16:40:18 +0000 (UTC)
From: Georg Gottleuber via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:40:17 +0000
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
Message-ID: <20261203-b219284c12-689c5825abe0@bugzilla.kernel.org>
In-Reply-To: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
References: <20240918-b219284c0-db72da0a4ac7@bugzilla.kernel.org>
Subject: Re: sdhci_pci module is blocking low power s0ix sleep with GL9767
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Georg Gottleuber writes via Kernel.org Bugzilla:

Hello GRbit,

please contact our support team: https://www.tuxedocomputers.com/en/Contact.tuxedo

View: https://bugzilla.kernel.org/show_bug.cgi?id=219284#c12
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

