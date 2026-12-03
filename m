Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316136;
	b=r0LcoBTD3Ek2gnysrfheEaVKnjtxjv2BAH8ke/ml5erHX1Rtfyc6TWB+G1kThkBq2SfE
	 ZFxNMXK5ZhsgXJTOGuYV8Ib+dioE58Yoso6U6xlNLnaCPk5qR68JblqctWbGTUhRcGEBF
	 iK/Uy2t+Lape+TBKbVBZlwSvTOroHH3viij8cmmmkPoBHas83nsicFq65OS/Ze72CaDO3
	 +3IkfMGGhxwM4c4jQl1LsTtALmhoOHJr6uYkhSaYaonDuG38rqPcVB1HaYlCPd4GS/bZ+
	 x+iVdrv9eYgiONYYleM25aGadH1OJ3rcK9Xe5vCaO2Ew7I5arTfyWZF42/ho7/yBHBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316136;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=wV9fhFOQ5IB7MjH5AQfwpgomVV9hEymurQs8rr/paJQ=;
	b=2xuRLx1XxcaNG/jO/4uimBxNvxkEIDbCbZPC1GwYjB9qTnv/yG3YB3/jqMuxnArfPEi5
	 YoB5bYPnHvDx5uknT0ZsNajb3h5Nba3THdylF+lTuvP7DGSq05t91zFu+c5HtFVcr4GVn
	 +pzXgKjAc/J21nh2CuDaQtaMZHshM8SzZcvOV3X0lGo3aaBwV/zCKfKTimh5BZtkUdXPD
	 QOD+niWqnwYw5Fn3RUITPFNiHggi+pNVrpqz1hXLoUOE68zZOotsq342YEgdgLIIgF53i
	 nKCv+ayvpttWNwgxTbqM/Po/GFVUk2kQhF6ktGjia3GJZKnFOBNByUNXwr9UjOF8iGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAdvzScV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E724606A322
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAdvzScV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE3311F00896;
	Thu,  3 Dec 2026 16:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316135;
	bh=wV9fhFOQ5IB7MjH5AQfwpgomVV9hEymurQs8rr/paJQ=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=kAdvzScVknTAn6OaK7byzDLeNuiXutyWRDNOq7qAwTr46T39/5FEL8FyqzWHq+CQ1
	 k2OXxxe5ySu+lgoMMHIlAe79Y4EFTSiYsA9XEQnXJf+t8WAvWvhrR6sshG0RSSat9Q
	 qJGlaO30uWNupuDAue6D/77ugj91RpOYGWLC1AChNujObuGBSo3zi+hdN1VpgOwfBr
	 g8rHwgOMGQsa5WTOhCCk9OPVMjgy5avOE3g/igY8iqqCvE9SUnprjX/vnSs5K8Ev1V
	 tjZJCY4aPvNZ/HwItzW5O8d70WZcdQeG83t3HSwqrqWmvgnya6ePVn82auryf31EjF
	 HinAbn2xmADbw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C503805D97;
	Thu,  3 Dec 2026 16:42:15 +0000 (UTC)
From: Alexander Ewering via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 16:42:02 +0000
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
Message-ID: <20261203-b204161c9-6acbb7a66575@bugzilla.kernel.org>
In-Reply-To: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
References: <20261203-b204161c0-f8ada5b0e9d8@bugzilla.kernel.org>
Subject: Re: sdhci: Lenovo GL9750 SD Host Controller  - low speed, a lot of
 messages in dmesg
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: MMC/SD
X-Mailer: bugspray 0.1-dev

Alexander Ewering writes via Kernel.org Bugzilla:

I've just verified that the same card reader and card work without any corruption in Windows 11. So this MUST be a kernel bug! Eek! Please escalate!

View: https://bugzilla.kernel.org/show_bug.cgi?id=204161#c9
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

