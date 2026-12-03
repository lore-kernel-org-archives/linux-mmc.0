Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316119;
	b=y3orrHp3UgbTw2YPZt9SspS0KlNRxDUqgRkGRJdqFmCPB9xdPfWF98g3fCyzgO21WPXt
	 1exnJdUCBJ940EtyI2SafXmrjkVDlBPi+pI2DwUgOtfuS8lLiUQZyriuoRkqPJViRWCFr
	 mLz9eSz2qjCwpf+oSrzye3E2QLekqb/v1EQ1/bT5KK5hFdoOfzPMbbVTKdIi6PnSBsbY6
	 6rYRvgtbqtqttXhdcyv5qE6vAEbqMbwUf9vEZve2BBGO1C/3jHwvNRWjxAVIAjgWUt/nI
	 HqOq631B+nXKC7PowMnZ10dcPa6PgDafsfJfsq1EPkQwNbI7mJHjXzdgDQVbW4P7sog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316119;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=MpZrwKBYDXRjg+a8LHTAWInAFri1oQbVLHaqck1RfYM=;
	b=yT8D4hNg6AsBbd4OIhaQcZWSvhDcacwkBjOXKNMZjfmsUrRbWjUszTiBjVYpKZh1CyXy
	 7LUdlPHuwvNk7LJsHhcl8+JrBsSfHOMKOB8arH6AJ5Nu7gfFK8fP8IJJKoPGos0uhbDd6
	 a8+5YDO7JtTwcj+QAO2woyxHE5r3ygKavVE1rjsXC3k5Gf8ytZioiX/MZsjx+q5NEZZbP
	 /vbTvznBryknqNxbjuXyP9hEE5131JczU8Gw1Er+2qVfwOpIRQTD6GrsHTKUcZZuXFepQ
	 VaVi7YpAI8LPTyA9HeEeGXHozyzEqSe3ZrhQEiMbb41WKZpKxqCN7Zs4FAx0nmIazSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjkil2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8C9606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjkil2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0A51F00893;
	Thu,  3 Dec 2026 16:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316118;
	bh=MpZrwKBYDXRjg+a8LHTAWInAFri1oQbVLHaqck1RfYM=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=fwjkil2Oyyr7wxgooKaPatCbLZAi9VOvoB09kFBVKbA4YKDDWvXxypmULN81XtCmX
	 A+N6xjIwM3k3WsIbq+OCoNXTyqacy0u5jNfOW1m31el7aXYI3ztUoN0i7njB1Bceao
	 VjW9oeNbc6aVYSxCICw6OSvpYbBgoMUQ5mCQWLt3mNlp7lZYHm90KMWtiGZajuN335
	 SAPY0fyIZd9lyak8pErXR4d2QlQ+Q/GfthekuDxTbm33lp6/D7R45riBhz964K8pAd
	 NztxBxfA4W5mPgOgjJm861J09yTWC5JqOjcJR5P0RDOoOOFv+wzXmPsCgvGpt0puoP
	 aQH7xQa80Kb2w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BA63805D97;
	Thu,  3 Dec 2026 16:41:58 +0000 (UTC)
From: Warren Togami via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:41:54 +0000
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
Message-ID: <20261203-b204161c1-daf1e655bfe8@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Warren Togami writes via Kernel.org Bugzilla:

Still broken with Kernel v5.3.2

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c1
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

